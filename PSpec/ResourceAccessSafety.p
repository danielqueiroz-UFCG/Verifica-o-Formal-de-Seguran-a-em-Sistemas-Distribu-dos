// Initial monitor for ResourceAccessSafety. Validate and refine with the installed P version.
spec ResourceAccessSafety observes eResourceAccessGranted, eAccessDenied
{
    var lastDecisionDenied: bool;
    start state Init {
        entry { lastDecisionDenied = false; }
        on eAccessDenied do { lastDecisionDenied = true; }
        on eResourceAccessGranted do { assert !lastDecisionDenied, "SECURITY VIOLATION: resource granted after denial in same observed sequence."; lastDecisionDenied = false; }
    }
}
