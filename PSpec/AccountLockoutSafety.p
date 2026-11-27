// Initial monitor for AccountLockoutSafety. Validate and refine with the installed P version.
spec AccountLockoutSafety observes eAccountLocked, eAccessGranted
{
    var accountLocked: bool;
    start state Init {
        entry { accountLocked = false; }
        on eAccountLocked do { accountLocked = true; }
        on eAccessGranted do { assert !accountLocked, "SECURITY VIOLATION: access after account lockout."; }
    }
}
