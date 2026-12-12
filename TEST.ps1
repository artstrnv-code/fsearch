param([string]$Exe = (Join-Path $PSScriptRoot 'fsearch.exe'))
$ErrorActionPreference = 'Stop'
$Exe = (Get-Item -LiteralPath $Exe).FullName
& $Exe -c selftest
if ($LASTEXITCODE -ne 0) { throw 'Internal tests failed.' }
$root = Join-Path ([System.IO.Path]::GetTempPath()) ('fsearch-test-' + [guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($root)
function New-Fixture([string]$Name, [int]$Size, [int]$AgeHours) {
    $p = Join-Path $root $Name
    [void][IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($p))
    $stream = [IO.File]::Create($p)
    try { $stream.SetLength($Size) } finally { $stream.Dispose() }
    [IO.File]::SetLastWriteTimeUtc($p, [DateTime]::UtcNow.AddHours(-$AgeHours))
}
function Assert-Search([string[]]$Options, [string[]]$Expected) {
    $output = @(& $Exe @Options)
    if ($LASTEXITCODE -ne 0) { throw "Search failed: $($output -join ' / ')" }
    $actual = @($output | Where-Object { $_.StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase) } | ForEach-Object { $_.Substring($root.Length + 1) } | Sort-Object)
    $expectedSorted = @($Expected | Sort-Object)
    if (($actual.Count -ne $expectedSorted.Count) -or (($actual -join '|') -cne ($expectedSorted -join '|'))) {
        throw "Mismatch: expected $($expectedSorted -join ', '); got $($actual -join ', ')"
    }
    Write-Host "PASS $($Options -join ' ')"
}
try {
    New-Fixture 'APD.apk' 10485761 250
    New-Fixture 'APD1.apk' 10485761 250
    New-Fixture 'APD12.apk' 10485760 250
    New-Fixture 'APD123.apk' 10485761 250
    New-Fixture 'APD1.apks' 1 1
    New-Fixture 'APD1.apk.old' 1 1
    New-Fixture 'xAPD1.apk' 1 1
    New-Fixture 'sub\APDxy.apk' 10485762 1
    New-Fixture 'skip\APD9.apk' 10485762 250
    $unicode = ([string][char]0x0444 + [char]0x0430 + [char]0x0439 + [char]0x043B) + '.txt'
    New-Fixture $unicode 1 1
    Push-Location -LiteralPath $root
    try {
        Assert-Search @('-m','%APD$[1,2].apk%') @('APD1.apk','APD12.apk')
        Assert-Search @('-m','%APD$[1,2].apk%','-r','0') @('APD1.apk','APD12.apk')
        Assert-Search @('-m','%APD$[1,2].apk%','-r','1') @('APD1.apk','APD12.apk','sub\APDxy.apk','skip\APD9.apk')
        Assert-Search @('-m','%APD$[1,2].apk%','-recursive','1') @('APD1.apk','APD12.apk','sub\APDxy.apk','skip\APD9.apk')
        Assert-Search @('-mask','%APD$[1, 2].apk%','-s','>10MiB','-t','>200H','-r','1') @('APD1.apk','skip\APD9.apk')
        Assert-Search @('-a',"$root, !$root\skip, $root\sub",'-m','%APD$[1,2].apk%','-r','1') @('APD1.apk','APD12.apk','sub\APDxy.apk')
        Assert-Search @('-a',"$root, $root\sub, $root\sub",'-m','%APD$[1,2].apk%') @('APD1.apk','APD12.apk','sub\APDxy.apk')
        Assert-Search @('-a',"$root, $root\skip, !$root\skip",'-m','%APD$[1,2].apk%','-r','0') @('APD1.apk','APD12.apk')
        Assert-Search @('-m','*.txt%') @($unicode)
        Assert-Search @('-m','%APD.apk%;%APD1.apks%') @('APD.apk','APD1.apks')
        Assert-Search @('-m','%APD12.apk%','-size','=10MiB') @('APD12.apk')
        & $Exe -m '*' -r 2 | Out-Null
        if ($LASTEXITCODE -eq 0) { throw 'Invalid recursion value was accepted.' }
        & $Exe -m '*' -r 1 -recursive 0 | Out-Null
        if ($LASTEXITCODE -eq 0) { throw 'Duplicate recursion alias was accepted.' }
        & $Exe -mask '*' -m '*' | Out-Null
        if ($LASTEXITCODE -eq 0) { throw 'Duplicate alias was accepted.' }
        & $Exe -m '$[2,1]' | Out-Null
        if ($LASTEXITCODE -eq 0) { throw 'Invalid range was accepted.' }
    } finally { Pop-Location }
} finally {
    # Only the fresh GUID-named fixture directory is removed.
    if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force }
}
Write-Host 'Integration tests passed.'
