
<?php include_once __DIR__ . '/databases/consultations-process.php'; ?>

<main class="clinical-main cw-page">
    <div class="clinical-page-heading">
        <div>
            <div class="clinical-eyebrow">SHARED CLINICAL WORKSPACE</div>
            <h1>Consultations</h1>
            <p>Continue your consultations and monitor the clinic queue. Clinical notes are edited only in the existing secure consultation form.</p>
        </div>
        <a class="cw-button cw-button-outline" href="/clinical/consultation-history.php">Consultation History</a>
    </div>

    <!-- Summary stats for the current clinician's own consultations and clinic-wide workflow -->
    <section class="clinical-stats" aria-label="Consultation summary">
        <div class="clinical-stat"><span>My In-Progress</span><strong><?= (int) $stats['mine_in_progress'] ?></strong><small>Consultations you can continue</small></div>
        <div class="clinical-stat"><span>In Progress — Clinic</span><strong><?= (int) $stats['clinic_in_progress'] ?></strong><small>All clinicians currently attending patients</small></div>
        <div class="clinical-stat"><span>Waiting Patients</span><strong><?= (int) $stats['waiting'] ?></strong><small>Patients awaiting a clinician</small></div>
        <div class="clinical-stat"><span>Completed by Me</span><strong><?= (int) $stats['my_completed'] ?></strong><small>All your completed consultation records</small></div>
    </section>

    <!-- The following sections display the current clinician's own in-progress consultations, the oldest waiting patients, other clinicians' active consultations, and the current clinician's recent completed consultations. -->
    <section class="clinical-card cw-section" aria-labelledby="cw-mine-title">
        <div class="clinical-card-heading">
            <div><h2 id="cw-mine-title">My In-Progress Consultations</h2>
                 <p>Only your own in-progress consultations can be continued or completed by your account.</p></div>
            <span class="clinical-note-pill">Up to 10</span>
        </div>
        <div class="clinical-table-scroll">
            <table class="clinical-table cw-table">
                <thead><tr><th>Consultation</th><th>Patient</th><th>Visit</th><th>Started</th><th>Action</th></tr></thead>
                <tbody>
                <?php if (!$myConsultations): ?><tr><td colspan="5" class="clinical-empty">No consultations in progress under your account.</td></tr><?php endif; ?>
                <?php foreach ($myConsultations as $c): ?><tr>
                    <td><strong>#<?= (int) $c['consultation_id'] ?></strong></td>
                    <td><?= cwEscape($c['first_name'] . ' ' . $c['last_name']) ?><span class="cw-subline">Patient #<?= (int) $c['patient_id'] ?></span></td>
                    <td>#<?= (int) $c['visit_id'] ?></td>
                    <td><?= cwDate($c['consultation_date']) ?></td>
                    <td><a class="cw-button cw-button-primary" href="/clinical/consultation.php?visit_id=<?= (int) $c['visit_id'] ?>">Continue Consultation</a></td>
                </tr><?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <!-- The following section displays the oldest waiting patients, including unresolved visits from prior dates. -->
    <section class="clinical-card cw-section" aria-labelledby="cw-waiting-title">
        <div class="clinical-card-heading">
            <div><h2 id="cw-waiting-title">Patients Waiting for Care</h2>
                <p>Oldest waiting visits first. Open Visit to review history before starting a consultation.</p></div>
            <a class="cw-button cw-button-outline" href="/clinical/waiting-list.php">Full Waiting List</a>
        </div>
        <div class="clinical-table-scroll">
            <table class="clinical-table cw-table">
                <thead><tr><th>Visit</th><th>Patient</th><th>Visit Type</th><th>Checked In</th><th>Action</th></tr></thead>
                <tbody>
                <?php if (!$waitingVisits): ?><tr><td colspan="5" class="clinical-empty">No patients are currently waiting.</td></tr><?php endif; ?>
                <?php foreach ($waitingVisits as $visit): ?><tr>
                    <td><strong>#<?= (int) $visit['visit_id'] ?></strong></td>
                    <td><?= cwEscape($visit['first_name'] . ' ' . $visit['last_name']) ?><span class="cw-subline">Patient #<?= (int) $visit['patient_id'] ?></span></td>
                    <td><?= cwEscape($visit['visit_type']) ?></td>
                    <td><?= cwDate($visit['check_in_at']) ?></td>
                    <td><a class="cw-button cw-button-outline" href="/clinical/consultation.php?visit_id=<?= (int) $visit['visit_id'] ?>">Open Visit</a></td>
                </tr><?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <!-- The following section displays other clinicians' active consultations, but only metadata is shown. Their in-progress notes are not displayed and cannot be edited here. -->
    <section class="clinical-card cw-section" aria-labelledby="cw-other-title">
        <div class="clinical-card-heading">
            <div><h2 id="cw-other-title">Other Clinicians' Active Consultations</h2>
                <p>For coordination only. Their in-progress notes are not displayed and cannot be edited here.</p></div>
            <span class="clinical-note-pill">Up to 10</span>
        </div>
        <div class="clinical-table-scroll">
            <table class="clinical-table cw-table">
                <thead><tr><th>Consultation</th><th>Patient</th><th>Visit</th><th>Clinician</th><th>Started</th></tr></thead>
                <tbody>
                <?php if (!$otherConsultations): ?><tr><td colspan="5" class="clinical-empty">No other clinicians have active consultations.</td></tr><?php endif; ?>
                <?php foreach ($otherConsultations as $c): ?><tr>
                    <td><strong>#<?= (int) $c['consultation_id'] ?></strong></td>
                    <td><?= cwEscape($c['patient_first'] . ' ' . $c['patient_last']) ?><span class="cw-subline">Patient #<?= (int) $c['patient_id'] ?></span></td>
                    <td>#<?= (int) $c['visit_id'] ?></td>
                    <td><?= cwEscape($c['clinician_first'] . ' ' . $c['clinician_last']) ?><span class="cw-subline"><?= cwEscape($c['professional_role']) ?></span></td>
                    <td><?= cwDate($c['consultation_date']) ?></td>
                </tr><?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <!-- The following section displays the current clinician's recent completed consultations. These records are read-only and can be viewed but not edited. -->
    <section class="clinical-card cw-section" aria-labelledby="cw-completed-title">
        <div class="clinical-card-heading">
            <div><h2 id="cw-completed-title">My Recent Completed Consultations</h2>
                 <p>Read-only records. Older records can be found in Consultation History.</p></div>
            <a class="cw-button cw-button-outline" href="/clinical/consultation-history.php?mine=1">View All Mine</a>
        </div>
        <div class="clinical-table-scroll">
            <table class="clinical-table cw-table">
                <thead><tr><th>Consultation</th><th>Patient</th><th>Visit</th><th>Date</th><th>Action</th></tr></thead>
                <tbody>
                <?php if (!$myRecentCompleted): ?><tr><td colspan="5" class="clinical-empty">You have no completed consultations yet.</td></tr><?php endif; ?>
                <?php foreach ($myRecentCompleted as $c): ?><tr>
                    <td><strong>#<?= (int) $c['consultation_id'] ?></strong></td>
                    <td><?= cwEscape($c['first_name'] . ' ' . $c['last_name']) ?><span class="cw-subline">Patient #<?= (int) $c['patient_id'] ?></span></td>
                    <td><?= $c['visit_id'] ? '#' . (int) $c['visit_id'] : 'Legacy record' ?></td>
                    <td><?= cwDate($c['consultation_date']) ?></td>
                    <td><a class="cw-button cw-button-outline" href="/clinical/consultation-record.php?consultation_id=<?= (int) $c['consultation_id'] ?>">View Record</a></td>
                </tr><?php endforeach; ?>
                </tbody>
            </table>
        </div>
    </section>

    <p class="cw-bottom-note">Consultations are started, saved, and completed only through the existing visit-linked workflow. This page cannot modify clinical records. Sensitive access is audited.</p>
</main>
<?php require_once __DIR__ . '/includes/footer.php'; ?>
