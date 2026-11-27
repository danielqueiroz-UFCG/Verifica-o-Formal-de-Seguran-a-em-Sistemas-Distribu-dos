// Session revocation safety monitor.
spec RevocationSafety observes eSessionCreated, eSessionRevoked, eAccessGranted
{
    var revoked: bool;

    start state Init {
        entry {
            revoked = false;
        }

        // A newly created session is not revoked.
        on eSessionCreated do {
            revoked = false;
        }

        // Mark the current session as revoked.
        on eSessionRevoked do {
            revoked = true;
        }

        // A revoked session must not grant access.
        on eAccessGranted do {
            assert !revoked,
                "SECURITY VIOLATION: access after session revocation.";
        }
    }
}