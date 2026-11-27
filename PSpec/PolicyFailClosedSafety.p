// Initial monitor for PolicyFailClosedSafety. Validate and refine with the installed P version.
spec PolicyFailClosedSafety observes ePolicyViolation, eAccessGranted
{
    var policyViolationSeen: bool;
    start state Init {
        entry { policyViolationSeen = false; }
        on ePolicyViolation do { policyViolationSeen = true; }
        on eAccessGranted do { assert !policyViolationSeen, "SECURITY VIOLATION: access granted after policy violation."; }
    }
}
