<?php
/**
 * HMS Phase 2: Administrator evidence-based resolution of WAITING visits ONLY.
 * A visit with ANY linked consultation cannot be resolved administratively.
 * The same visit-row lock order is used by clinical/consultation.php.
 * All changes and audits are one database transaction; an error rolls back all.
 * Requires database/visit_resolution_migration.sql to be installed first.
 */
require_once __DIR__ . '/includes/admin-auth.php';
require_once __DIR__ . '/../config/dbconnect.php';

header('Cache-Control: no-store, private');
header('Pragma: no-cache');
header('X-Robots-Tag: noindex, nofollow');

function vrH($value): string
{
    return htmlspecialchars((string) ($value ?? ''), ENT_QUOTES, 'UTF-8');
}

function vrDate($value): string
{
    $unix = $value ? strtotime((string) $value) : false;
    return $unix === false ? 'Not recorded' : date('d M Y, h:i A', $unix);
}

function vrAudit(PDO $pdo, int $userId, string $action, int $visitId): void
{
    $stmt = $pdo->prepare('INSERT INTO audit_logs (user_id, action, entity_type, entity_id) VALUES (?, ?, ?, ?)');
    $stmt->execute([$userId, $action, 'Patient Visit', $visitId]);
}

$method = $_SERVER['REQUEST_METHOD'] ?? 'GET';
if (!in_array($method, ['GET', 'HEAD', 'POST'], true)) {
    header('Allow: GET, HEAD, POST');
    http_response_code(405);
    exit('Method not allowed.');
}

$userId = filter_var($_SESSION['user_id'] ?? null, FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1],
]);
if (!$userId) {
    http_response_code(403);
    exit('Administrator access required.');
}

try {
    $account = $pdo->prepare('SELECT role, account_status FROM users WHERE user_id = ? LIMIT 1');
    $account->execute([(int) $userId]);
    $activeAccount = $account->fetch(PDO::FETCH_ASSOC);
    if (!$activeAccount || $activeAccount['role'] !== 'Administrator' || $activeAccount['account_status'] !== 'Active') {
        http_response_code(403);
        exit('Administrator access required.');
    }
} catch (Throwable $e) {
    error_log('HMS visit resolution auth lookup failed: ' . $e->getMessage());
    http_response_code(503);
    exit('Unable to verify authorization.');
}

$visitId = filter_var($_GET['visit_id'] ?? null, FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1],
]);
if (!$visitId) {
    http_response_code(400);
    exit('A valid visit ID is required.');
}
$visitId = (int) $visitId;
if (!isset($_SESSION['uv_resolution_csrf']) || !is_string($_SESSION['uv_resolution_csrf'])) {
    $_SESSION['uv_resolution_csrf'] = bin2hex(random_bytes(32));
}

$error = '';
$success = false; // Success is granted only by a one-time server-side flash.
$selectedOutcome = '';
$reason = '';
$evidence = '';
$outcomes = [
    'check_in_error' => ['kind' => 'Check-in Error', 'status' => 'Cancelled'],
    'left_without_being_seen' => ['kind' => 'Left Without Being Seen', 'status' => 'Left Without Being Seen'],
];

