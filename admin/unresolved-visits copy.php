<?php
/**
 * HMS — Administrator Unresolved Visits Review (phase 2: review links for Waiting visits).
 * Lists active Waiting/In Consultation visits from previous days.
 * This listing never updates visits; the separate resolution page handles verified outcomes.
 * Compatible with the existing PDO $pdo from config/dbconnect.php.
 */
require_once __DIR__ . '/includes/admin-auth.php';
require_once __DIR__ . '/../config/dbconnect.php';

$page_title = 'Unresolved Visits';
header('Cache-Control: no-store, private');
header('Pragma: no-cache');
header('X-Robots-Tag: noindex, nofollow');

if (!in_array($_SERVER['REQUEST_METHOD'] ?? '', ['GET', 'HEAD'], true)) {
    http_response_code(405);
    header('Allow: GET, HEAD');
    exit('Method not allowed.');
}

// Defense in depth: require a CURRENT, ACTIVE Administrator in the database,
// not merely a role name supplied in a URL or a stale session.
$userId = filter_var($_SESSION['user_id'] ?? null, FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1],
]);
if (!$userId) {
    http_response_code(403);
    exit('Administrator access required.');
}

$account = $pdo->prepare('SELECT role, account_status FROM users WHERE user_id = ? LIMIT 1');
$account->execute([(int) $userId]);
$currentUser = $account->fetch(PDO::FETCH_ASSOC);
if (!$currentUser || $currentUser['role'] !== 'Administrator' || $currentUser['account_status'] !== 'Active') {
    http_response_code(403);
    exit('Administrator access required.');
}

function uvH($value): string
{
    return htmlspecialchars((string) ($value ?? ''), ENT_QUOTES, 'UTF-8');
}

function uvDate($value): string
{
    $time = $value ? strtotime((string) $value) : false;
    return $time === false ? 'Not recorded' : date('d M Y, h:i A', $time);
}

$scope = isset($_GET['scope']) && $_GET['scope'] === 'all' ? 'all' : 'older';
$requestedStatus = $_GET['status'] ?? '';
$status = is_string($requestedStatus) && in_array($requestedStatus, ['Waiting', 'In Consultation'], true)
    ? $requestedStatus
    : '';
$rawSearch = $_GET['search'] ?? '';
$search = is_string($rawSearch) ? trim(substr($rawSearch, 0, 100)) : '';
$pageInput = filter_input(INPUT_GET, 'page', FILTER_VALIDATE_INT);
$page = is_int($pageInput) && $pageInput > 0 ? $pageInput : 1;
$pageSize = 15;

