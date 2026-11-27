// Initial monitor for AuthorizationSafety. Validate and refine with the installed P version.
spec AuthorizationSafety observes eAccessGranted, eResourceAccessGranted, eAccessDenied
{
    var decisionGranted: bool;
    start state Init {
        entry { decisionGranted = false; }
        on eAccessGranted do { decisionGranted = true; }
        on eResourceAccessGranted do { assert decisionGranted, "SECURITY VIOLATION: resource grant without authorization decision."; decisionGranted = false; }
        on eAccessDenied do { decisionGranted = false; }
    }
}
