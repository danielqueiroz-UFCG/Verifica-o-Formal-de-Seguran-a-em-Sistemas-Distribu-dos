// Initial monitor for SessionSafety. Validate and refine with the installed P version.
spec SessionSafety observes eSessionCreated, eSessionRevoked, eAccessGranted
{
    var sessionActive: bool;
    start state Init {
        entry { sessionActive = false; }
        on eSessionCreated do { sessionActive = true; }
        on eSessionRevoked do { sessionActive = false; }
        on eAccessGranted do { assert sessionActive, "SECURITY VIOLATION: access without active session."; }
    }
}
