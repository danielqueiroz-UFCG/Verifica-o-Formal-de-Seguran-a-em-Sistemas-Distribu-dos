
// Credential lifecycle safety monitor.
spec CredentialLifecycleSafety observes eCredentialRejected, eCredentialsAccepted, eAccountLocked
{
    var locked: bool;

    start state Init {
        entry {
            locked = false;
        }

        // Invalid credentials are rejected without terminating the monitor.
        on eCredentialRejected do {
            assert !locked, "SECURITY VIOLATION: credential rejection event after lockout.";
        }

        // Once the account is locked, credentials must not be accepted.
        on eAccountLocked do {
            locked = true;
        }

        on eCredentialsAccepted do {
            assert !locked, "SECURITY VIOLATION: credentials accepted after lockout.";
        }
    }
}
