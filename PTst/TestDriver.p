machine TestValidDistributedAccess { var gateway: SecurityGateway; start state Init { entry { gateway = new SecurityGateway(); send gateway, eSubmitValidCredentials; send gateway, eSubmitValidMFA; send gateway, eRequestApplicationResource; } } }
machine TestUnauthenticatedAccess { var gateway: SecurityGateway; start state Init { entry { gateway = new SecurityGateway(); send gateway, eRequestDatabaseResource; } } }
machine TestInvalidMFA { var gateway: SecurityGateway; start state Init { entry { gateway = new SecurityGateway(); send gateway, eSubmitValidCredentials; send gateway, eSubmitInvalidMFA; send gateway, eRequestApplicationResource; } } }
machine TestAccountLockout { var gateway: SecurityGateway; start state Init { entry { gateway = new SecurityGateway(); send gateway, eSubmitInvalidCredentials; send gateway, eSubmitInvalidCredentials; send gateway, eSubmitInvalidCredentials; send gateway, eSubmitValidCredentials; send gateway, eRequestDatabaseResource; } } }
machine TestSessionRevocation { var gateway: SecurityGateway; start state Init { entry { gateway = new SecurityGateway(); send gateway, eSubmitValidCredentials; send gateway, eSubmitValidMFA; send gateway, eSessionEnded; send gateway, eRequestApplicationResource; } } }

// Regression test: failed attempts must persist across state transitions.
machine TestAccountLockoutPersistence
{
    var gateway: SecurityGateway;

    start state Init
    {
        entry
        {
            gateway = new SecurityGateway();

            // Two failed credential attempts.
            send gateway, eSubmitInvalidCredentials;
            send gateway, eSubmitInvalidCredentials;

            // Enter the MFA stage, then fail MFA.
            send gateway, eSubmitValidCredentials;
            send gateway, eSubmitInvalidMFA;

            // Return from Denied to WaitingCredentials.
            send gateway, eSessionEnded;

            // Third failed attempt must trigger account lockout.
            send gateway, eSubmitInvalidCredentials;

            // Credentials must now be rejected.
            send gateway, eSubmitValidCredentials;
        }
    }
}
