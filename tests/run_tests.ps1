# Runs every test of tigr_uuid from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH]
# random_test.tg needs Windows and linux_random_test.tg needs Linux; the other system's
# test is not run.
param([string]$Daomai = 'daomai')
$root = Split-Path $PSScriptRoot -Parent
$linux = [IO.Path]::DirectorySeparatorChar -eq '/'
$out = Join-Path ([IO.Path]::GetTempPath()) ('tigr_uuid-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $out | Out-Null
$failed = 0

$tests = @('seed_test', 'smoke_test')
if ($linux) { $tests += 'linux_random_test' } else { $tests += 'random_test' }
foreach ($t in $tests) {
    $exe = Join-Path $out "$t.exe"
    & $Daomai build (Join-Path $PSScriptRoot "$t.tg") --path $root -o $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $t (build)"; $failed++; continue }
    & $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $t (exit $LASTEXITCODE)"; $failed++ }
}
if (-not $linux) { Write-Host 'NOT RUN: linux_random_test (Linux only)' }

Remove-Item -Recurse -Force $out
if ($failed -gt 0) { Write-Host "FAILED: $failed test file(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'
exit 0
