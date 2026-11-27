// Initial monitor for ServiceIsolationSafety. Validate and refine with the installed P version.
spec ServiceIsolationSafety observes eServiceAuthenticated, eResourceAccessGranted
{
    var serviceAuthenticated: bool;
    start state Init {
        entry { serviceAuthenticated = false; }
        on eServiceAuthenticated do { serviceAuthenticated = true; }
        on eResourceAccessGranted do { assert serviceAuthenticated, "SECURITY VIOLATION: service resource access without authenticated service."; }
    }
}
