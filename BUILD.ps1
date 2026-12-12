param(
    [string]$Apl = 'apl'
)
$ErrorActionPreference = 'Stop'
if (Test-Path -LiteralPath $Apl -PathType Leaf) {
    $Apl = (Get-Item -LiteralPath $Apl).FullName
} else {
    $Apl = (Get-Command -Name $Apl -CommandType Application -ErrorAction Stop).Source
}
$src = Join-Path $PSScriptRoot 'fsearch.apl'
$build = Join-Path $PSScriptRoot 'build'
& $Apl --check $src
if ($LASTEXITCODE -ne 0) { throw 'APL check failed.' }
$lines = @(& $Apl compile-native-release $src $build)
$code = $LASTEXITCODE
$lines | Out-Host
if ($code -ne 0) { throw 'APL native build failed.' }
$entry = $lines | Where-Object { $_ -match '^executable: ' } | Select-Object -Last 1
if (-not $entry) { throw 'Compiler did not report an executable path.' }
$exe = $entry -replace '^executable: ', ''
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw "Missing executable: $exe" }
$dist = Join-Path $PSScriptRoot 'dist'
[void][IO.Directory]::CreateDirectory($dist)
$target = Join-Path $dist 'fsearch.exe'
Copy-Item -LiteralPath $exe -Destination $target -Force
& $target -c selftest
if ($LASTEXITCODE -ne 0) { throw 'fsearch self-test failed.' }
Write-Host "Built: $target"
