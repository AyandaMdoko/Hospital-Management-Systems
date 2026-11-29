<?php
/**
 * HMS | Shared Clinical Consultations workspace (Doctor + Professional Nurse)
 * Read-only dashboard. All state-changing actions remain in consultation.php.
 * Existing author-only draft editing and completion rules are not changed.
 */
require_once __DIR__ . '/../includes/clinical-auth.php';
require_once __DIR__ . '/../../config/dbconnect.php';
header('Cache-Control: no-store, private');
header('Pragma: no-cache');
header('X-Robots-Tag: noindex, nofollow');
$page_title = 'Consultations';

if (!in_array($_SERVER['REQUEST_METHOD'] ?? '', ['GET', 'HEAD'], true)) {
    header('Allow: GET, HEAD');
    http_response_code(405);
    exit('Method not allowed.');
}

function cwEscape($value): string
{
    return htmlspecialchars((string) ($value ?? ''), ENT_QUOTES, 'UTF-8');
}

function cwDate($value): string
{
    if (!$value) { return 'Not recorded'; }
    $timestamp = strtotime((string) $value);
    return $timestamp === false ? 'Not recorded' : cwEscape(date('d M Y, h:i A', $timestamp));
}

$userId = filter_var($_SESSION['user_id'] ?? null, FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1],
]);
$staffId = filter_var($_SESSION['staff_id'] ?? null, FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1],
]);
if (!$userId || !$staffId) {
    http_response_code(403);
    exit('An active linked Doctor or Nurse account is required.');
}

// Counts reflect visit status and consultation status separately. The existing
// clinical consultation workflow is the sole source of status transitions.
$statStmt = $pdo->prepare("SELECT
    (SELECT COUNT(*) FROM consultations c
      INNER JOIN patient_visits pv ON pv.visit_id = c.visit_id
      WHERE c.staff_id = ? AND c.consultation_status = 'In Progress'
        AND pv.visit_status = 'In Consultation') AS mine_in_progress,
    (SELECT COUNT(*) FROM consultations c
      INNER JOIN patient_visits pv ON pv.visit_id = c.visit_id
      WHERE c.consultation_status = 'In Progress'
        AND pv.visit_status = 'In Consultation') AS clinic_in_progress,
    (SELECT COUNT(*) FROM patient_visits pv WHERE pv.visit_status = 'Waiting') AS waiting,
    (SELECT COUNT(*) FROM consultations c
      WHERE c.staff_id = ? AND c.consultation_status = 'Completed') AS my_completed");
$statStmt->execute([(int) $staffId, (int) $staffId]);
$stats = $statStmt->fetch(PDO::FETCH_ASSOC) ?: [
    'mine_in_progress' => 0, 'clinic_in_progress' => 0,
    'waiting' => 0, 'my_completed' => 0,
];

// Only show the current clinician's OWN unfinished consultation metadata here.
// The actual editable notes are fetched by consultation.php after author checks.
$myStmt = $pdo->prepare("SELECT c.consultation_id, c.visit_id, c.consultation_date,
       pv.check_in_at, pv.visit_type, p.patient_id, p.first_name, p.last_name
    FROM consultations c
    INNER JOIN patient_visits pv ON pv.visit_id = c.visit_id
    INNER JOIN patients p ON p.patient_id = pv.patient_id
    WHERE c.staff_id = ? AND c.consultation_status = 'In Progress'
      AND pv.visit_status = 'In Consultation' AND c.patient_id = pv.patient_id
    ORDER BY c.consultation_date ASC, c.consultation_id ASC LIMIT 10");
$myStmt->execute([(int) $staffId]);
$myConsultations = $myStmt->fetchAll(PDO::FETCH_ASSOC);

// Other clinicians' in-progress consultations: metadata only, NO draft notes
// and NO edit/continue action. Active care is visible as part of clinic workflow.
$otherStmt = $pdo->prepare("SELECT c.consultation_id, c.visit_id, c.consultation_date,
       p.patient_id, p.first_name AS patient_first, p.last_name AS patient_last,
       s.first_name AS clinician_first, s.last_name AS clinician_last, s.professional_role
    FROM consultations c
    INNER JOIN patient_visits pv ON pv.visit_id = c.visit_id
    INNER JOIN patients p ON p.patient_id = pv.patient_id
    INNER JOIN staff s ON s.staff_id = c.staff_id
    WHERE c.staff_id <> ? AND c.consultation_status = 'In Progress'
      AND pv.visit_status = 'In Consultation' AND c.patient_id = pv.patient_id
    ORDER BY c.consultation_date ASC, c.consultation_id ASC LIMIT 10");
$otherStmt->execute([(int) $staffId]);
$otherConsultations = $otherStmt->fetchAll(PDO::FETCH_ASSOC);

// Oldest waiting patients first, including unresolved visits from prior dates.
$waitingStmt = $pdo->query("SELECT pv.visit_id, pv.patient_id, pv.check_in_at,
       pv.visit_type, p.first_name, p.last_name
    FROM patient_visits pv
    INNER JOIN patients p ON p.patient_id = pv.patient_id
    WHERE pv.visit_status = 'Waiting'
    ORDER BY pv.check_in_at ASC, pv.visit_id ASC LIMIT 8");
$waitingVisits = $waitingStmt->fetchAll(PDO::FETCH_ASSOC);

// Recently completed records by this clinician; historic (visit_id NULL)
// consultations are supported with a LEFT JOIN.
$recentStmt = $pdo->prepare("SELECT c.consultation_id, c.visit_id, c.consultation_date,
       p.patient_id, p.first_name, p.last_name
    FROM consultations c
    INNER JOIN patients p ON p.patient_id = c.patient_id
    WHERE c.staff_id = ? AND c.consultation_status = 'Completed'
    ORDER BY c.consultation_date DESC, c.consultation_id DESC LIMIT 5");
$recentStmt->execute([(int) $staffId]);
$myRecentCompleted = $recentStmt->fetchAll(PDO::FETCH_ASSOC);

// Every patient-linked row displayed on this page is traceable. If auditing
// fails, do not disclose these clinical queue/history records.
try {
    $pdo->beginTransaction();
    $audit = $pdo->prepare('INSERT INTO audit_logs (user_id, action, entity_type, entity_id) VALUES (?, ?, ?, ?)');
    $seenConsultations = [];
    foreach ([$myConsultations, $otherConsultations, $myRecentCompleted] as $group) {
        foreach ($group as $row) {
            $consultationId = (int) $row['consultation_id'];
            if (isset($seenConsultations[$consultationId])) { continue; }
            $seenConsultations[$consultationId] = true;
            $audit->execute([(int) $userId, 'Listed clinical consultation in consultations workspace', 'Consultation', $consultationId]);
        }
    }
    foreach ($waitingVisits as $row) {
        $audit->execute([(int) $userId, 'Listed waiting patient visit in consultations workspace', 'Patient Visit', (int) $row['visit_id']]);
    }
    $pdo->commit();
} catch (Throwable $e) {
    if ($pdo->inTransaction()) { $pdo->rollBack(); }
    error_log('Clinical consultations workspace audit failure: ' . $e->getMessage());
    http_response_code(503);
    exit('Unable to log consultation workspace access. Please contact the administrator.');
}

require_once __DIR__ . '/../includes/header.php';
require_once __DIR__ . '/../includes/sidebar.php';
?>