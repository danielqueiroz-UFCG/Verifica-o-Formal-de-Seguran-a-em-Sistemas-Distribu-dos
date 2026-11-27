
// Initial abstract gateway model.
// This model is a starting point; real distributed server machines are a later increment.
machine SecurityGateway
{
    var failedAttempts: int;
    var authenticated: bool;
    var mfaOK: bool;
    var accountLocked: bool;
    var sessionActive: bool;

    // Initialize persistent account state only once.
    start state Init
    {
        entry
        {
            failedAttempts = 0;
            accountLocked = false;
            authenticated = false;
            mfaOK = false;
            sessionActive = false;

            goto WaitingCredentials;
        }
    }

    state WaitingCredentials
    {
        entry
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
        }

        on eSubmitValidCredentials do
        {
            if (!accountLocked)
            {
                authenticated = true;
                announce eCredentialsAccepted;
                goto WaitingMFA;
            }
            else { announce eAuthenticationRejected; }
        }

        on eSubmitInvalidCredentials do
        {
            if (!accountLocked)
            {
                failedAttempts = failedAttempts + 1;
                announce eCredentialRejected;

                if (failedAttempts >= 3)
                {
                    accountLocked = true;
                    announce eAccountLocked;
                }
            }
            else { announce eAuthenticationRejected; }
        }

        on eRequestApplicationResource do { announce eAccessDenied; announce eResourceAccessDenied; }
        on eRequestDatabaseResource do { announce eAccessDenied; announce eResourceAccessDenied; }
        on eSubmitValidMFA do { announce eAuthenticationRejected; }
        on eSubmitInvalidMFA do { announce eAuthenticationRejected; }
        on eSessionEnded do { announce eAccessDenied; }
        on eRevokeSession do { announce eAccessDenied; }
    }

    state WaitingMFA
    {
        on eSubmitValidMFA do
        {
            if (authenticated && !accountLocked)
            {
                mfaOK = true;
                sessionActive = true;
                announce eMFAAccepted;
                announce eSessionCreated;
                goto Authenticated;
            }
            else { announce eAuthenticationRejected; }
        }

        on eSubmitInvalidMFA do
        {
            mfaOK = false;
            announce eMFARejected;
            goto Denied;
        }

        on eRequestApplicationResource do { announce eAccessDenied; announce eResourceAccessDenied; }
        on eRequestDatabaseResource do { announce eAccessDenied; announce eResourceAccessDenied; }
        on eSubmitValidCredentials do { announce eAuthenticationRejected; }
        on eSubmitInvalidCredentials do { announce eAuthenticationRejected; }

        on eSessionEnded do
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
            announce eSessionRevoked;
            goto WaitingCredentials;
        }

        on eRevokeSession do
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
            announce eSessionRevoked;
            goto WaitingCredentials;
        }
    }

    state Authenticated
    {
        on eRequestApplicationResource do
        {
            if (authenticated && mfaOK && sessionActive && !accountLocked)
            {
                announce eAccessGranted;
                announce eResourceAccessGranted;
            }
            else
            {
                announce eAccessDenied;
                announce eResourceAccessDenied;
            }
        }

        on eRequestDatabaseResource do
        {
            if (authenticated && mfaOK && sessionActive && !accountLocked)
            {
                announce eAccessGranted;
                announce eResourceAccessGranted;
            }
            else
            {
                announce eAccessDenied;
                announce eResourceAccessDenied;
            }
        }

        on eSessionEnded do
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
            announce eSessionRevoked;
            goto WaitingCredentials;
        }

        on eRevokeSession do
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
            announce eSessionRevoked;
            goto WaitingCredentials;
        }

        on eSubmitValidCredentials do { announce eAuthenticationRejected; }
        on eSubmitInvalidCredentials do { announce eAuthenticationRejected; }
        on eSubmitValidMFA do { announce eAuthenticationRejected; }
        on eSubmitInvalidMFA do { announce eAuthenticationRejected; }
    }

    state Denied
    {
        on eRequestApplicationResource do { announce eAccessDenied; announce eResourceAccessDenied; }
        on eRequestDatabaseResource do { announce eAccessDenied; announce eResourceAccessDenied; }
        on eSubmitValidCredentials do { announce eAuthenticationRejected; }
        on eSubmitInvalidCredentials do { announce eAuthenticationRejected; }
        on eSubmitValidMFA do { announce eAuthenticationRejected; }
        on eSubmitInvalidMFA do { announce eAuthenticationRejected; }

        on eSessionEnded do
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
            goto WaitingCredentials;
        }

        on eRevokeSession do
        {
            authenticated = false;
            mfaOK = false;
            sessionActive = false;
            goto WaitingCredentials;
        }
    }
}
