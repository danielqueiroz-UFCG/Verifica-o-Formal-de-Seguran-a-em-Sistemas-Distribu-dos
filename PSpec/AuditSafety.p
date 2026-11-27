// Initial monitor for AuditSafety. Validate and refine with the installed P version.
spec AuditSafety observes eAccessGranted, eAuditRecorded
{
    var accessNeedsAudit: bool;
    start state Init {
        entry { accessNeedsAudit = false; }
        on eAccessGranted do { accessNeedsAudit = true; }
        on eAuditRecorded do { accessNeedsAudit = false; }
    }
}
