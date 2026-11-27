// Verifies that the third failed credential attempt triggers account lockout.
spec AccountLockoutPersistenceSafety observes
    eCredentialRejected, eAccountLocked, eCredentialsAccepted, eAuthenticationRejected
{
    var failedAttempts: int;
    var locked: bool;

    start state Init
    {
        entry
        {
            failedAttempts = 0;
            locked = false;
        }

        on eCredentialRejected do
        {
            failedAttempts = failedAttempts + 1;
        }

        on eAccountLocked do
        {
            assert failedAttempts >= 3,
                "SECURITY VIOLATION: account locked before three failed attempts.";

            locked = true;
        }

        on eCredentialsAccepted do
        {
            assert failedAttempts < 3 && !locked,
                "SECURITY VIOLATION: credentials accepted after the lockout threshold.";
        }

        on eAuthenticationRejected do
        {
            assert failedAttempts < 3 || locked,
                "SECURITY VIOLATION: authentication rejected without confirming the required account lockout.";
        }
    }
}