if ($method === 'POST') {
    $token = $_POST['csrf_token'] ?? null;
    $selectedOutcome = $_POST['resolution_kind'] ?? '';
    $reason = $_POST['reason'] ?? '';
    $evidence = $_POST['evidence'] ?? '';
    $acknowledge = $_POST['confirmed'] ?? '';

    if (!is_string($token) || !hash_equals($_SESSION['uv_resolution_csrf'], $token)) {
        $error = 'Security check failed. Refresh the page and try again.';
    } elseif (!is_string($selectedOutcome) || !array_key_exists($selectedOutcome, $outcomes)) {
        $error = 'Choose a valid verified visit outcome.';
    } elseif (!is_string($reason) || strlen(trim($reason)) < 25 || strlen(trim($reason)) > 1000) {
        $error = 'Enter a clear reason between 25 and 1000 characters.';
    } elseif (!is_string($evidence) || strlen(trim($evidence)) < 15 || strlen(trim($evidence)) > 500) {
        $error = 'Describe the evidence or verification source in 15 to 500 characters.';
    } elseif ($acknowledge !== 'yes') {
        $error = 'Confirm you have verified the visit outcome and checked the clinical record.';
    } else {
        try {
            $pdo->beginTransaction();

            // Lock visit FIRST to serialize against clinical consultation-start requests.
            $lockVisit = $pdo->prepare('SELECT patient_id, visit_status FROM patient_visits WHERE visit_id = ? FOR UPDATE');
            $lockVisit->execute([$visitId]);
            $current = $lockVisit->fetch(PDO::FETCH_ASSOC);
            if (!$current || $current['visit_status'] !== 'Waiting') {
                throw new DomainException('This visit is not Waiting. It cannot be administratively resolved.');
            }

            // Even previously completed/handover consultations rule out an LWBS/check-in-error classification.
            $consultation = $pdo->prepare('SELECT consultation_id FROM consultations WHERE visit_id = ? LIMIT 1 FOR UPDATE');
            $consultation->execute([$visitId]);
            if ($consultation->fetchColumn()) {
                throw new DomainException('This visit has clinical consultation history. Contact the responsible clinician.');
            }

            $previous = $pdo->prepare('SELECT resolution_id FROM visit_resolutions WHERE visit_id = ? LIMIT 1 FOR UPDATE');
            $previous->execute([$visitId]);
            if ($previous->fetchColumn()) {
                throw new DomainException('This visit has already been resolved.');
            }

            $kind = $outcomes[$selectedOutcome]['kind'];
            $newStatus = $outcomes[$selectedOutcome]['status'];

            $update = $pdo->prepare("UPDATE patient_visits SET visit_status = ? WHERE visit_id = ? AND visit_status = 'Waiting'");
            $update->execute([$newStatus, $visitId]);
            if ($update->rowCount() !== 1) {
                throw new RuntimeException('The visit changed while being reviewed.');
            }

            $write = $pdo->prepare('INSERT INTO visit_resolutions
                (visit_id, previous_status, final_status, resolution_kind, reason, evidence, resolved_by)
                VALUES (?, ?, ?, ?, ?, ?, ?)');
            $write->execute([
                $visitId, 'Waiting', $newStatus, $kind,
                trim($reason), trim($evidence), (int) $userId,
            ]);

            vrAudit($pdo, (int) $userId, 'Resolved waiting visit as ' . $kind . ' with verified reason; resolution recorded', $visitId);
            $pdo->commit();
            $_SESSION['uv_resolution_csrf'] = bin2hex(random_bytes(32));
            // A one-time message is tied to the authenticated user and visit.
            // URL query parameters must never assert that a database write succeeded.
            $_SESSION['uv_resolution_flash'] = [
                'visit_id' => $visitId,
                'user_id' => (int) $userId,
            ];
            header('Location: resolve-visit.php?' . http_build_query(['visit_id' => $visitId]), true, 303);
            exit;
        } catch (DomainException $e) {
            if ($pdo->inTransaction()) { $pdo->rollBack(); }
            $error = $e->getMessage();
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) { $pdo->rollBack(); }
            error_log('HMS visit resolution failed: ' . $e->getMessage());
            $error = 'Resolution could not be saved. No visit changes were committed. Check migration and server logs.';
        }
    }
}

