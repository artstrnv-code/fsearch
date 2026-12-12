# fsearch

**English** | [Русский](RuREADME.md)

A fast command-line file search utility for Windows, written in **APL (Absolute Programming Language)**.

`fsearch` searches for files using extended name masks, size and age filters, and multiple filesystem locations. DEV2 adds file operations through an internal buffer and the Windows clipboard. No preliminary indexing, background process, or graphical interface is required.

**Current source version:** DEV2.2 · Windows x64

[Download the published fsearch.exe](https://github.com/artstrnv-code/fsearch/raw/refs/heads/main/dist/fsearch.exe) · [Source code](fsearch.apl) · [Test report](TEST_REPORT.md)

## Quick start

Download `fsearch.exe` from the repository's `dist/` directory and run it in PowerShell:

```powershell
.\fsearch.exe -m '*.apk%'
```

By default, the search is limited to the current working directory. To search all subdirectories, use `-r 1`:

```powershell
.\fsearch.exe -m '*.apk%' -r 1
```

If the directory containing the executable is added to `PATH`, you can run `fsearch` from anywhere.

Example: search multiple drives, exclude a directory, and apply additional filters:

```powershell
fsearch -a 'D:\, C:\, !C:\Windows' -m '%APD$[1,2].apk%' -s '>10MiB' -t '>200H' -r 1
```

This command finds APK files whose names start with `APD`, contain one or two additional characters before the extension, and end exactly in `.apk`. The files must be larger than 10 MiB and last modified more than 200 hours ago. `C:\Windows` and its contents are excluded.

## Contents

- [Command-line options](#command-line-options)
- [Mask syntax](#mask-syntax)
- [Search areas](#search-areas)
- [Size and time](#size-and-time)
- [File operations and buffers](#file-operations-and-buffers-dev2)
- [Output and exit codes](#output-and-exit-codes)
- [Building from source](#building-from-source)
- [Testing](#testing)
- [Architecture](#architecture)
- [Limitations and plans](#limitations-and-plans)

## Command-line options

```text
fsearch -mask MASK -area AREA -recursive 0|1 -size CONDITION -time CONDITION
```

All search options are optional. If an area or filter is specified without a mask, `*` is used. Running without arguments displays help.

| Option | Alias | Purpose |
| --- | --- | --- |
| `-mask` | `-m` | One or more filename masks |
| `-area` | `-a` | Directories and exclusions |
| `-recursive` | `-r` | `0` — non-recursive (default), `1` — recursive |
| `-size` | `-s` | Size conditions |
| `-time` | `-t` | Age since last modification |
| `-modified` | `-mod` | Age since last modification |
| `-created` | `-cr` | Age since creation |
| `-accessed` | `-acc` | Age since last access |
| `-cmd` | `-c` | Command: `selftest`, `cp`, `ct`, `ins`, `bf`, `bf-clear`, `cpBF`, `ctBF`, `insBF` |
| `-path` | `-p` | Exact path of an object or destination directory |
| `-flags` | `-f` | Comma-separated file operation flags |
| `-help` | `-h` | Help; for example, `-h 1` |

Full option names and aliases can be mixed, but both names of the same option cannot be specified at once. Pass multiple conditions as a single argument rather than repeating the option.

> [!IMPORTANT]
> Examples use PowerShell. Use single quotes for masks containing `$` and conditions containing `>` or `<`. In interactive CMD, use double quotes; in BAT files, account for `%` expansion.

## Mask syntax

A mask applies to the filename including its extension, not the full path. Without explicit `%` anchors, matching works as a substring search.

| Operator | Meaning | Example |
| --- | --- | --- |
| `%` at the beginning | Start of the filename | `%APD` |
| `%` at the end | End of the filename | `*.apk%` |
| `*` | Zero or more arbitrary characters | `APD*` |
| `?` | Exactly one arbitrary character | `APD?` |
| `$[n]` | Exactly n arbitrary characters | `$[3]` |
| `$[n,m]` | Between n and m characters, inclusive | `$[1,2]` |
| `$[n,]` | At least n characters | `$[3,]` |
| `$[,m]` | Zero to m characters | `$[,5]` |
| `[abc]` | One character from the set | `[abc]` |
| `[a-z]` | One character from the range | `[0-9]` |
| `[!abc]` | One character outside the set | `[!0-9]` |

### Filename boundaries

| Mask | Matches |
| --- | --- |
| `APD` | APD anywhere in the filename |
| `%APD` | Names starting with APD |
| `APD%` | Names ending in APD |
| `%APD%` | Only the exact name APD |
| `*.apk%` | Only files ending in .apk |

### Bounded wildcard

```powershell
fsearch -m '%APD$[1,2].apk%'
```

| Filename | Match |
| --- | --- |
| `APD.apk` | No |
| `APD1.apk` | Yes |
| `APDxy.apk` | Yes |
| `APD123.apk` | No |
| `xAPD1.apk` | No |
| `APD1.apk.old` | No |

### Complex masks

```powershell
fsearch -m '%APD-[A-Z]$[2,5][0-9][0-9]_x??_[!0-9]$[2]-BUILD$[4]_*.apk%'
```

For example, this matches `APD-ALPHA47_x86_RUS-BUILD2026_FINAL.apk`.

### Multiple masks

Alternatives are separated by semicolons and combined using OR:

```powershell
fsearch -m '*.cpp%;*.h%;*.apl%' -r 1
```

### Unicode

```powershell
fsearch -m '%файл*.txt%'
fsearch -m '*👍*'
```

Unicode filenames are supported. Matching is case-insensitive within the implemented conversion table (ASCII and parts of the Latin, Greek, and Cyrillic alphabets); full Unicode case folding is not implemented yet.

## Search areas

The `-area` option accepts a comma-separated list of paths. `!` excludes a directory and its entire tree. Exclusions take precedence over inclusions.

```powershell
# Multiple separate directories
fsearch -a 'D:\Projects, C:\Downloads' -m '*.zip%'

# Recursive search excluding a dependency directory
fsearch -a 'D:\Projects, !D:\Projects\libs' -m '*.cpp%' -r 1

# All available local drives except the specified directory
fsearch -a 'all, !C:\Windows' -m '*.apk%' -r 1
```

`all` includes fixed, removable, optical, and RAM drives, but not network drives. Without `-area`, the current directory is used. Duplicate areas are not scanned twice; with recursion enabled, nested roots are removed as redundant. Without recursion, explicitly specified parent and child directories are scanned separately.

## Size and time

The operators `>`, `<`, `=`, `>=`, `<=`, and `!=` are supported. Multiple comma-separated conditions are combined using AND. Different filter options are also combined using AND.

### Size

| Decimal units | Binary units |
| --- | --- |
| `B` — byte | `B` — byte |
| `KB` — 1,000 B | `KiB` — 1,024 B |
| `MB` — 1,000,000 B | `MiB` — 1,048,576 B |
| `GB` — 1,000,000,000 B | `GiB` — 1,073,741,824 B |
| `TB` — 10¹² B | `TiB` — 2⁴⁰ B |

```powershell
fsearch -m '*.zip%' -s '>10MiB, <2GiB' -r 1
fsearch -s '>=1.5GiB'
```

Fractional values support up to six decimal places. Comparisons use integer arithmetic.

### Time

Age is measured relative to the start of the search. Both `-time` and `-modified` refer to the last modification time; their conditions can be combined.

| Unit | Meaning |
| --- | --- |
| `S` | Second |
| `M` | Minute |
| `H` | Hour |
| `D` | Day (24 hours) |
| `W` | Week (7 days) |

```powershell
fsearch -m '*.apl%' -t '<24H' -r 1
fsearch -m '*.zip%' -cr '>7D' -mod '<48H' -r 1
fsearch -acc '>30M'
```

Last access time depends on Windows and filesystem settings.

## File operations and buffers (DEV2)

`cp` and `ct` store only absolute paths and the type of the pending operation. Files are not modified until `ins` is called. The internal buffer persists between runs in `%LOCALAPPDATA%\fsearch\buffer.txt` and is independent of the current directory.

| Command | Purpose |
| --- | --- |
| `-c cp` | Store an object for copying |
| `-c ct` | Store an object for moving |
| `-c ins` | Paste objects from the internal buffer |
| `-c bf` | Display the internal buffer |
| `-c bf-clear` | Clear the internal buffer without modifying files |
| `-c cpBF` | Store paths in the Windows file clipboard (COPY) |
| `-c ctBF` | Store paths in the Windows file clipboard (CUT) |
| `-c insBF` | Paste files from the Windows clipboard |

Command names are case-insensitive. `-path` / `-p` accepts one exact path; without it, `cp`/`ct` select the **entire current directory**, while `ins` uses the current directory as the destination.

```powershell
# Cut a directory, switch to another directory, and paste
cd D:\Projects
fsearch -c ct
cd D:\Backup
fsearch -c ins
```

The result is `D:\Backup\Projects`. The source directory is removed only after a successful move. The destination directory must already exist.

```powershell
# Copy one file into an explicitly specified directory
fsearch -c cp -p 'D:\Projects\example.txt'
fsearch -c ins -p 'D:\Backup'

# Select multiple objects using masks, including directories
fsearch -c cp -a 'D:\Projects' -m '*.apk%;*.zip%' -r 1
fsearch -c bf
fsearch -c ins -p 'D:\Backup'
```

When selecting by mask (`-m`), `-a`, exclusions, and `-r` are supported. A mask can select files and directories. If an entire directory is selected, its nested objects are not added to the buffer separately. If the selected directory contains an explicitly excluded path, the operation is rejected to avoid copying that exclusion implicitly. `-m` and `-p` are mutually exclusive; size and time filters in DEV2 apply only to search. Zero matches do not replace the buffer. `cp`/`ct` replace the previous list rather than appending to it.

After a successful COPY, the internal buffer is retained. After CUT, successfully moved items are removed from the buffer; skipped and failed items remain. `bf-clear` writes an empty buffer state rather than deleting source objects. If the buffer cannot be updated after a move, an error is reported. The buffer is updated by replacing a temporary file under an exclusive interprocess lock.

### Operation flags

Pass flags as a single comma-separated string using `-flags` / `-f`.

| Flag | Action |
| --- | --- |
| `dry-run` | Display the operation plan without modifying selected files or buffer state |
| `overwrite` | Explicitly replace an existing regular file; directories are not merged |
| `skip-existing` | Skip conflicting objects |
| `rename` | Choose an available name, for example `file (1).txt` |
| `no-preserve-root` | Disable protection of roots and critical system paths |

Existing objects are not overwritten by default. `overwrite`, `skip-existing`, and `rename` cannot be combined with each other. When necessary, specify `no-preserve-root` both when placing items in the buffer and when pasting. It does not grant additional Windows privileges, permit placing a directory inside itself, or disable the restriction on traversing reparse points. A volume root can be selected using this flag, but Windows does not allow it to be moved like an ordinary directory. System paths are also checked using the object's normalized Win32 name.

```powershell
fsearch -c ins -p 'D:\Backup' -f 'rename, dry-run'
fsearch -c ins -p 'D:\Backup' -f 'rename'
```

Directories are copied in their entirety, without merging. Moves within a volume use `MoveFileExW`; on a cross-volume error, the utility copies the data, verifies file sizes and timestamps and source metadata, then removes the source tree from the bottom up. If copying or verification fails, source objects are not deleted. If source-tree cleanup partially fails, the copied result is retained, an error is reported, and the item remains in the CUT buffer. There is no automatic rollback. Do not modify the source or destination concurrently with the operation. Same-volume moves have been tested on Windows; cross-volume moves still require separate testing with disposable data.

### Windows clipboard

The `CF_HDROP` and `Preferred DropEffect` formats store a list of paths and the COPY/CUT mode, compatible with the standard Windows file clipboard. The internal buffer is independent of the system clipboard.

```powershell
# You can then try Ctrl+V in File Explorer
fsearch -c cpBF -p 'D:\Projects\example.txt'

# Or copy/cut an object in File Explorer and paste it using fsearch
fsearch -c insBF -p 'D:\Backup'
```

For CUT operations through `insBF`, after a successful move the clipboard is updated only if its sequence number has not changed. If another application has replaced the clipboard, its data is not overwritten. Pasting text, virtual files, and other non-CF_HDROP formats is not supported. A manual test confirmed that `cpBF` can transfer a file to an external application. The complete `ctBF`/`insBF` workflow and File Explorer compatibility still require separate verification.

## Output and exit codes

Matches are printed immediately as absolute paths. Search statistics are displayed at the end. Example output:

```text
D:\fsearch_test\games\APD01.apk
D:\fsearch_test\games\nested\APD06.apk
D:\fsearch_test\backup\APD04.apk
Matches: 3; errors: 0; elapsed: 16 ms
```

This result was obtained in a manual Windows test of DEV1.4; the equivalent query in DEV1.5 requires `-r 1`. Timing depends on hardware, filesystem structure, and OS caching.

| Code | Meaning |
| --- | --- |
| `0` | Successful execution, including zero matches |
| `1` | Built-in self-test failure |
| `2` | Invalid arguments |
| `3` | Access, read, or file operation error |

Detailed diagnostics and statistics are printed to stdout; the final failure message and argument errors are printed to stderr. A nonzero process exit code is passed through `return(ERR=...)` after resources have been cleaned up. TEST.ps1 configures UTF-8 output automatically.

## Building from source

Requires APL installed on Windows with `abs` in PATH, the `raw_memory` and `fs` libraries, and a configured Cargo/MSVC native build environment.

```powershell
git clone https://github.com/artstrnv-code/fsearch.git
cd fsearch
abs build fsearch.apl as exe
```

The resulting executable is `dist/fsearch.exe`.

```powershell
.\dist\fsearch.exe -h 1
.\dist\fsearch.exe -c selftest
```

`BUILD.ps1` provides an alternative build method using `apl`.

### Adding to PATH

From the root of the cloned repository, run:

```powershell
$dir = (Resolve-Path .\dist).Path
$path = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($path -split ';') -notcontains $dir) {
    [Environment]::SetEnvironmentVariable('Path', (($path, $dir | Where-Object { $_ }) -join ';'), 'User')
}
if (($env:Path -split ';') -notcontains $dir) {
    $env:Path += ";$dir"
}
Get-Command fsearch
```

Subsequent builds in the same directory do not require another PATH update.

## Testing

```powershell
.\dist\fsearch.exe -c selftest
powershell -ExecutionPolicy Bypass -File .\TEST.ps1 -Exe .\dist\fsearch.exe
```

DEV2 includes 42 built-in checks, retains 15 search integration scenarios, and adds file-buffer tests. The integration script uses separate temporary directories and overrides `LOCALAPPDATA` only for the duration of the tests.

To test the Windows clipboard, add `-Clipboard`:

```powershell
powershell -ExecutionPolicy Bypass -File .\TEST.ps1 -Clipboard
```

**Warning:** this mode replaces the system clipboard contents and does not restore them. By default, the system clipboard is not touched.

DEV2.2 has been successfully built and tested on Windows: 42/42 built-in tests, all search integration tests, and internal buffer tests passed. A manual `cpBF` test confirmed file transfer to an external application. The complete automated run with `-Clipboard`, reverse pasting via `insBF`, `ctBF`, and cross-volume moves have not yet been confirmed. Earlier test history is available in [TEST_REPORT.md](TEST_REPORT.md).

## Architecture

All application logic is written in APL in `fsearch.apl`. The compiler, runtime, and standard libraries are not modified.

- **CLI:** APL's built-in named argument mechanism.
- **Mask:** one-time mask compilation; fast checks for simple queries and dynamic programming for complex ones.
- **Filters:** preliminary condition parsing and integer comparisons of sizes and timestamps.
- **Paths:** absolute path normalization, exclusions, and removal of duplicate areas.
- **Search:** `FindFirstFileExW`, `FindNextFileW`, `FindClose`. The name, size, attributes, and three timestamps are obtained from a single `WIN32_FIND_DATAW` record. Results are not accumulated in a global list.
- **Buffer:** UTF-8 path serialization, atomic replacement, and exclusive file locking.
- **Clipboard:** `CF_HDROP`, `Preferred DropEffect`, `GlobalAlloc`, `DragQueryFileW`, and sequence number checks.
- **FileOps:** `CopyFileW`, `MoveFileExW`, directory traversal plan, and source/destination validation.

Traversal is single-threaded, without a database or MFT index. UTF-16 and WinAPI are used for filesystem access.

### Repository structure

```text
fsearch/
├── fsearch.apl       # Source code
├── BUILD.ps1         # Alternative build script
├── TEST.ps1          # Integration tests
├── TEST_REPORT.md    # Test report
├── README.md         # English documentation
├── RuREADME.md       # Russian documentation
└── dist/
    └── fsearch.exe   # Executable
```

## Limitations and plans

Searching file contents and a dedicated directory search mode are not implemented yet. Search traversal skips junctions and symbolic-link directories; search-area deduplication is lexical. Escaping literal metacharacters and the `;` separator is not implemented yet.

DEV2 file operation limitations:

- Directory-tree copying does not preserve directory ACLs or timestamps, or hard-link relationships. File metadata depends on `CopyFileW` and the filesystem. Differences in timestamp precision between volumes may cause verification to prevent source deletion.
- Cross-volume moves are not atomic and have no transactional rollback. Metadata checks do not replace locking the entire tree or protect against all concurrent modifications.
- File operations do not accept reparse points in paths and do not traverse them when copying a tree. Long paths, UNC paths, network volumes, SUBST drives, and nonstandard filesystems require separate testing. `GetTempFileNameW` is subject to the MAX_PATH limit.
- System path protection is an additional check, not a Windows security boundary. User ACLs, UAC, and other OS mechanisms remain in effect.
- Another application may hold the system clipboard open; in that case, the command reports an error.
- Untested scenarios (particularly cross-volume moves and the complete system clipboard workflow) should first be tested with disposable data. Run `selftest`, then `TEST.ps1`, then optionally verify BF in File Explorer.
