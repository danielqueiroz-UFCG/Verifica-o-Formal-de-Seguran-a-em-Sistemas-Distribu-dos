// Initial executable scenarios. Catalog SEC001-SEC100 is broader and is not yet fully encoded here.
test tcValidDistributedAccess [main=TestValidDistributedAccess]:
    assert AuthenticationSafety, AuthorizationSafety, AccountLockoutSafety, SessionSafety, CredentialLifecycleSafety, RevocationSafety in
    (union SecuritySystem, { TestValidDistributedAccess });

test tcUnauthenticatedAccess [main=TestUnauthenticatedAccess]:
    assert AuthenticationSafety, AuthorizationSafety, AccountLockoutSafety, SessionSafety, CredentialLifecycleSafety, RevocationSafety in
    (union SecuritySystem, { TestUnauthenticatedAccess });

test tcInvalidMFA [main=TestInvalidMFA]:
    assert AuthenticationSafety, AuthorizationSafety, AccountLockoutSafety, SessionSafety, CredentialLifecycleSafety, RevocationSafety in
    (union SecuritySystem, { TestInvalidMFA });

test tcAccountLockout [main=TestAccountLockout]:
    assert AuthenticationSafety, AuthorizationSafety, AccountLockoutSafety, SessionSafety, CredentialLifecycleSafety, RevocationSafety in
    (union SecuritySystem, { TestAccountLockout });

test tcSessionRevocation [main=TestSessionRevocation]:
    assert AuthenticationSafety, AuthorizationSafety, AccountLockoutSafety, SessionSafety, CredentialLifecycleSafety, RevocationSafety in
    (union SecuritySystem, { TestSessionRevocation });


test tcLockoutPersistenceRegression [main=TestAccountLockoutPersistence]:
    assert AuthenticationSafety, AuthorizationSafety, AccountLockoutSafety, SessionSafety, CredentialLifecycleSafety, RevocationSafety, AccountLockoutPersistenceSafety in
    (union SecuritySystem, { TestAccountLockoutPersistence });

