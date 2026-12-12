param([string]$Exe = (Join-Path $PSScriptRoot 'dist\fsearch.exe'), [switch]$Clipboard)
$ErrorActionPreference = 'Stop'
# APL native stdout is UTF-8; Windows PowerShell must decode it accordingly.
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8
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
        & $Exe -a (Join-Path $root 'missing-directory') -m '*' | Out-Null
        if ($LASTEXITCODE -ne 3) { throw 'Missing directory must return exit code 3.' }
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

# File-operation tests use a fresh private LOCALAPPDATA and never touch the
# normal fsearch buffer. Clipboard tests are opt-in and replace the clipboard.
$opsRoot = Join-Path ([IO.Path]::GetTempPath()) ('fsearch-buffer-test-' + [guid]::NewGuid().ToString('N'))
$originalLocalAppData = $env:LOCALAPPDATA
function Assert-Op([string[]]$Options, [int]$ExpectedCode = 0) {
    $output = @(& $Exe @Options)
    if ($LASTEXITCODE -ne $ExpectedCode) {
        throw "Unexpected exit code $LASTEXITCODE (expected $ExpectedCode): $($Options -join ' '); $($output -join ' / ')"
    }
    Write-Host "PASS $($Options -join ' ')" -ForegroundColor Green
    return ($output -join "`n")
}
function Assert-That([bool]$Condition, [string]$Message) {
    if (-not $Condition) { throw $Message }
}
try {
    $env:LOCALAPPDATA = Join-Path $opsRoot 'profile'
    $src = Join-Path $opsRoot 'source'
    $dst = Join-Path $opsRoot 'destination'
    $dst2 = Join-Path $opsRoot 'destination2'
    foreach ($d in @($env:LOCALAPPDATA, $src, $dst, $dst2)) {
        [void][IO.Directory]::CreateDirectory($d)
    }
    $file = Join-Path $src 'one.txt'
    $moved = Join-Path $src 'two.txt'
    [IO.File]::WriteAllText($file, 'source data')
    [IO.File]::WriteAllText($moved, 'move data')
    $empty = Assert-Op @('-c','bf')
    Assert-That ($empty -match 'BUFFER: EMPTY') 'Initial buffer must be empty.'

    # Persisted COPY; changing working directory must not change the source.
    $null = Assert-Op @('-c','cp','-p',$file)
    $queued = Assert-Op @('-c','bf')
    Assert-That (($queued -match 'BUFFER: COPY') -and $queued.Contains($file)) 'COPY state did not persist.'
    Push-Location -LiteralPath $dst
    try { $null = Assert-Op @('-c','ins') } finally { Pop-Location }
    Assert-That ((Test-Path -LiteralPath $file) -and ([IO.File]::ReadAllText((Join-Path $dst 'one.txt')) -eq 'source data')) 'COPY result invalid.'
    $null = Assert-Op @('-c','ins','-p',$dst2)
    Assert-That (Test-Path -LiteralPath (Join-Path $dst2 'one.txt')) 'Repeated COPY failed.'

    # Conflict policies. No overwrite without explicit consent.
    [IO.File]::WriteAllText((Join-Path $dst 'one.txt'), 'existing')
    $null = Assert-Op @('-c','ins','-p',$dst) 3
    Assert-That ([IO.File]::ReadAllText((Join-Path $dst 'one.txt')) -eq 'existing') 'Default paste overwrote destination.'
    Assert-That ([IO.File]::ReadAllText($file) -eq 'source data') 'Failed COPY modified the source.'
    $state = Assert-Op @('-c','bf')
    Assert-That (($state -match 'BUFFER: COPY') -and $state.Contains($file)) 'Failed COPY lost buffer state.'
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','skip-existing')
    Assert-That ([IO.File]::ReadAllText((Join-Path $dst 'one.txt')) -eq 'existing') 'skip-existing overwrote destination.'
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','rename, dry-run')
    Assert-That (-not (Test-Path -LiteralPath (Join-Path $dst 'one (1).txt'))) 'dry-run created a file.'
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','rename')
    Assert-That ([IO.File]::ReadAllText((Join-Path $dst 'one (1).txt')) -eq 'source data') 'rename failed.'
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','overwrite')
    Assert-That ([IO.File]::ReadAllText((Join-Path $dst 'one.txt')) -eq 'source data') 'overwrite failed.'

    # CUT remains a reference until ins; successful item disappears from buffer.
    $null = Assert-Op @('-c','ct','-p',$moved)
    Assert-That (Test-Path -LiteralPath $moved) 'ct moved a file before ins.'
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','dry-run')
    Assert-That (Test-Path -LiteralPath $moved) 'CUT dry-run changed the source.'
    $null = Assert-Op @('-c','ins','-p',$dst)
    Assert-That ((-not (Test-Path -LiteralPath $moved)) -and (Test-Path -LiteralPath (Join-Path $dst 'two.txt'))) 'CUT failed.'
    $empty = Assert-Op @('-c','bf')
    Assert-That ($empty -match 'BUFFER: EMPTY') 'Successful CUT did not clear buffer.'

    # Queue current folder itself, including nested data and empty directories.
    $folder = Join-Path $src 'project'
    [void][IO.Directory]::CreateDirectory((Join-Path $folder 'nested'))
    [void][IO.Directory]::CreateDirectory((Join-Path $folder 'empty'))
    [IO.File]::WriteAllText((Join-Path $folder 'nested\data.bin'), 'nested')
    Push-Location -LiteralPath $folder
    try { $null = Assert-Op @('-c','cp') } finally { Pop-Location }
    $null = Assert-Op @('-c','ins','-p',$folder) 3
    $null = Assert-Op @('-c','ins','-p',$dst)
    Assert-That (Test-Path -LiteralPath (Join-Path $dst 'project\nested\data.bin')) 'Directory copy failed.'
    Assert-That (Test-Path -LiteralPath (Join-Path $dst 'project\empty') -PathType Container) 'Empty directory lost.'
    Push-Location -LiteralPath $folder
    try { $null = Assert-Op @('-c','ct') } finally { Pop-Location }
    $null = Assert-Op @('-c','ins','-p',$dst2)
    Assert-That ((-not (Test-Path -LiteralPath $folder)) -and (Test-Path -LiteralPath (Join-Path $dst2 'project\nested\data.bin'))) 'Directory move failed.'

    # Mask selection and partial CUT with one collision.
    [IO.File]::WriteAllText((Join-Path $src 'pack1.bin'), '1')
    [IO.File]::WriteAllText((Join-Path $src 'pack2.bin'), '2')
    [IO.File]::WriteAllText((Join-Path $dst 'pack2.bin'), 'existing')
    $null = Assert-Op @('-c','ct','-m','%pack$[1].bin%','-a',$src)
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','skip-existing')
    $state = Assert-Op @('-c','bf')
    Assert-That (($state -match 'ITEMS: 1') -and $state.Contains('pack2.bin')) 'Partial CUT buffer invalid.'
    Assert-That ((-not (Test-Path -LiteralPath (Join-Path $src 'pack1.bin'))) -and (Test-Path -LiteralPath (Join-Path $src 'pack2.bin'))) 'Partial CUT result invalid.'
    $null = Assert-Op @('-c','bf-clear')
    $state = Assert-Op @('-c','bf')
    Assert-That ($state -match 'BUFFER: EMPTY') 'bf-clear failed.'

    # Protected root: queue/dry-run only, never copy or move the volume.
    $volume = [IO.Path]::GetPathRoot($opsRoot)
    $null = Assert-Op @('-c','cp','-p',$volume) 3
    $null = Assert-Op @('-c','cp','-p',$volume,'-f','no-preserve-root, dry-run')
    $state = Assert-Op @('-c','bf')
    Assert-That ($state -match 'BUFFER: EMPTY') 'Root dry-run changed the buffer.'
    $null = Assert-Op @('-c','ins','-p',$dst,'-f','overwrite, rename') 2

    if ($Clipboard) {
        Write-Warning 'Clipboard tests overwrite the Windows clipboard. No restoration is attempted.'
        $clipFile = Join-Path $src 'clipboard.txt'
        [IO.File]::WriteAllText($clipFile, 'clipboard')
        $null = Assert-Op @('-c','cpBF','-p',$clipFile)
        $null = Assert-Op @('-c','insBF','-p',$dst)
        Assert-That ((Test-Path -LiteralPath $clipFile) -and (Test-Path -LiteralPath (Join-Path $dst 'clipboard.txt'))) 'Clipboard COPY failed.'
        $null = Assert-Op @('-c','ctBF','-p',$clipFile)
        $null = Assert-Op @('-c','insBF','-p',$dst2)
        Assert-That ((-not (Test-Path -LiteralPath $clipFile)) -and (Test-Path -LiteralPath (Join-Path $dst2 'clipboard.txt'))) 'Clipboard CUT failed.'
    }
    Write-Host 'Buffer integration tests passed.'
} finally {
    $env:LOCALAPPDATA = $originalLocalAppData
    if (Test-Path -LiteralPath $opsRoot) { Remove-Item -LiteralPath $opsRoot -Recurse -Force }
}