// Statistics cover all active visits and older active visits, regardless of filters.
$stats = $pdo->query("SELECT
    COUNT(*) AS all_active,
    COALESCE(SUM(pv.check_in_at < CURDATE()), 0) AS older_active,
    COALESCE(SUM(pv.check_in_at < CURDATE() AND pv.visit_status = 'Waiting'), 0) AS older_waiting,
    COALESCE(SUM(pv.check_in_at < CURDATE() AND pv.visit_status = 'In Consultation'), 0) AS older_in_consultation
    FROM patient_visits pv
    WHERE pv.visit_status IN ('Waiting', 'In Consultation')")->fetch(PDO::FETCH_ASSOC) ?: [];

$conditions = ["pv.visit_status IN ('Waiting', 'In Consultation')"];
$bind = [];
if ($scope === 'older') {
    // Use the DB's date, as the existing Receptionist waiting list does.
    $conditions[] = 'pv.check_in_at < CURDATE()';
}
if ($status !== '') {
    $conditions[] = 'pv.visit_status = :status';
    $bind[':status'] = $status;
}
if ($search !== '') {
    $parts = [
        'p.first_name LIKE :first_name',
        'p.last_name LIKE :last_name',
        "CONCAT(p.first_name, ' ', p.last_name) LIKE :full_name",
    ];
    $bind[':first_name'] = '%' . $search . '%';
    $bind[':last_name'] = '%' . $search . '%';
    $bind[':full_name'] = '%' . $search . '%';
    if (ctype_digit($search) && strlen($search) <= 10) {
        $parts[] = 'pv.visit_id = :visit_id';
        $parts[] = 'pv.patient_id = :patient_id';
        $bind[':visit_id'] = $search;
        $bind[':patient_id'] = $search;
    }
    $conditions[] = '(' . implode(' OR ', $parts) . ')';
}
$where = 'WHERE ' . implode(' AND ', $conditions);

$count = $pdo->prepare("SELECT COUNT(*) FROM patient_visits pv
    INNER JOIN patients p ON p.patient_id = pv.patient_id $where");
$count->execute($bind);
$totalRows = (int) $count->fetchColumn();
$totalPages = max(1, (int) ceil($totalRows / $pageSize));
$page = min($page, $totalPages);
$offset = ($page - 1) * $pageSize;

// The in-progress consultation is included as metadata only; clinical notes
// are deliberately not queried. We select one matching active consultation.
$sql = "SELECT pv.visit_id, pv.patient_id, pv.visit_status, pv.visit_type,
        pv.check_in_at, p.first_name, p.last_name,
        COALESCE(u.username, 'Unknown') AS checked_in_by_username,
        DATEDIFF(CURDATE(), DATE(pv.check_in_at)) AS days_old,
        c.consultation_id AS active_consultation_id,
        s.first_name AS clinician_first, s.last_name AS clinician_last,
        s.professional_role AS clinician_role
    FROM patient_visits pv
    INNER JOIN patients p ON p.patient_id = pv.patient_id
    LEFT JOIN users u ON u.user_id = pv.checked_in_by
    LEFT JOIN consultations c ON c.consultation_id = (
        SELECT c2.consultation_id FROM consultations c2
        WHERE c2.visit_id = pv.visit_id AND c2.consultation_status = 'In Progress'
        ORDER BY c2.consultation_id DESC LIMIT 1
    )
    LEFT JOIN staff s ON s.staff_id = c.staff_id
    $where
    ORDER BY pv.check_in_at ASC, pv.visit_id ASC
    LIMIT :limit OFFSET :offset";
$stmt = $pdo->prepare($sql);
foreach ($bind as $key => $value) {
    $stmt->bindValue($key, $value, PDO::PARAM_STR);
}
$stmt->bindValue(':limit', $pageSize, PDO::PARAM_INT);
$stmt->bindValue(':offset', $offset, PDO::PARAM_INT);
$stmt->execute();
$visits = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Patient-identifying queue access is audited. Fail closed on audit failure.
try {
    if ($visits) {
        $pdo->beginTransaction();
        $audit = $pdo->prepare('INSERT INTO audit_logs (user_id, action, entity_type, entity_id) VALUES (?, ?, ?, ?)');
        foreach ($visits as $visit) {
            $audit->execute([
                (int) $userId,
                'Reviewed active patient visit in administrator unresolved visits queue',
                'Patient Visit',
                (int) $visit['visit_id'],
            ]);
        }
        $pdo->commit();
    }
} catch (Throwable $e) {
    if ($pdo->inTransaction()) { $pdo->rollBack(); }
    error_log('Admin unresolved visits review audit failed: ' . $e->getMessage());
    http_response_code(503);
    exit('Unable to audit visit review access. Contact the administrator.');
}

function uvUrl(int $page, string $scope, string $status, string $search): string
{
    return 'unresolved-visits.php?' . http_build_query([
        'scope' => $scope, 'status' => $status, 'search' => $search, 'page' => $page,
    ]);
}

require_once __DIR__ . '/includes/header.php';
?>
<link rel="stylesheet" href="/assets/css/admin-unresolved-visits.css?v=1">
<div class="dashboard-container">
    <?php require_once __DIR__ . '/includes/sidebar.php'; ?>
    <main class="main-content uv-page">
        <div class="page-heading uv-heading">
            <div>
                <span class="uv-eyebrow">ADMINISTRATION / VISIT OVERSIGHT</span>
                <h1>Unresolved Visits</h1>
                <p>Review patients still marked Waiting or In Consultation. Visits from previous days require follow-up.</p>
            </div>
            <span class="uv-readonly">Read-only list</span>
        </div>

        <div class="uv-notice" role="note">
            <strong>No visits are changed on this page.</strong>
            Do not cancel an active clinical consultation or classify a patient as having left without being seen without verified evidence.
            Eligible Waiting visits can be reviewed through a separate, secured resolution page. In-progress consultations cannot be administratively closed.
        </div>

        <div class="uv-stats" aria-label="Visit review summary">
            <div class="uv-stat"><span>Active visits (all dates)</span><strong><?= (int) ($stats['all_active'] ?? 0) ?></strong></div>
            <div class="uv-stat"><span>Older active visits</span><strong><?= (int) ($stats['older_active'] ?? 0) ?></strong></div>
            <div class="uv-stat"><span>Older waiting</span><strong><?= (int) ($stats['older_waiting'] ?? 0) ?></strong></div>
            <div class="uv-stat"><span>Older in consultation</span><strong><?= (int) ($stats['older_in_consultation'] ?? 0) ?></strong></div>
        </div>

        <section class="uv-panel" aria-labelledby="uv-list-heading">
            <div class="uv-panel-heading">
                <div><h2 id="uv-list-heading">Visits requiring review</h2>
                    <p><?= $totalRows ?> matching visit(s). Oldest check-ins appear first.</p></div>
            </div>

            <form method="get" action="unresolved-visits.php" class="uv-filters">
                <label>Show
                    <select name="scope">
                        <option value="older" <?= $scope === 'older' ? 'selected' : '' ?>>Older active visits</option>
                        <option value="all" <?= $scope === 'all' ? 'selected' : '' ?>>All active visits</option>
                    </select>
                </label>
                <label>Status
                    <select name="status">
                        <option value="">All active statuses</option>
                        <?php foreach (['Waiting', 'In Consultation'] as $choice): ?>
                            <option value="<?= uvH($choice) ?>" <?= $status === $choice ? 'selected' : '' ?>><?= uvH($choice) ?></option>
                        <?php endforeach; ?>
                    </select>
                </label>
                <label>Patient or visit search
                    <input type="search" name="search" maxlength="100" value="<?= uvH($search) ?>" placeholder="Name, patient ID or visit ID">
                </label>
                <button type="submit" class="uv-button">Filter</button>
                <a class="uv-secondary" href="unresolved-visits.php">Clear</a>
            </form>

            <div class="uv-table-scroll">
                <table class="uv-table">
                    <thead><tr>
                        <th>Visit</th><th>Patient</th><th>Checked in</th><th>Age</th>
                        <th>Visit status</th><th>Active clinician</th><th>Review guidance</th><th>Action</th>
                    </tr></thead>
                    <tbody>
                    <?php if (!$visits): ?>
                        <tr><td colspan="8" class="uv-empty">No active visits match these filters.</td></tr>
                    <?php else: ?>
                        <?php foreach ($visits as $visit): ?>
                            <?php
                                $inConsultation = $visit['visit_status'] === 'In Consultation';
                                $hasClinician = !empty($visit['active_consultation_id']);
                                $daysOld = max(0, (int) $visit['days_old']);
                            ?>
                            <tr>
                                <td><strong>#<?= (int) $visit['visit_id'] ?></strong><small><?= uvH($visit['visit_type']) ?></small></td>
                                <td><strong><?= uvH($visit['first_name'] . ' ' . $visit['last_name']) ?></strong><small>Patient #<?= (int) $visit['patient_id'] ?></small></td>
                                <td><?= uvH(uvDate($visit['check_in_at'])) ?><small>By <?= uvH($visit['checked_in_by_username']) ?></small></td>
                                <td><span class="uv-age <?= $daysOld >= 1 ? 'uv-age-older' : '' ?>"><?= $daysOld ?> day<?= $daysOld === 1 ? '' : 's' ?></span></td>
                                <td><span class="uv-status <?= $inConsultation ? 'uv-status-clinical' : 'uv-status-waiting' ?>"><?= uvH($visit['visit_status']) ?></span></td>
                                <td>
                                    <?php if ($hasClinician): ?>
                                        <?= uvH(trim(($visit['clinician_first'] ?? '') . ' ' . ($visit['clinician_last'] ?? ''))) ?>
                                        <small><?= uvH($visit['clinician_role']) ?> · Consultation #<?= (int) $visit['active_consultation_id'] ?></small>
                                    <?php elseif ($inConsultation): ?>
                                        <span class="uv-attention">No active consultation found — investigate</span>
                                    <?php else: ?>
                                        <span class="uv-muted">Not assigned</span>
                                    <?php endif; ?>
                                </td>
                                <td>
                                    <?php if ($inConsultation): ?>
                                        <span class="uv-action-label">Clinician review required</span>
                                        <small>No administrative closure while care is in progress</small>
                                    <?php else: ?>
                                        <span class="uv-action-label">Confirm attendance outcome</span>
                                        <small>Do not assume the patient left</small>
                                    <?php endif; ?>
                                </td>
                                <td>
                                    <?php if (!$inConsultation): ?>
                                        <a class="uv-secondary" href="resolve-visit.php?visit_id=<?= (int) $visit['visit_id'] ?>">Review outcome</a>
                                    <?php else: ?>
                                        <span class="uv-muted">Clinician-led review</span>
                                    <?php endif; ?>
                                </td>
                            </tr>
                        <?php endforeach; ?>
                    <?php endif; ?>
                    </tbody>
                </table>
            </div>
            <?php if ($totalPages > 1): ?>
                <div class="uv-pagination">
                    <span>Page <?= $page ?> of <?= $totalPages ?></span>
                    <div>
                        <?php if ($page > 1): ?><a class="uv-secondary" href="<?= uvH(uvUrl($page - 1, $scope, $status, $search)) ?>">Previous</a><?php endif; ?>
                        <?php if ($page < $totalPages): ?><a class="uv-secondary" href="<?= uvH(uvUrl($page + 1, $scope, $status, $search)) ?>">Next</a><?php endif; ?>
                    </div>
                </div>
            <?php endif; ?>
        </section>
    </main>
</div>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
