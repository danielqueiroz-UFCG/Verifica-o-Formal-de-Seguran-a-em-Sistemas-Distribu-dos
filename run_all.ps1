$ErrorActionPreference = "Stop"
Write-Host "== P compiler version =="
p --version
if ($LASTEXITCODE -ne 0) { throw "Could not read P version." }
Write-Host "== Compile =="
p compile
if ($LASTEXITCODE -ne 0) { throw "P compilation failed. Inspect compiler output." }
$tests = @("tcValidDistributedAccess", "tcUnauthenticatedAccess", "tcInvalidMFA", "tcAccountLockout", "tcSessionRevocation")
foreach ($test in $tests) {
  Write-Host "== Checking $test =="
  p check -tc $test -s 100
  if ($LASTEXITCODE -ne 0) { Write-Warning "Failure/counterexample or checker error for $test. Inspect PCheckerOutput." }
}