try {
    $details = $pdo->prepare('SELECT pv.visit_id, pv.patient_id, pv.visit_type, pv.visit_status, pv.check_in_at,
        p.first_name, p.last_name,
        COALESCE(u.username, \'Unknown\') AS checked_in_by_username
        FROM patient_visits pv
        INNER JOIN patients p ON p.patient_id = pv.patient_id
        LEFT JOIN users u ON u.user_id = pv.checked_in_by
        WHERE pv.visit_id = ? LIMIT 1');
    $details->execute([$visitId]);
    $visit = $details->fetch(PDO::FETCH_ASSOC);
    if (!$visit) {
        http_response_code(404);
        exit('Visit not found.');
    }
    $query = $pdo->prepare('SELECT COUNT(*) FROM consultations WHERE visit_id = ?');
    $query->execute([$visitId]);
    $linkedConsultations = (int) $query->fetchColumn();
    $resolutionQuery = $pdo->prepare('SELECT vr.resolution_kind, vr.final_status, vr.reason, vr.evidence,
        vr.resolved_at, COALESCE(u.username, \'Unknown\') AS resolved_by_username
        FROM visit_resolutions vr
        LEFT JOIN users u ON u.user_id = vr.resolved_by
        WHERE vr.visit_id = ? LIMIT 1');
    $resolutionQuery->execute([$visitId]);
    $resolution = $resolutionQuery->fetch(PDO::FETCH_ASSOC);

    // Audit an individual detail read; no details are rendered if audit fails.
    vrAudit($pdo, (int) $userId, 'Reviewed administrator visit resolution details', $visitId);
} catch (Throwable $e) {
    error_log('HMS visit resolution detail lookup/audit failed: ' . $e->getMessage());
    http_response_code(503);
    exit('Unable to show the visit safely. Apply the database migration and verify audit logging.');
}

// Consume this notification once, only after a real committed resolution.
// A manually supplied ?success=1 query parameter has no effect.
if ($method === 'GET') {
    $flash = $_SESSION['uv_resolution_flash'] ?? null;
    unset($_SESSION['uv_resolution_flash']);
    $success = is_array($flash)
        && isset($flash['visit_id'], $flash['user_id'])
        && (int) $flash['visit_id'] === $visitId
        && (int) $flash['user_id'] === (int) $userId
        && is_array($resolution)
        && $resolution['final_status'] === $visit['visit_status'];
}

$eligible = $visit['visit_status'] === 'Waiting' && $linkedConsultations === 0 && !$resolution;
$page_title = 'Resolve Visit';
require_once __DIR__ . '/includes/header.php';
?>
<link rel="stylesheet" href="/assets/css/admin-unresolved-visits.css?v=2">
<div class="dashboard-container">
    <?php require_once __DIR__ . '/includes/sidebar.php'; ?>
    <main class="main-content uv-page">
        <div class="page-heading uv-heading">
            <div>
                <span class="uv-eyebrow">ADMINISTRATION / UNRESOLVED VISITS</span>
                <h1>Review Visit #<?= $visitId ?></h1>
                <p>Verify the outcome before closing an administrative waiting visit. No clinical notes can be changed here.</p>
            </div>
            <a class="uv-secondary" href="unresolved-visits.php">Back to Unresolved Visits</a>
        </div>

        <?php if ($error !== ''): ?><div class="uv-error" role="alert"><?= vrH($error) ?></div><?php endif; ?>
        <?php if ($success): ?><div class="uv-success" role="status">Visit resolution recorded with a reason, verification source, and audit event.</div><?php endif; ?>

        <section class="uv-resolution-card">
            <h2>Patient Visit</h2>
            <div class="uv-detail-grid">
                <div class="uv-detail"><small>Patient</small><strong><?= vrH($visit['first_name'] . ' ' . $visit['last_name']) ?> (Patient #<?= (int) $visit['patient_id'] ?>)</strong></div>
                <div class="uv-detail"><small>Visit</small><strong>#<?= $visitId ?> — <?= vrH($visit['visit_type']) ?></strong></div>
                <div class="uv-detail"><small>Check-in</small><strong><?= vrH(vrDate($visit['check_in_at'])) ?></strong></div>
                <div class="uv-detail"><small>Current status</small><strong><?= vrH($visit['visit_status']) ?></strong></div>
                <div class="uv-detail"><small>Checked in by</small><strong><?= vrH($visit['checked_in_by_username']) ?></strong></div>
                <div class="uv-detail"><small>Linked consultations</small><strong><?= $linkedConsultations ?></strong></div>
            </div>
            <?php if (!$eligible && !$resolution): ?>
                <div class="uv-warning" role="note">Administrative resolution is not allowed. The visit is not Waiting or it already has clinical consultation history. Refer it to the responsible clinician or approved escalation process.</div>
            <?php endif; ?>
            <?php if ($resolution): ?>
                <div class="uv-success">Resolved: <strong><?= vrH($resolution['resolution_kind']) ?></strong> on <?= vrH(vrDate($resolution['resolved_at'])) ?> by <?= vrH($resolution['resolved_by_username']) ?>.</div>
                <p><strong>Reason:</strong> <?= nl2br(vrH($resolution['reason'])) ?></p>
                <p><strong>Verification source:</strong> <?= nl2br(vrH($resolution['evidence'])) ?></p>
            <?php endif; ?>
        </section>

        <?php if ($eligible): ?>
            <section class="uv-resolution-card" aria-labelledby="resolution-form-heading">
                <h2 id="resolution-form-heading">Record a Verified Visit Outcome</h2>
                <div class="uv-warning" role="note">
                    Choose only an outcome supported by evidence. <strong>Check-in Error</strong> means an incorrect or duplicate registration.
                    <strong>Left Without Being Seen</strong> means the patient departed before any consultation began.
                    The outcomes are stored separately; neither deletes the visit.
                </div>
                <form method="post" action="resolve-visit.php?visit_id=<?= $visitId ?>" class="uv-resolution-form"
                      onsubmit="return confirm('Confirm this VERIFIED administrative outcome for Visit #<?= $visitId ?>? The visit will leave the active waiting list.');">
                    <input type="hidden" name="csrf_token" value="<?= vrH($_SESSION['uv_resolution_csrf']) ?>">
                    <label>Verified outcome
                        <select name="resolution_kind" required>
                            <option value="">Choose an outcome</option>
                            <option value="check_in_error" <?= $selectedOutcome === 'check_in_error' ? 'selected' : '' ?>>Check-in Error — Cancelled</option>
                            <option value="left_without_being_seen" <?= $selectedOutcome === 'left_without_being_seen' ? 'selected' : '' ?>>Left Without Being Seen</option>
                        </select>
                    </label>
                    <label>Reason for the decision (25–1000 characters)
                        <textarea name="reason" minlength="25" maxlength="1000" required placeholder="Explain what occurred and why this resolution is appropriate."><?= vrH($reason) ?></textarea>
                    </label>
                    <label>Source of verification (15–500 characters)
                        <textarea name="evidence" minlength="15" maxlength="500" required placeholder="Who confirmed the outcome, when, and what records were checked?"><?= vrH($evidence) ?></textarea>
                    </label>
                    <label class="uv-check">
                        <input name="confirmed" type="checkbox" value="yes" required>
                        <span>I have verified the visit outcome, checked that no consultation was started, and understand that this action is audit-logged. I am not inferring a patient departure merely from elapsed time.</span>
                    </label>
                    <div class="uv-resolution-actions">
                        <button type="submit" class="uv-button">Record Visit Resolution</button>
                        <a class="uv-secondary" href="unresolved-visits.php">Cancel and return</a>
                    </div>
                </form>
            </section>
        <?php endif; ?>
    </main>
</div>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
