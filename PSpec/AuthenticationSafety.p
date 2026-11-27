// Initial monitor for AuthenticationSafety. Validate and refine with the installed P version.
spec AuthenticationSafety observes eCredentialsAccepted, eMFAAccepted, eAccessGranted, eSessionRevoked
{
    var credentialsOK: bool;
    var mfaOK: bool;
    start state Init {
        entry { credentialsOK = false; mfaOK = false; }
        on eCredentialsAccepted do { credentialsOK = true; mfaOK = false; }
        on eMFAAccepted do { mfaOK = true; }
        on eAccessGranted do { assert credentialsOK && mfaOK, "SECURITY VIOLATION: access without credentials and MFA."; }
        on eSessionRevoked do { credentialsOK = false; mfaOK = false; }
    }
}
