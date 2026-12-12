# fsearch DEV2.1 -- Windows x64, AbSpL. No language/runtime modifications.
# Modules: CLI, mask compiler, filters, Win32 paths, search, buffers, file operations.
# Function locals are VTime: AV declarations share the absolute runtime store.
# Typed parameter and return contracts are kept at function boundaries.
include >> raw_memory
include >> "kernel32.dll"
include >> "user32.dll"
include >> "shell32.dll"
include >> fs

DLLfunc U32 kernel32::GetLastError()
DLLfunc U64 kernel32::GetTickCount64()
DLLfunc U32 kernel32::GetFullPathNameW(Ptr path, U32 capacity, Ptr buffer, Ptr part)
DLLfunc U32 kernel32::GetFileAttributesW(Ptr path)
DLLfunc U32 kernel32::GetLogicalDrives()
DLLfunc U32 kernel32::GetDriveTypeW(Ptr root)
DLLfunc Ptr kernel32::FindFirstFileExW(Ptr path, I32 info_level, Ptr data, I32 search, Ptr filter, U32 flags)
DLLfunc I32 kernel32::FindNextFileW(Ptr handle, Ptr data)
DLLfunc I32 kernel32::FindClose(Ptr handle)
DLLfunc Void kernel32::GetSystemTimeAsFileTime(Ptr data)
DLLfunc U32 kernel32::GetEnvironmentVariableW(Ptr key, Ptr dest, U32 capacity)
DLLfunc U32 kernel32::GetLongPathNameW(Ptr source, Ptr dest, U32 capacity)
DLLfunc U32 kernel32::GetWindowsDirectoryW(Ptr dest, U32 capacity)
DLLfunc I32 kernel32::GetFileAttributesExW(Ptr path, I32 level, Ptr dest)
DLLfunc I32 kernel32::CreateDirectoryW(Ptr path, Ptr security)
DLLfunc I32 kernel32::RemoveDirectoryW(Ptr path)
DLLfunc I32 kernel32::DeleteFileW(Ptr path)
DLLfunc I32 kernel32::CopyFileW(Ptr source, Ptr dest, I32 fail_exists)
DLLfunc I32 kernel32::MoveFileExW(Ptr source, Ptr dest, U32 options)
DLLfunc U32 kernel32::GetTempFileNameW(Ptr folder, Ptr prefix, U32 unique, Ptr dest)
DLLfunc Ptr kernel32::CreateFileW(Ptr path, U32 access, U32 share, Ptr security, U32 disposition, U32 attrs, Ptr template_file)
DLLfunc I32 kernel32::CloseHandle(Ptr handle)
DLLfunc U32 kernel32::GetFinalPathNameByHandleW(Ptr handle, Ptr dest, U32 capacity, U32 options)
DLLfunc I32 kernel32::CompareStringOrdinal(Ptr left_text, I32 left_count, Ptr right_text, I32 right_count, I32 ignore_case)
DLLfunc Ptr kernel32::GlobalAlloc(U32 options, Size amount)
DLLfunc Ptr kernel32::GlobalLock(Ptr handle)
DLLfunc I32 kernel32::GlobalUnlock(Ptr handle)
DLLfunc Ptr kernel32::GlobalFree(Ptr handle)
DLLfunc Size kernel32::GlobalSize(Ptr handle)
DLLfunc Ptr user32::CreateWindowExW(U32 extended_style, Ptr class_name, Ptr window_name, U32 style, I32 x, I32 y, I32 width, I32 height, Ptr parent, Ptr menu, Ptr instance, Ptr parameter)
DLLfunc I32 user32::DestroyWindow(Ptr handle)
DLLfunc I32 user32::OpenClipboard(Ptr owner)
DLLfunc I32 user32::CloseClipboard()
DLLfunc I32 user32::EmptyClipboard()
DLLfunc Ptr user32::GetClipboardData(U32 format_id)
DLLfunc Ptr user32::SetClipboardData(U32 format_id, Ptr handle)
DLLfunc U32 user32::RegisterClipboardFormatW(Ptr name)
DLLfunc U32 user32::GetClipboardSequenceNumber()
DLLfunc U32 shell32::DragQueryFileW(Ptr handle, U32 index, Ptr dest, U32 capacity)

# ---------- CLI and shared parsing ----------
func anys VTime arg(anys VTime full, anys VTime short, AVStr name) {
  if (full != NONE) and (short != NONE) {
    return(ERR=[std::join(["Duplicate option: ", name], "")][2])
  }
  if full != NONE {
    return full
  }
  return short
}

func AVStr trim(AVStr s) {
  VTime a = 0
  VTime b = std::len(s)
  while (a < b) (-1) {
    if (s[a] != " ") and (s[a] != "\t") {
      break
    }
    a += 1
  }
  while (b > a) (-1) {
    if (s[b - 1] != " ") and (s[b - 1] != "\t") {
      break
    }
    b -= 1
  }
  return s[a:b]
}

# Parse unsigned decimal without overflow or implicit conversion of bad text.
func anys VTime uint(AVStr s) {
  if std::len(s) == 0 {
    return NONE
  }
  VTime n = 0
  pick (s): c {
    VTime d = std::ord(c) - 48
    if (d < 0) or (d > 9) {
      return NONE
    }
    if n > (9223372036854775807 - d) / 10 {
      return NONE
    }
    n = n * 10 + d
  }
  return n
}

# ---------- Local string helpers ----------
# Same case mapping as console.apl, without its string += operations.
func anys VTime lower_char(anys VTime value) {
  VTime code = std::ord(value)

  if (code >= 65) and (code <= 90) {
    return std::char(code + 32)
  }

  if ((code >= 192) and (code <= 214)) or ((code >= 216) and (code <= 222)) {
    return std::char(code + 32)
  }

  if ((code >= 913) and (code <= 929)) or ((code >= 931) and (code <= 939)) {
    return std::char(code + 32)
  }

  if (code >= 1040) and (code <= 1071) {
    return std::char(code + 32)
  }

  if code == 1025 {
    return std::char(1105)
  }

  return value
}

func anys VTime upper_char(anys VTime value) {
  VTime code = std::ord(value)

  if (code >= 97) and (code <= 122) {
    return std::char(code - 32)
  }

  if ((code >= 224) and (code <= 246)) or ((code >= 248) and (code <= 254)) {
    return std::char(code - 32)
  }

  if ((code >= 945) and (code <= 961)) or ((code >= 963) and (code <= 971)) {
    return std::char(code - 32)
  }

  if (code >= 1072) and (code <= 1103) {
    return std::char(code - 32)
  }

  if code == 1105 {
    return std::char(1025)
  }

  return value
}

func anys VTime lower(anys VTime value) {
  VTime result = []
  VTime index = 0

  while (index < std::len(value)) (-1) {
    std::add(result, lower_char(value[index]))
    index += 1
  }

  return std::join(result, "")
}

func anys VTime upper(anys VTime value) {
  VTime result = []
  VTime index = 0

  while (index < std::len(value)) (-1) {
    std::add(result, upper_char(value[index]))
    index += 1
  }

  return std::join(result, "")
}

# Windows accepts forward slashes in ordinary paths. Normalize before WinAPI.
func AVStr normalize_slashes(AVStr value) {
  VTime chars = []
  pick (value): ch {
    if ch == "/" {
      std::add(chars, "\\")
    } else {
      std::add(chars, ch)
    }
  }
  return std::join(chars, "")
}

# ---------- Mask compiler ----------
# Token kinds: 0 literal; 1 arbitrary run (min,max; -1 = unbounded);
# 2 character class (negated, list of inclusive codepoint ranges).
# Implicit arbitrary runs on unanchored sides implement substring semantics.
func anys VTime compile_mask(AVStr text) {
  if std::len(text) == 0 {
    return(ERR=["Empty mask"][2])
  }
  VTime tokens = []
  VTime i = 0
  VTime end = std::len(text)
  if text[0] == "%" {
    i = 1
  } else {
    std::add(tokens, [1, 0, -1])
  }
  VTime anchored = false
  if (end > i) and (text[end - 1] == "%") {
    end -= 1
    anchored = true
  }
  while (i < end) (-1) {
    VTime c = text[i]
    if c == "%" {
      return(ERR=["% is allowed only at mask boundaries"][2])
    } else if c == "*" {
      std::add(tokens, [1, 0, -1])
      i += 1
    } else if c == "?" {
      std::add(tokens, [1, 1, 1])
      i += 1
    } else if c == "$" {
      if text[i + 1] != "[" {
        return(ERR=["Expected $[n,m]"][2])
      }
      VTime j = i + 2
      while (j < end) (-1) {
        if text[j] == "]" {
          break
        }
        j += 1
      }
      if j == end {
        return(ERR=["Unclosed $ range"][2])
      }
      VTime parts = std::split(text[i + 2:j], ",")
      VTime lo = 0
      VTime hi = -1
      if std::len(parts) == 1 {
        lo = uint(trim(parts[0]))
        hi = lo
      } else if std::len(parts) == 2 {
        if trim(parts[0]) != "" {
          lo = uint(trim(parts[0]))
        }
        if trim(parts[1]) != "" {
          hi = uint(trim(parts[1]))
        }
        if (trim(parts[0]) == "") and (trim(parts[1]) == "") {
          return(ERR=["Empty $ range"][2])
        }
      } else {
        return(ERR=["Invalid $ range"][2])
      }
      if (lo == NONE) or (hi == NONE) {
        return(ERR=["Invalid $ bound"][2])
      }
      if (hi != -1) and (hi < lo) {
        return(ERR=["Reversed $ range"][2])
      }
      std::add(tokens, [1, lo, hi])
      i = j + 1
    } else if c == "[" {
      i += 1
      VTime negated = false
      if text[i] == "!" {
        negated = true
        i += 1
      }
      VTime ranges = []
      while (i < end) (-1) {
        if text[i] == "]" {
          break
        }
        VTime lo = std::ord(lower_char(text[i]))
        VTime hi = lo
        if (i + 2 < end) and (text[i + 1] == "-") {
          if text[i + 2] != "]" {
            hi = std::ord(lower_char(text[i + 2]))
            i += 2
          }
        }
        if hi < lo {
          return(ERR=["Reversed character range"][2])
        }
        std::add(ranges, [lo, hi])
        i += 1
      }
      if (i == end) or (std::len(ranges) == 0) {
        return(ERR=["Invalid character class"][2])
      }
      std::add(tokens, [2, negated, ranges])
      i += 1
    } else {
      std::add(tokens, [0, lower_char(c)])
      i += 1
    }
  }
  if not anchored {
    std::add(tokens, [1, 0, -1])
  }
  # Recognize ordinary literal, prefix, suffix and contains queries. This
  # avoids allocating the DP rows for common masks like *.apk%.
  VTime compact = []
  pick (tokens): t {
    VTime repeated = false
    if (t[0] == 1) and ((t[1] == 0) and (t[2] == -1)) {
      if std::len(compact) > 0 {
        VTime last = compact[^1]
        if (last[0] == 1) and ((last[1] == 0) and (last[2] == -1)) {
          repeated = true
        }
      }
    }
    if not repeated {
      std::add(compact, t)
    }
  }
  VTime leading = false
  VTime trailing = false
  VTime a = 0
  VTime b = std::len(compact)
  if b > 0 {
    VTime first = compact[0]
    if (first[0] == 1) and ((first[1] == 0) and (first[2] == -1)) {
      leading = true
      a += 1
    }
  }
  if b > a {
    VTime last = compact[b - 1]
    if (last[0] == 1) and ((last[1] == 0) and (last[2] == -1)) {
      trailing = true
      b -= 1
    }
  }
  VTime literal_chars = []
  VTime k = a
  while (k < b) (-1) {
    if compact[k][0] != 0 {
      return [0, compact, ""]
    }
    std::add(literal_chars, compact[k][1])
    k += 1
  }
  VTime literal = std::join(literal_chars, "")
  if (literal == "") and (leading or trailing) {
    return [5, compact, literal]
  }
  if leading and trailing {
    return [4, compact, literal]
  }
  if leading {
    return [3, compact, literal]
  }
  if trailing {
    return [2, compact, literal]
  }
  return [1, compact, literal]
}

func AVBool class_match(anys VTime token, AVStr c) {
  VTime code = std::ord(c)
  VTime found = false
  pick (token[2]): r {
    if (code >= r[0]) and (code <= r[1]) {
      found = true
      break
    }
  }
  return found != token[1]
}

# DP over positions: O(tokens * name length) for arbitrary runs, no recursive
# backtracking and no dependence on the magnitude of $ bounds.
func AVBool mask_match(anys VTime compiled, AVStr name) {
  if compiled[0] == 5 {
    return true
  }
  VTime s = lower(name)
  VTime n = std::len(s)
  VTime tokens = compiled[1]
  VTime literal = compiled[2]
  if compiled[0] == 1 {
    return s == literal
  } else if compiled[0] == 2 {
    return s[:std::len(literal)] == literal
  } else if compiled[0] == 3 {
    if n < std::len(literal) {
      return false
    }
    return s[n - std::len(literal):] == literal
  } else if compiled[0] == 4 {
    return std::contains(s, literal)
  }
  VTime prev = [1]
  VTime j = 0
  while (j < n) (-1) {
    std::add(prev, 0)
    j += 1
  }
  pick (tokens): token {
    VTime next = []
    if token[0] == 1 {
      VTime lo = token[1]
      VTime hi = token[2]
      VTime active = 0
      j = 0
      while (j <= n) (-1) {
        if j >= lo {
          active += prev[j - lo]
        }
        if hi != -1 {
          if j > hi {
            active -= prev[j - hi - 1]
          }
        }
        VTime bit = 0
        if active > 0 {
          bit = 1
        }
        std::add(next, bit)
        j += 1
      }
    } else {
      std::add(next, 0)
      j = 0
      while (j < n) (-1) {
        VTime bit = 0
        if prev[j] == 1 {
          if token[0] == 0 {
            if s[j] == token[1] {
              bit = 1
            }
          } else if class_match(token, s[j]) {
            bit = 1
          }
        }
        std::add(next, bit)
        j += 1
      }
    }
    prev = next
  }
  return prev[n] == 1
}

func anys VTime compile_masks(AVStr text) {
  VTime result = []
  # Semicolon separates alternative masks, not the comma in $[n,m].
  pick (std::split(text, ";")): part {
    std::add(result, compile_mask(part))
  }
  return result
}

func AVBool any_mask(anys VTime masks, AVStr name) {
  pick (masks): tokens {
    if mask_match(tokens, name) {
      return true
    }
  }
  return false
}

# ---------- Size and time filters ----------
# Time units are converted to FILETIME ticks (100 ns). Size is in bytes.
func AVInt multiplier(AVStr unit, AVBool is_time) {
  VTime u = upper(unit)
  if is_time {
    match u {
      case "S" {
        return 10000000
      }
      case "M" {
        return 600000000
      }
      case "H" {
        return 36000000000
      }
      case "D" {
        return 864000000000
      }
      case "W" {
        return 6048000000000
      }
    }
  } else {
    match u {
      case "B" {
        return 1
      }
      case "KB" {
        return 1000
      }
      case "KIB" {
        return 1024
      }
      case "MB" {
        return 1000000
      }
      case "MIB" {
        return 1048576
      }
      case "GB" {
        return 1000000000
      }
      case "GIB" {
        return 1073741824
      }
      case "TB" {
        return 1000000000000
      }
      case "TIB" {
        return 1099511627776
      }
    }
  }
  return 0
}

# Exact decimal thresholds (up to six fractional places), represented as
# integer floor plus a flag for a nonzero fractional remainder.
func anys VTime condition(AVStr raw, AVBool is_time) {
  VTime s = trim(raw)
  VTime op = s[:1]
  VTime i = 1
  if (s[:2] == ">=") or ((s[:2] == "<=") or (s[:2] == "!=")) {
    op = s[:2]
    i = 2
  }
  if (op != ">") and ((op != "<") and ((op != "=") and ((op != ">=") and ((op != "<=") and (op != "!="))))) {
    return(ERR=[std::join(["Invalid comparison: ", raw], "")][2])
  }
  VTime value = trim(s[i:])
  i = 0
  while (i < std::len(value)) (-1) {
    VTime c = value[i]
    VTime d = std::ord(c)
    if (c != ".") and ((d < 48) or (d > 57)) {
      break
    }
    i += 1
  }
  VTime parts = std::split(value[:i], ".")
  VTime whole = uint(parts[0])
  VTime scale = 1
  VTime fraction = 0
  if (whole == NONE) or (std::len(parts) > 2) {
    return(ERR=[std::join(["Invalid number: ", raw], "")][2])
  }
  if std::len(parts) == 2 {
    VTime f = uint(parts[1])
    if (f == NONE) or (std::len(parts[1]) > 6) {
      return(ERR=[std::join(["Invalid fractional value: ", raw], "")][2])
    }
    fraction = f
    scale = 10 ** std::len(parts[1])
  }
  VTime m = multiplier(trim(value[i:]), is_time)
  if m == 0 {
    return(ERR=[std::join(["Invalid unit: ", raw], "")][2])
  }
  VTime extra = (fraction * m) / scale
  if whole > (9223372036854775807 - extra) / m {
    return(ERR=[std::join(["Threshold overflow: ", raw], "")][2])
  }
  return [op, whole * m + extra, (fraction * m) % scale != 0]
}

func anys VTime conditions(anys VTime raw, AVBool is_time) {
  VTime result = []
  if raw != NONE {
    pick (std::split(raw, ",")): part {
      std::add(result, condition(part, is_time))
    }
  }
  return result
}

func AVBool satisfies(anys VTime rules, AVInt value) {
  pick (rules): rule {
    VTime op = rule[0]
    VTime cmp = 0
    if (value < rule[1]) or ((value == rule[1]) and (rule[2] == true)) {
      cmp = -1
    } else if value > rule[1] {
      cmp = 1
    }
    VTime ok = false
    match op {
      case ">" {
        ok = cmp > 0
      }
      case "<" {
        ok = cmp < 0
      }
      case ">=" {
        ok = cmp >= 0
      }
      case "<=" {
        ok = cmp <= 0
      }
      case "=" {
        ok = cmp == 0
      }
      case "!=" {
        ok = cmp != 0
      }
    }
    if not ok {
      return false
    }
  }
  return true
}

# ---------- Win32 helpers ----------
func anys VTime wide(AVStr text) {
  VTime data = std::windows_utf16(text)
  VTime p = memory::malloc(std::len(data))
  if p == NONE {
    return(ERR=["Allocation failed"][3])
  }
  if memory::write(p, 0, data) != true {
    return(ERR=["Memory write failed"][3])
  }
  return p
}

func AVInt le(anys VTime data, AVInt off, AVInt width) {
  VTime value = 0
  VTime factor = 1
  VTime i = 0
  while (i < width) (8) {
    value += std::int(data[off + i]) * factor
    i += 1
    if i < width {
      factor *= 256
    }
  }
  return value
}

func AVStr decode_wide(anys VTime data, AVInt start, AVInt units) {
  VTime chars = []
  VTime i = 0
  while (i < units) (-1) {
    VTime c = le(data, start + i * 2, 2)
    if c == 0 {
      break
    }
    if (c >= 55296) and (c <= 56319) {
      if i + 1 < units {
        VTime next = le(data, start + (i + 1) * 2, 2)
        if (next >= 56320) and (next <= 57343) {
          c = 65536 + (c - 55296) * 1024 + next - 56320
          i += 1
        } else {
          c = 65533
        }
      } else {
        c = 65533
      }
    } else if (c >= 56320) and (c <= 57343) {
      c = 65533
    }
    std::add(chars, std::char(c))
    i += 1
  }
  return std::join(chars, "")
}

func AVStr join_path(AVStr parent, AVStr child) {
  if parent[^1] == "\\" {
    return std::join([parent, child], "")
  }
  return std::join([parent, "\\", child], "")
}

func AVStr native_path(AVStr path) {
  if path[:4] == "\\\\?\\" {
    return path
  }
  if path[:2] == "\\\\" {
    return std::join(["\\\\?\\UNC\\", path[2:]], "")
  }
  return std::join(["\\\\?\\", path], "")
}

@marked
@flee
func AVStr absolute(AVStr path) {
  # Reject device namespaces. Only ordinary file-system paths are accepted.
  VTime normal = normalize_slashes(path)
  if (normal[:4] == "\\\\?\\") or (normal[:4] == "\\\\.\\") {
    return(ERR=[std::join(["Use an ordinary Windows path: ", path], "")][2])
  }
  VTime source = wide(normal)
  VTime dest = memory::malloc(65536)
  VTime n = kernel32::GetFullPathNameW(source, 32768, dest, 0)
  if (n == 0) or (n >= 32768) {
    return(ERR=[std::join(["Cannot resolve path: ", path], "")][2])
  }
  VTime result = decode_wide(memory::read(dest, 0, n * 2), 0, n)
  while (std::len(result) > 3) (-1) {
    if result[^1] != "\\" {
      break
    }
    result = result[:std::len(result) - 1]
  }
  return result
}

func AVBool inside(AVStr candidate, AVStr root) {
  VTime c = lower(candidate)
  VTime r = lower(root)
  if c == r {
    return true
  }
  if r[^1] != "\\" {
    r = std::join([r, "\\"], "")
  }
  return c[:std::len(r)] == r
}

func AVBool excluded(AVStr path, anys VTime roots) {
  pick (roots): root {
    if inside(path, root) {
      return true
    }
  }
  return false
}

@marked
@flee
func AVInt attributes(AVStr path) {
  return kernel32::GetFileAttributesW(wide(native_path(path)))
}

func AVBool has_bit(AVInt value, AVInt flag) {
  return (value / flag) % 2 == 1
}

@marked
@flee
func anys VTime local_drives() {
  VTime result = []
  VTime bits = kernel32::GetLogicalDrives()
  VTime i = 0
  VTime bit = 1
  while (i < 26) (26) {
    if has_bit(bits, bit) {
      VTime root = std::join([std::char(65 + i), ":\\"], "")
      VTime kind = kernel32::GetDriveTypeW(wide(root))
      if (kind == 2) or ((kind == 3) or ((kind == 5) or (kind == 6))) {
        std::add(result, root)
      }
    }
    i += 1
    bit *= 2
  }
  return result
}

func anys VTime areas(anys VTime raw, AVBool recurse) {
  if raw == NONE {
    raw = "."
  }
  VTime roots = []
  VTime skips = []
  pick (std::split(raw, ",")): item {
    VTime p = trim(item)
    if p == "" {
      return(ERR=["Empty area element"][2])
    }
    if p[0] == "!" {
      p = trim(p[1:])
      if p == "" {
        return(ERR=["Empty exclusion"][2])
      }
      std::add(skips, absolute(p))
    } else if lower(p) == "all" {
      pick (local_drives()): disk {
        std::add(roots, disk)
      }
    } else {
      std::add(roots, absolute(p))
    }
  }
  if std::len(roots) == 0 {
    return(ERR=["No included search area"][2])
  }
  # Always remove duplicate roots. A nested root is redundant only in recursive mode.
  VTime unique = []
  VTime i = 0
  while (i < std::len(roots)) (-1) {
    VTime root = roots[i]
    VTime covered = excluded(root, skips)
    VTime j = 0
    while (j < std::len(roots)) (-1) {
      if i != j {
        if inside(root, roots[j]) {
          if lower(root) == lower(roots[j]) {
            if j < i {
              covered = true
            }
          } else if recurse {
            covered = true
          }
        }
      }
      j += 1
    }
    if not covered {
      std::add(unique, root)
    }
    i += 1
  }
  return [unique, skips]
}

@marked
@flee
func AVInt now_ticks() {
  VTime p = memory::malloc(8)
  kernel32::GetSystemTimeAsFileTime(p)
  return le(memory::read(p, 0, 8), 0, 8)
}

# ---------- Search ----------
# WIN32_FIND_DATAW: 592 bytes on Windows; attributes at 0, FILETIMEs at
# 4/12/20, size high/low at 28/32, cFileName at 44 (260 UTF-16 units).
# A single enumeration record provides every filter field; no per-file stat.
func AVBool file_matches(anys VTime record, AVStr name, anys VTime options, AVInt now) {
  if not any_mask(options[0], name) {
    return false
  }
  if std::len(options[1]) > 0 {
    VTime high = le(record, 28, 4)
    if high > 2147483647 {
      return false
    }
    VTime size = high * 4294967296 + le(record, 32, 4)
    if not satisfies(options[1], size) {
      return false
    }
  }
  if std::len(options[2]) > 0 {
    if not satisfies(options[2], now - le(record, 20, 8)) {
      return false
    }
  }
  if std::len(options[3]) > 0 {
    if not satisfies(options[3], now - le(record, 4, 8)) {
      return false
    }
  }
  if std::len(options[4]) > 0 {
    if not satisfies(options[4], now - le(record, 12, 8)) {
      return false
    }
  }
  return true
}

@marked
@flee
func anys VTime scan_dir(AVStr folder, anys VTime skips, anys VTime options, AVInt now, AVBool recurse) {
  VTime children = []
  VTime matches = 0
  VTime errors = 0
  VTime pattern = wide(native_path(join_path(folder, "*")))
  VTime buffer = memory::malloc(592)
  VTime h = kernel32::FindFirstFileExW(pattern, 1, buffer, 0, 0, 2)
  if h == 0 {
    out "ERROR: null search handle\n"
    return [children, matches, 1]
  }
  if h[2] == -1 {
    VTime e = kernel32::GetLastError()
    std::windows_retire_handle(h)
    # Retry without LARGE_FETCH on filesystems that do not support it.
    if (e == 87) or ((e == 50) or (e == 0)) {
      h = kernel32::FindFirstFileExW(pattern, 1, buffer, 0, 0, 0)
      if h == 0 {
        out "ERROR: null search handle\n"
        return [children, matches, 1]
      }
      if h[2] == -1 {
        e = kernel32::GetLastError()
        std::windows_retire_handle(h)
        if e != 2 {
          out std::join(["ERROR: cannot enumerate ", folder, " (", std::str(e), ")\n"], "")
          errors += 1
        }
        return [children, matches, errors]
      }
    } else {
      if e != 2 {
        out std::join(["ERROR: cannot enumerate ", folder, " (", std::str(e), ")\n"], "")
        errors += 1
      }
      return [children, matches, errors]
    }
  }
  # Never descend into junctions or directory symlinks; prevents cycles.
  while (true) (-1) {
    VTime record = memory::read(buffer, 0, 592)
    VTime name = decode_wide(record, 44, 260)
    if (name != ".") and (name != "..") {
      VTime attr = le(record, 0, 4)
      VTime path = join_path(folder, name)
      if has_bit(attr, 16) {
        # Non-recursive search never queues child directories.
        if recurse {
          if (not has_bit(attr, 1024)) and (not excluded(path, skips)) {
            std::add(children, path)
          }
        }
      } else if not excluded(path, skips) {
        if file_matches(record, name, options, now) {
          out std::join([path, "\n"], "")
          matches += 1
        }
      }
    }
    if kernel32::FindNextFileW(h, buffer) == 0 {
      VTime e = kernel32::GetLastError()
      if e != 18 {
        out std::join(["ERROR: incomplete enumeration ", folder, " (", std::str(e), ")\n"], "")
        errors += 1
      }
      break
    }
  }
  kernel32::FindClose(h)
  std::windows_retire_handle(h)
  return [children, matches, errors]
}

func AVInt search(anys VTime roots, anys VTime options, AVBool recurse) {
  VTime started = kernel32::GetTickCount64()
  VTime now = now_ticks()
  VTime stack = []
  VTime errors = 0
  VTime matches = 0
  pick (roots[0]): root {
    VTime attr = attributes(root)
    if (attr == 4294967295) or (not has_bit(attr, 16)) {
      out std::join(["ERROR: not an accessible directory: ", root, "\n"], "")
      errors += 1
    } else if has_bit(attr, 1024) {
      out std::join(["ERROR: reparse-point root is not scanned: ", root, "\n"], "")
      errors += 1
    } else {
      std::add(stack, root)
    }
  }
  while (std::len(stack) > 0) (-1) {
    VTime folder = std::pop(stack)
    VTime result = scan_dir(folder, roots[1], options, now, recurse)
    matches += result[1]
    errors += result[2]
    pick (result[0]): child {
      std::add(stack, child)
    }
  }
  out std::join(["Matches: ", std::str(matches), "; errors: ", std::str(errors), "; elapsed: ", std::str(kernel32::GetTickCount64() - started), " ms\n"], "")
  if errors > 0 {
    return 3
  }
  return 0
}

# ---------- File commands: path and safety helpers ----------
func AVInt op_error(AVStr message) {
  out std::join(["ERROR: ", message, "\n"], "")
  return 3
}

func AVStr parent_path(AVStr path) {
  VTime i = std::len(path) - 1
  while (i >= 0) (-1) {
    if path[i] == "\\" {
      if i == 2 {
        return path[:3]
      }
      return path[:i]
    }
    i -= 1
  }
  return ""
}

func AVStr root_path(AVStr path) {
  if path[:2] == "\\\\" {
    VTime p = std::split(path[2:], "\\")
    if std::len(p) < 2 {
      return ""
    }
    return std::join(["\\\\", p[0], "\\", p[1]], "")
  }
  return path[:3]
}

func AVStr leaf_name(AVStr path) {
  if path == root_path(path) {
    if path[1:2] == ":" {
      return path[:1]
    }
  }
  VTime parts = std::split(path, "\\")
  return parts[^1]
}

# Refuse ambiguous Win32 spellings and streams; normalize 8.3 names on existing paths.
# Reparse points in any path component are excluded from file operations.
@marked
@flee
func anys VTime safe_existing(AVStr raw) {
  VTime path = absolute(raw)
  VTime root = root_path(path)
  if root == "" {
    return NONE
  }
  VTime suffix = path[std::len(root):]
  pick (std::split(suffix, "\\")): component {
    if component != "" {
      if (component[^1] == ".") or (component[^1] == " ") {
        return NONE
      }
      pick (component): ch {
        if (ch == ":") or ((ch == "*") or (ch == "?")) {
          return NONE
        }
      }
    }
  }
  VTime buf = memory::malloc(65536)
  VTime n = kernel32::GetLongPathNameW(wide(path), buf, 32768)
  if (n == 0) or (n >= 32768) {
    return NONE
  }
  path = absolute(decode_wide(memory::read(buf, 0, n * 2), 0, n))
  root = root_path(path)
  VTime probe = path
  while (true) (-1) {
    VTime attr = attributes(probe)
    if (attr == 4294967295) or (has_bit(attr, 1024)) {
      return NONE
    }
    if lower(probe) == lower(root) {
      break
    }
    probe = parent_path(probe)
    if probe == "" {
      return NONE
    }
  }
  return path
}

@marked
@flee
func anys VTime final_identity(AVStr path) {
  VTime h = kernel32::CreateFileW(wide(native_path(path)), 128, 7, 0, 3, 33554432, 0)
  if h == 0 {
    return NONE
  }
  if h[2] == -1 {
    std::windows_retire_handle(h)
    return NONE
  }
  VTime buf = memory::malloc(65536)
  VTime n = kernel32::GetFinalPathNameByHandleW(h, buf, 32768, 0)
  kernel32::CloseHandle(h)
  std::windows_retire_handle(h)
  if (n == 0) or (n >= 32768) {
    return NONE
  }
  VTime result = decode_wide(memory::read(buf, 0, n * 2), 0, n)
  if result[:8] == "\\\\?\\UNC\\" {
    result = std::join(["\\\\", result[8:]], "")
  } else if result[:4] == "\\\\?\\" {
    result = result[4:]
  }
  if (result[1:3] != ":\\") and (result[:2] != "\\\\") {
    return NONE
  }
  return absolute(result)
}

@marked
@flee
func AVBool same_win_path(AVStr left_text, AVStr right_text) {
  return kernel32::CompareStringOrdinal(wide(left_text), -1, wide(right_text), -1, 1) == 2
}

func AVBool inside_win(AVStr candidate, AVStr root) {
  if same_win_path(candidate, root) {
    return true
  }
  VTime prefix = root
  if prefix[^1] != "\\" {
    prefix = std::join([prefix, "\\"], "")
  }
  return same_win_path(candidate[:std::len(prefix)], prefix)
}

@marked
@flee
func anys VTime env_value(AVStr key) {
  VTime buf = memory::malloc(65536)
  VTime n = kernel32::GetEnvironmentVariableW(wide(key), buf, 32768)
  if (n == 0) or (n >= 32768) {
    return NONE
  }
  return decode_wide(memory::read(buf, 0, n * 2), 0, n)
}

@marked
@flee
func AVBool protected_path(AVStr path) {
  VTime root = root_path(path)
  if lower(path) == lower(root) {
    return true
  }
  VTime buf = memory::malloc(65536)
  VTime n = kernel32::GetWindowsDirectoryW(buf, 32768)
  if (n > 0) and (n < 32768) {
    VTime win = decode_wide(memory::read(buf, 0, n * 2), 0, n)
    if inside(path, win) {
      return true
    }
  }
  pick (["ProgramFiles", "ProgramFiles(x86)", "ProgramW6432", "ProgramData"]): key {
    VTime value = env_value(key)
    if value != NONE {
      if inside(path, absolute(value)) {
        return true
      }
    }
  }
  pick (["Windows", "Program Files", "Program Files (x86)", "ProgramData", "System Volume Information", "$Recycle.Bin", "Recovery"]): name {
    if inside(path, join_path(root, name)) {
      return true
    }
  }
  return false
}

# [no-preserve-root, overwrite, skip-existing, rename, dry-run]
func anys VTime op_flags(anys VTime raw) {
  VTime result = [false, false, false, false, false]
  if raw != NONE {
    pick (std::split(raw, ",")): item {
      VTime flag = lower(trim(item))
      match flag {
        case "no-preserve-root" {
          std::set(result, 0, true)
        }
        case "overwrite" {
          std::set(result, 1, true)
        }
        case "skip-existing" {
          std::set(result, 2, true)
        }
        case "rename" {
          std::set(result, 3, true)
        }
        case "dry-run" {
          std::set(result, 4, true)
        }
        case default {
          return(ERR=[std::join(["Unknown file flag: ", flag], "")][2])
        }
      }
    }
  }
  VTime count = 0
  VTime i = 1
  while (i < 4) (3) {
    if result[i] {
      count += 1
    }
    i += 1
  }
  if count > 1 {
    return(ERR=["Choose only one conflict policy"][2])
  }
  return result
}

# Return a list of [path, attributes]. NONE means enumeration failed.
@marked
@flee
func anys VTime list_children(AVStr folder) {
  VTime result = []
  VTime buf = memory::malloc(592)
  VTime h = kernel32::FindFirstFileExW(wide(native_path(join_path(folder, "*"))), 1, buf, 0, 0, 0)
  if h == 0 {
    return NONE
  }
  if h[2] == -1 {
    VTime e = kernel32::GetLastError()
    std::windows_retire_handle(h)
    if e == 2 {
      return result
    }
    return NONE
  }
  VTime ok = true
  while (true) (-1) {
    VTime record = memory::read(buf, 0, 592)
    VTime name = decode_wide(record, 44, 260)
    if (name != ".") and (name != "..") {
      std::add(result, [join_path(folder, name), le(record, 0, 4)])
    }
    if kernel32::FindNextFileW(h, buf) == 0 {
      if kernel32::GetLastError() != 18 {
        ok = false
      }
      break
    }
  }
  kernel32::FindClose(h)
  std::windows_retire_handle(h)
  if not ok {
    return NONE
  }
  return result
}

# Normalize selection, dropping duplicate and nested items (a folder includes its children).
func anys VTime compact_selection(anys VTime items) {
  VTime result = []
  VTime i = 0
  while (i < std::len(items)) (-1) {
    VTime covered = false
    VTime j = 0
    while (j < std::len(items)) (-1) {
      if i != j {
        if inside(items[i], items[j]) {
          if lower(items[i]) == lower(items[j]) {
            if j < i {
              covered = true
            }
          } else {
            covered = true
          }
        }
      }
      j += 1
    }
    if not covered {
      std::add(result, items[i])
    }
    i += 1
  }
  return result
}

func anys VTime select_sources(anys VTime path, anys VTime mask, anys VTime area, AVBool recurse) {
  if mask == NONE {
    if area != NONE {
      return(ERR=["-area requires -mask for cp/ct"][2])
    }
    if path == NONE {
      path = "."
    }
    return [absolute(path)]
  }
  if path != NONE {
    return(ERR=["Choose -path or -mask, not both"][2])
  }
  VTime masks = compile_masks(mask)
  VTime roots = areas(area, recurse)
  VTime stack = []
  VTime result = []
  pick (roots[0]): root {
    VTime resolved = safe_existing(root)
    if resolved == NONE {
      return NONE
    }
    if not has_bit(attributes(resolved), 16) {
      return NONE
    }
    std::add(stack, resolved)
  }
  while (std::len(stack) > 0) (-1) {
    VTime folder = std::pop(stack)
    VTime items = list_children(folder)
    if items == NONE {
      return NONE
    }
    pick (items): item {
      VTime entry = item[0]
      if not excluded(entry, roots[1]) {
        if any_mask(masks, leaf_name(entry)) {
          if has_bit(item[1], 16) {
            pick (roots[1]): skip {
              if inside(skip, entry) {
                return(ERR=["A selected directory contains an excluded path; narrow the mask"][2])
              }
            }
          }
          std::add(result, entry)
        } else if recurse {
          if (has_bit(item[1], 16)) and (not has_bit(item[1], 1024)) {
            std::add(stack, entry)
          }
        }
      }
    }
  }
  return compact_selection(result)
}

# ---------- Persistent, per-user internal buffer ----------
# File format: magic, mode, absolute paths, one UTF-8 line each.
# Windows file names cannot contain CR/LF. No file payload is stored.
@marked
@flee
func anys VTime buffer_dir() {
  VTime base = env_value("LOCALAPPDATA")
  if base == NONE {
    return NONE
  }
  VTime folder = join_path(absolute(base), "fsearch")
  if attributes(folder) == 4294967295 {
    if kernel32::CreateDirectoryW(wide(native_path(folder)), 0) == 0 {
      if attributes(folder) == 4294967295 {
        return NONE
      }
    }
  }
  return safe_existing(folder)
}

func AVStr buffer_encode(AVStr mode, anys VTime paths) {
  VTime lines = ["FSEARCH-BUFFER-1", mode]
  pick (paths): path {
    std::add(lines, path)
  }
  return std::join(lines, "\n")
}

func anys VTime buffer_decode(anys VTime text) {
  if text == NONE {
    return NONE
  }
  VTime lines = std::split(text, "\n")
  if std::len(lines) < 2 {
    return NONE
  }
  if lines[0] != "FSEARCH-BUFFER-1" {
    return NONE
  }
  if (lines[1] != "COPY") and ((lines[1] != "CUT") and (lines[1] != "EMPTY")) {
    return NONE
  }
  VTime paths = []
  VTime i = 2
  while (i < std::len(lines)) (-1) {
    VTime entry = lines[i]
    if entry == "" {
      return NONE
    }
    pick (entry): ch {
      if std::ord(ch) < 32 {
        return NONE
      }
    }
    if (entry[1:3] != ":\\") and (entry[:2] != "\\\\") {
      return NONE
    }
    std::add(paths, entry)
    i += 1
  }
  if (lines[1] == "EMPTY") and (std::len(paths) != 0) {
    return NONE
  }
  if (lines[1] != "EMPTY") and (std::len(paths) == 0) {
    return NONE
  }
  return [lines[1], paths]
}

func anys VTime buffer_read(AVStr folder) {
  VTime file = join_path(folder, "buffer.txt")
  if attributes(file) == 4294967295 {
    return ["EMPTY", []]
  }
  if safe_existing(file) == NONE {
    return NONE
  }
  return buffer_decode(fs::read(file))
}

# Atomic replacement: never truncate the previous buffer in place.
@marked
@flee
func AVBool buffer_write(AVStr folder, AVStr mode, anys VTime paths) {
  VTime buf = memory::malloc(65536)
  if kernel32::GetTempFileNameW(wide(folder), wide("fsb"), 0, buf) == 0 {
    return false
  }
  VTime temp = decode_wide(memory::read(buf, 0, 520), 0, 260)
  VTime file = join_path(folder, "buffer.txt")
  VTime ok = fs::write(temp, buffer_encode(mode, paths))
  if ok {
    ok = kernel32::MoveFileExW(wide(native_path(temp)), wide(native_path(file)), 9) != 0
  }
  if not ok {
    kernel32::DeleteFileW(wide(native_path(temp)))
  }
  return ok
}

# The lock uses an exclusive Windows file handle; no AbSpL thread primitives.
@marked
@flee
func anys VTime buffer_lock(AVStr folder) {
  return kernel32::CreateFileW(wide(native_path(join_path(folder, "buffer.lock"))), 1073741824, 0, 0, 4, 128, 0)
}

func AVInt buffer_show(anys VTime state) {
  if state == NONE {
    return op_error("Cannot read internal buffer")
  }
  out std::join(["BUFFER: ", state[0], "\nITEMS: ", std::str(std::len(state[1])), "\n"], "")
  pick (state[1]): entry {
    out std::join([entry, "\n"], "")
  }
  return 0
}

# ---------- Windows shell clipboard ----------
# A real hidden window owns clipboard writes; OpenClipboard(NULL) +
# EmptyClipboard would leave no owner and SetClipboardData could fail.
@marked
@flee
func anys VTime clipboard_owner() {
  return user32::CreateWindowExW(0, wide("STATIC"), wide("fsearch"), 0, 0, 0, 0, 0, 0, 0, 0, 0)
}

@marked
@flee
func AVInt effect_format() {
  return user32::RegisterClipboardFormatW(wide("Preferred DropEffect"))
}

# Transferable GMEM_MOVEABLE block for the shell. The runtime's opaque
# GlobalLock pointer must be registered as borrowed memory, never freed by APL.
func anys VTime global_block(AVInt amount) {
  return kernel32::GlobalAlloc(66, amount)
}

func AVBool global_discard(anys VTime handle) {
  if handle == 0 {
    return true
  }
  VTime result = kernel32::GlobalFree(handle)
  if result == 0 {
    std::windows_retire_handle(handle)
    return true
  }
  return false
}

func anys VTime drop_block(anys VTime paths) {
  VTime parts = []
  VTime amount = 22
  pick (paths): entry {
    VTime utf16_chunk = std::windows_utf16(entry)
    std::add(parts, utf16_chunk)
    amount += std::len(utf16_chunk)
  }
  VTime handle = global_block(amount)
  if handle == 0 {
    return 0
  }
  VTime addr = kernel32::GlobalLock(handle)
  if addr == 0 {
    global_discard(handle)
    return 0
  }
  VTime ptr = memory::load(addr[2], amount, "rw", NONE)
  VTime ok = memory::write_le(ptr, 0, 20, 4)
  if ok {
    ok = memory::write_le(ptr, 16, 1, 4)
  }
  VTime offset = 20
  pick (parts): utf16_chunk {
    if ok {
      ok = memory::write(ptr, offset, utf16_chunk)
    }
    offset += std::len(utf16_chunk)
  }
  memory::mark(ptr)
  kernel32::GlobalUnlock(handle)
  if addr[2] != handle[2] {
    std::windows_retire_handle(addr)
  }
  if not ok {
    global_discard(handle)
    return 0
  }
  return handle
}

func anys VTime effect_block(AVStr mode) {
  VTime handle = global_block(4)
  if handle == 0 {
    return 0
  }
  VTime addr = kernel32::GlobalLock(handle)
  if addr == 0 {
    global_discard(handle)
    return 0
  }
  VTime ptr = memory::load(addr[2], 4, "rw", NONE)
  VTime value = 1
  if mode == "CUT" {
    value = 2
  }
  VTime ok = memory::write_le(ptr, 0, value, 4)
  memory::mark(ptr)
  kernel32::GlobalUnlock(handle)
  if addr[2] != handle[2] {
    std::windows_retire_handle(addr)
  }
  if not ok {
    global_discard(handle)
    return 0
  }
  return handle
}

# Prepare both blocks before EmptyClipboard. expected = NONE for explicit cpBF/ctBF;
# otherwise compare the sequence while open, so insBF never clobbers newer data.
func AVBool clipboard_write(AVStr mode, anys VTime paths, anys VTime expected) {
  VTime owner = clipboard_owner()
  if owner == 0 {
    return false
  }
  VTime drop = 0
  VTime effect = 0
  VTime fmt = effect_format()
  VTime ok = false
  VTime ready = true
  if std::len(paths) > 0 {
    drop = drop_block(paths)
    effect = effect_block(mode)
    if (drop == 0) or ((effect == 0) or (fmt == 0)) {
      ready = false
    }
  }
  if ready {
    if user32::OpenClipboard(owner) != 0 {
      VTime same = true
      if expected != NONE {
        same = user32::GetClipboardSequenceNumber() == expected
      }
      if same {
        if user32::EmptyClipboard() != 0 {
          if std::len(paths) == 0 {
            ok = true
          } else {
            # Ownership transfers only on success. Never free a transferred block.
            if user32::SetClipboardData(15, drop) != 0 {
              std::windows_retire_handle(drop)
              drop = 0
              if user32::SetClipboardData(fmt, effect) != 0 {
                std::windows_retire_handle(effect)
                effect = 0
                ok = true
              }
            }
          }
        }
      }
      user32::CloseClipboard()
    }
  }
  global_discard(drop)
  global_discard(effect)
  user32::DestroyWindow(owner)
  std::windows_retire_handle(owner)
  return ok
}

func AVStr clipboard_mode(AVInt fmt) {
  if fmt == 0 {
    return "COPY"
  }
  VTime handle = user32::GetClipboardData(fmt)
  if handle == 0 {
    return "COPY"
  }
  VTime mode = "COPY"
  if kernel32::GlobalSize(handle) >= 4 {
    VTime addr = kernel32::GlobalLock(handle)
    if addr != 0 {
      VTime ptr = memory::load(addr[2], 4, "r", NONE)
      VTime effect = le(memory::read(ptr, 0, 4), 0, 4)
      memory::mark(ptr)
      kernel32::GlobalUnlock(handle)
      if addr[2] != handle[2] {
        std::windows_retire_handle(addr)
      }
      if has_bit(effect, 2) {
        mode = "CUT"
      }
    }
  }
  std::windows_retire_handle(handle)
  return mode
}

@marked
@flee
func anys VTime clipboard_read() {
  if user32::OpenClipboard(0) == 0 {
    return NONE
  }
  VTime paths = []
  VTime handle = user32::GetClipboardData(15)
  VTime mode = clipboard_mode(effect_format())
  VTime ok = true
  if handle != 0 {
    VTime count = shell32::DragQueryFileW(handle, 4294967295, 0, 0)
    VTime i = 0
    VTime buf = memory::malloc(65536)
    while (i < count) (-1) {
      VTime n = shell32::DragQueryFileW(handle, i, 0, 0)
      if (n == 0) or (n >= 32768) {
        ok = false
        break
      }
      if shell32::DragQueryFileW(handle, i, buf, 32768) != n {
        ok = false
        break
      }
      std::add(paths, decode_wide(memory::read(buf, 0, n * 2), 0, n))
      i += 1
    }
    std::windows_retire_handle(handle)
  }
  VTime sequence = user32::GetClipboardSequenceNumber()
  user32::CloseClipboard()
  if not ok {
    return NONE
  }
  if std::len(paths) == 0 {
    mode = "EMPTY"
  }
  return [mode, paths, sequence]
}

# ---------- Paste operations ----------
@marked
@flee
func AVBool mkdir_exact(AVStr path) {
  return kernel32::CreateDirectoryW(wide(native_path(path)), 0) != 0
}

@marked
@flee
func AVBool copy_one(AVStr source, AVStr target, AVBool overwrite) {
  if not overwrite {
    return kernel32::CopyFileW(wide(native_path(source)), wide(native_path(target)), 1) != 0
  }
  VTime buf = memory::malloc(65536)
  if kernel32::GetTempFileNameW(wide(parent_path(target)), wide("fsc"), 0, buf) == 0 {
    return false
  }
  VTime temp = decode_wide(memory::read(buf, 0, 520), 0, 260)
  VTime ok = kernel32::CopyFileW(wide(native_path(source)), wide(native_path(temp)), 0) != 0
  if ok {
    ok = kernel32::MoveFileExW(wide(native_path(temp)), wide(native_path(target)), 9) != 0
  }
  if not ok {
    kernel32::DeleteFileW(wide(native_path(temp)))
  }
  return ok
}

@marked
@flee
func AVInt move_one(AVStr source, AVStr target, AVBool overwrite, AVBool directory) {
  VTime options = 8
  if overwrite {
    options += 1
  }
  if kernel32::MoveFileExW(wide(native_path(source)), wide(native_path(target)), options) != 0 {
    if attributes(source) == 4294967295 {
      return 0
    }
    return 5
  }
  return kernel32::GetLastError()
}

@marked
@flee
func anys VTime fingerprint(AVStr path) {
  VTime buf = memory::malloc(36)
  if kernel32::GetFileAttributesExW(wide(native_path(path)), 0, buf) == 0 {
    return NONE
  }
  VTime rec = memory::read(buf, 0, 36)
  VTime attr = le(rec, 0, 4)
  if has_bit(attr, 1024) {
    return NONE
  }
  # Exclude last-access time (reading a source may update it).
  return [attr, le(rec, 4, 8), le(rec, 20, 8), le(rec, 28, 4), le(rec, 32, 4)]
}

# Build a complete snapshot before touching the destination. Parents precede
# children. Any inaccessible or reparse-point entry stops the whole tree copy.
func anys VTime tree_plan(AVStr source, AVStr target) {
  VTime stack = [[source, target]]
  VTime result = []
  while (std::len(stack) > 0) (-1) {
    VTime entry = std::pop(stack)
    VTime stamp = fingerprint(entry[0])
    if stamp == NONE {
      return NONE
    }
    std::add(result, [entry[0], entry[1], stamp])
    if has_bit(stamp[0], 16) {
      VTime children = list_children(entry[0])
      if children == NONE {
        return NONE
      }
      pick (children): child {
        if has_bit(child[1], 1024) {
          return NONE
        }
        std::add(stack, [child[0], join_path(entry[1], leaf_name(child[0]))])
      }
    }
  }
  return result
}

func AVBool same_stamp(anys VTime expected, anys VTime actual) {
  if actual == NONE {
    return false
  }
  VTime i = 0
  while (i < 5) (5) {
    if expected[i] != actual[i] {
      return false
    }
    i += 1
  }
  return true
}

# A successful CopyFileW must be followed by a readable, regular destination
# with the copied byte count and modification time before deleting a source.
func AVBool copied_file_ok(anys VTime stamp, AVStr target) {
  VTime actual = fingerprint(target)
  if actual == NONE {
    return false
  }
  if has_bit(actual[0], 16) {
    return false
  }
  return (stamp[2] == actual[2]) and ((stamp[3] == actual[3]) and (stamp[4] == actual[4]))
}

func AVBool copy_tree(anys VTime plan) {
  pick (plan): entry {
    if safe_existing(entry[0]) == NONE {
      return false
    }
    if safe_existing(parent_path(entry[1])) == NONE {
      return false
    }
    if not same_stamp(entry[2], fingerprint(entry[0])) {
      return false
    }
    if has_bit(entry[2][0], 16) {
      if not mkdir_exact(entry[1]) {
        return false
      }
    } else if not copy_one(entry[0], entry[1], false) {
      return false
    }
  }
  return true
}

@marked
@flee
func AVBool remove_entry(AVStr path, AVBool directory) {
  if directory {
    return kernel32::RemoveDirectoryW(wide(native_path(path))) != 0
  }
  return kernel32::DeleteFileW(wide(native_path(path))) != 0
}

# For a cross-volume directory CUT: copy all files first; verify source
# stamps before deleting anything. Remove only enumerated paths, leaf-first.
# New files are never recursively deleted; a nonempty directory fails safely.
func AVBool remove_copied_tree(anys VTime plan) {
  pick (plan): entry {
    if not same_stamp(entry[2], fingerprint(entry[0])) {
      return false
    }
    if safe_existing(entry[1]) == NONE {
      return false
    }
    if not has_bit(entry[2][0], 16) {
      if not copied_file_ok(entry[2], entry[1]) {
        return false
      }
    }
  }
  VTime i = std::len(plan) - 1
  while (i >= 0) (-1) {
    VTime entry = plan[i]
    if safe_existing(entry[0]) == NONE {
      return false
    }
    VTime stamp = fingerprint(entry[0])
    if stamp == NONE {
      return false
    }
    VTime directory = has_bit(entry[2][0], 16)
    if not directory {
      if not same_stamp(entry[2], stamp) {
        return false
      }
    } else if not has_bit(stamp[0], 16) {
      return false
    }
    if not remove_entry(entry[0], directory) {
      return false
    }
    i -= 1
  }
  return true
}

func AVStr rename_target(AVStr folder, AVStr name, AVBool directory, AVInt serial) {
  VTime stem = name
  VTime ext = ""
  if not directory {
    VTime i = std::len(name) - 1
    while (i > 0) (-1) {
      if name[i] == "." {
        stem = name[:i]
        ext = name[i:]
        break
      }
      i -= 1
    }
  }
  return join_path(folder, std::join([stem, " (", std::str(serial), ")", ext], ""))
}

# Status: 0 pasted, 1 skipped, 2 failed, 3 dry-run. Never merge directories.
func anys VTime paste_one(AVStr raw, AVStr folder, AVStr mode, anys VTime options, anys VTime reserved) {
  if (raw[1:3] != ":\\") and (raw[:2] != "\\\\") {
    op_error("Buffer source must be an absolute Windows path")
    return [2, NONE]
  }
  VTime source = safe_existing(raw)
  if source == NONE {
    op_error(std::join(["Missing, unsafe or inaccessible source: ", raw], ""))
    return [2, NONE]
  }
  VTime directory = has_bit(attributes(source), 16)
  VTime name = leaf_name(source)
  VTime target = join_path(folder, name)
  VTime source_id = final_identity(source)
  VTime folder_id = final_identity(folder)
  if (source_id == NONE) or (folder_id == NONE) {
    op_error("Cannot resolve source or destination identity")
    return [2, NONE]
  }
  VTime target_id = join_path(folder_id, name)
  if (not options[0]) and ((protected_path(source)) or ((protected_path(target)) or ((protected_path(source_id)) or (protected_path(target_id))))) {
    op_error(std::join(["Protected path; use -f no-preserve-root: ", source], ""))
    return [2, NONE]
  }
  if directory {
    if (inside_win(folder, source)) or (inside_win(folder_id, source_id)) {
      op_error("Cannot paste a directory into itself or its descendant")
      return [2, NONE]
    }
  }
  VTime existing = attributes(target)
  VTime collision = existing != 4294967295
  pick (reserved): entry {
    if lower(entry) == lower(target) {
      collision = true
    }
  }
  VTime overwrite = false
  if collision {
    if options[2] {
      out std::join(["SKIP: ", target, "\n"], "")
      return [1, NONE]
    } else if options[3] {
      VTime serial = 1
      while (true) (-1) {
        target = rename_target(folder, name, directory, serial)
        VTime taken = attributes(target) != 4294967295
        pick (reserved): entry {
          if lower(entry) == lower(target) {
            taken = true
          }
        }
        if not taken {
          break
        }
        serial += 1
      }
    } else if options[1] {
      if (directory) or ((existing == 4294967295) or ((has_bit(existing, 16)) or (has_bit(existing, 1024)))) {
        op_error("Overwrite is only supported for existing regular files, not directories")
        return [2, NONE]
      }
      VTime resolved_target = safe_existing(target)
      if resolved_target == NONE {
        return [2, NONE]
      }
      VTime resolved_id = final_identity(resolved_target)
      if resolved_id == NONE {
        return [2, NONE]
      }
      if (same_win_path(resolved_target, source)) or (same_win_path(resolved_id, source_id)) {
        op_error("Source and destination are identical")
        return [2, NONE]
      }
      if (not options[0]) and ((protected_path(resolved_target)) or (protected_path(resolved_id))) {
        return [2, NONE]
      }
      target = resolved_target
      overwrite = true
    } else {
      op_error(std::join(["Destination already exists: ", target], ""))
      return [2, NONE]
    }
  }
  if (not options[0]) and ((protected_path(target)) or (protected_path(join_path(folder_id, leaf_name(target))))) {
    op_error("Protected destination")
    return [2, NONE]
  }
  if options[4] {
    out std::join(["DRY RUN ", mode, ": ", source, " -> ", target, "\n"], "")
    return [3, target]
  }
  VTime ok = false
  if mode == "CUT" {
    VTime code = move_one(source, target, overwrite, directory)
    if code == 0 {
      ok = true
    } else if (not directory) and (code == 17) {
      VTime before = fingerprint(source)
      if before != NONE {
        if copy_one(source, target, overwrite) {
          if (same_stamp(before, fingerprint(source))) and (copied_file_ok(before, target)) {
            ok = remove_entry(source, false)
          }
          if not ok {
            op_error("Copy complete, source retained")
          }
        }
      }
    } else if (directory) and (code == 17) {
      if (same_win_path(source, root_path(source))) or (same_win_path(source_id, root_path(source_id))) {
        op_error("Windows cannot move a volume root as a directory")
        return [2, NONE]
      }
      VTime plan = tree_plan(source, target)
      if plan != NONE {
        if copy_tree(plan) {
          ok = remove_copied_tree(plan)
          if not ok {
            op_error("Copy complete, source cleanup incomplete; destination retained")
          }
        }
      }
    } else {
      out std::join(["Win32 move error: ", std::str(code), "\n"], "")
    }
  } else if directory {
    VTime plan = tree_plan(source, target)
    if plan != NONE {
      ok = copy_tree(plan)
    }
  } else {
    ok = copy_one(source, target, overwrite)
  }
  if not ok {
    op_error(std::join(["Paste failed (any partial destination is retained): ", source], ""))
    return [2, NONE]
  }
  out std::join([mode, ": ", source, " -> ", target, "\n"], "")
  return [0, target]
}

# Return [remaining CUT paths, error count, pasted count, skipped count].
func anys VTime paste_state(anys VTime state, AVStr folder, anys VTime options) {
  VTime remaining = []
  VTime errors = 0
  VTime pasted = 0
  VTime skipped = 0
  VTime reserved = []
  pick (state[1]): entry {
    VTime item_result = paste_one(entry, folder, state[0], options, reserved)
    VTime code = item_result[0]
    if item_result[1] != NONE {
      std::add(reserved, item_result[1])
    }
    if code == 0 {
      pasted += 1
    } else {
      std::add(remaining, entry)
      if code == 2 {
        errors += 1
      }
      if code == 1 {
        skipped += 1
      }
    }
  }
  out std::join(["Pasted: ", std::str(pasted), "; skipped: ", std::str(skipped), "; errors: ", std::str(errors), "\n"], "")
  return [remaining, errors, pasted, skipped]
}

# ---------- Dispatch ----------
func AVInt operate(AVStr cmd, anys VTime path, anys VTime mask, anys VTime area, anys VTime options, AVBool recurse, anys VTime store) {
  if (cmd == "bf") or (cmd == "bf-clear") {
    if (path != NONE) or ((mask != NONE) or (area != NONE)) {
      return op_error("bf/bf-clear do not accept selection arguments")
    }
    if cmd == "bf" {
      return buffer_show(buffer_read(store))
    }
    if options[4] {
      out "DRY RUN: clear internal buffer\n"
      return 0
    }
    if not buffer_write(store, "EMPTY", []) {
      return op_error("Cannot clear internal buffer")
    }
    out "BUFFER: EMPTY\n"
    return 0
  }
  if (cmd == "ins") or (cmd == "insbf") {
    if (mask != NONE) or (area != NONE) {
      return op_error("ins accepts only a destination -path")
    }
    if path == NONE {
      path = "."
    }
    VTime folder = safe_existing(path)
    if folder == NONE {
      return op_error("Invalid or inaccessible destination")
    }
    if not has_bit(attributes(folder), 16) {
      return op_error("Destination must be an existing directory")
    }
    VTime state = NONE
    if cmd == "insbf" {
      state = clipboard_read()
    } else {
      state = buffer_read(store)
    }
    if state == NONE {
      return op_error("Cannot read buffer")
    }
    if state[0] == "EMPTY" {
      out "BUFFER: EMPTY\n"
      return 0
    }
    VTime result = paste_state(state, folder, options)
    if (state[0] == "CUT") and ((not options[4]) and (result[2] > 0)) {
      VTime mode = "CUT"
      if std::len(result[0]) == 0 {
        mode = "EMPTY"
      }
      VTime saved = false
      if cmd == "insbf" {
        saved = clipboard_write(mode, result[0], state[2])
      } else {
        saved = buffer_write(store, mode, result[0])
      }
      if not saved {
        return op_error("Files moved but buffer update failed or clipboard changed")
      }
    }
    if result[1] > 0 {
      return 3
    }
    return 0
  }
  VTime selected = select_sources(path, mask, area, recurse)
  if selected == NONE {
    return op_error("Cannot enumerate selected paths")
  }
  if std::len(selected) == 0 {
    return op_error("No matching items; buffer unchanged")
  }
  VTime paths = []
  pick (selected): entry {
    VTime full = safe_existing(entry)
    if full == NONE {
      return op_error(std::join(["Missing or unsafe source: ", entry], ""))
    }
    VTime identity = final_identity(full)
    if identity == NONE {
      return op_error("Cannot resolve source identity")
    }
    if (not options[0]) and ((protected_path(full)) or (protected_path(identity))) {
      return op_error("Protected path; use -f no-preserve-root")
    }
    std::add(paths, full)
  }
  paths = compact_selection(paths)
  VTime mode = "COPY"
  if (cmd == "ct") or (cmd == "ctbf") {
    mode = "CUT"
  }
  if options[4] {
    out "DRY RUN: buffer unchanged\n"
    return buffer_show([mode, paths])
  }
  VTime saved = false
  if (cmd == "cpbf") or (cmd == "ctbf") {
    saved = clipboard_write(mode, paths, NONE)
  } else {
    saved = buffer_write(store, mode, paths)
  }
  if not saved {
    return op_error("Cannot save buffer")
  }
  return buffer_show([mode, paths])
}

func AVInt file_command(AVStr raw_cmd, anys VTime path, anys VTime mask, anys VTime area, anys VTime flags, AVBool recurse) {
  VTime cmd = lower(raw_cmd)
  if (cmd != "cp") and ((cmd != "ct") and ((cmd != "ins") and ((cmd != "cpbf") and ((cmd != "ctbf") and ((cmd != "insbf") and ((cmd != "bf") and (cmd != "bf-clear"))))))) {
    return(ERR=[std::join(["Unknown command: ", raw_cmd], "")][2])
  }
  VTime options = op_flags(flags)
  if (cmd == "cpbf") or ((cmd == "ctbf") or (cmd == "insbf")) {
    return operate(cmd, path, mask, area, options, recurse, NONE)
  }
  VTime folder = buffer_dir()
  if folder == NONE {
    return op_error("Cannot access LOCALAPPDATA fsearch buffer directory")
  }
  VTime buffer_guard = buffer_lock(folder)
  if buffer_guard == 0 {
    return op_error("Cannot lock internal buffer")
  }
  if buffer_guard[2] == -1 {
    std::windows_retire_handle(buffer_guard)
    return op_error("Internal buffer is busy or inaccessible")
  }
  VTime result = operate(cmd, path, mask, area, options, recurse, folder)
  kernel32::CloseHandle(buffer_guard)
  std::windows_retire_handle(buffer_guard)
  return result
}

# ---------- Self-test and entry ----------
func AVInt selftest() {
  VTime cases = [
    ["*.apk%", "game.apk", true],
    ["*.apk%", "game.apks", false],
    ["*.apk%", "game.apk.old", false],
    ["%APD$[1, 2].apk%", "APD.apk", false],
    ["%APD$[1, 2].apk%", "APDxy.apk", true],
    ["%APD$[1, 2].apk%", "APD123.apk", false],
    ["%APD$[1, 2].apk%", "xAPD1.apk", false],
    ["APD", "xapd.bin", true],
    ["%APD", "xapd.bin", false],
    ["%APD%", "apd", true],
    ["%a$[0,2]b%", "ab", true],
    ["%a$[3,]b%", "a123b", true],
    ["%a$[,2]b%", "a123b", false],
    ["%[0-9]?[!a]%", "2xb", true],
    ["%[0-9]?[!a]%", "2xA", false],
    ["%файл?.txt%", "ФАЙЛя.TXT", true],
    ["%a*b%", "ab", true]
  ]
  VTime failures = 0
  VTime total = 0
  pick (cases): item {
    total += 1
    if mask_match(compile_mask(item[0]), item[1]) != item[2] {
      out std::join(["FAIL mask: ", item[0], " / ", item[1], "\n"], "")
      failures += 1
    }
  }
  VTime checks = [
    [">10MiB", false, 10485760, false],
    [">10MiB", false, 10485761, true],
    ["<1.5B", false, 1, true],
    ["=1.5B", false, 1, false],
    [">200H", true, 7200000000001, true],
    ["<=200H", true, 7200000000000, true]
  ]
  pick (checks): item {
    total += 1
    if satisfies([condition(item[0], item[1])], item[2]) != item[3] {
      out std::join(["FAIL filter: ", item[0], "\n"], "")
      failures += 1
    }
  }
  # Regression cases for string assembly, independent of Windows API.
  VTime string_checks = [
    ["lower", lower("ABCЁФ"), "abcёф"],
    ["upper", upper("abcёф"), "ABCЁФ"],
    ["empty", lower(""), ""],
    ["slashes", normalize_slashes("D:/prj/game"), "D:\\prj\\game"],
    ["join root", join_path("D:\\", "game.apk"), "D:\\game.apk"],
    ["join folder", join_path("D:\\prj", "game.apk"), "D:\\prj\\game.apk"]
  ]
  pick (string_checks): item {
    total += 1
    if item[1] != item[2] {
      out std::join(["FAIL string: ", item[0], "\n"], "")
      failures += 1
    }
  }
  VTime encoded = buffer_encode("CUT", ["D:\\Projects", "C:\\файл.txt"])
  VTime decoded = buffer_decode(encoded)
  VTime buf_cases = [
    ["buffer mode", decoded[0], "CUT"],
    ["buffer paths", std::len(decoded[1]), 2],
    ["buffer unicode", decoded[1][1], "C:\\файл.txt"],
    ["buffer empty", buffer_decode(buffer_encode("EMPTY", []))[0], "EMPTY"],
    ["invalid buffer", buffer_decode("bad"), NONE],
    ["parent", parent_path("D:\\Projects"), "D:\\"],
    ["basename", leaf_name("D:\\Projects"), "Projects"],
    ["root name", leaf_name("D:\\"), "D"],
    ["rename file", rename_target("D:\\", "a.tar.gz", false, 2), "D:\\a.tar (2).gz"],
    ["rename dir", rename_target("D:\\", "a.dir", true, 1), "D:\\a.dir (1)"],
    ["flag dry-run", op_flags("dry-run")[4], true],
    ["flag preserve", op_flags("no-preserve-root")[0], true],
    ["compact selection", std::len(compact_selection(["D:\\A", "D:\\A\\B", "d:\\a"])), 1]
  ]
  pick (buf_cases): item {
    total += 1
    if item[1] != item[2] {
      out std::join(["FAIL buffer: ", item[0], "\n"], "")
      failures += 1
    }
  }
  out std::join(["Tests: ", std::str(total), "; failures: ", std::str(failures), "\n"], "")
  if failures > 0 {
    return 1
  }
  return 0
}

func AVInt help_text() {
  out "fsearch DEV2.2 / APL / Windows x64\n"
  out "-mask/-m MASK[;MASK]   -area/-a PATH[,!PATH...]\n"
  out "-size/-s COMPARISONS   -time/-t AGE (modified)\n"
  out "-created/-cr AGE      -modified/-mod AGE      -accessed/-acc AGE\n"
  out "-recursive/-r 0|1     (default: 0)\n"
  out "-cmd/-c cp|ct|ins|cpBF|ctBF|insBF|bf|bf-clear|selftest\n"
  out "-path/-p PATH         -flags/-f FLAGS       -help/-h 1\n"
  out "Masks: %, *, ?, $[n,m], [abc], [a-z], [!abc]\n"
  out "Default area: current directory only. Use -r 1 to recurse. No reparse traversal.\n"
  out "cp/ct: queue current directory, -path PATH or -mask MASK. ins: paste into current directory or -path PATH.\n"
  out "Flags: no-preserve-root, overwrite, skip-existing, rename, dry-run (comma-separated).\n"
  out "BF suffix uses Windows clipboard; bf/bf-clear inspect/clear internal buffer.\n"
  return 0
}

AVInt std::main() {
  # Every named input is consumed once. Aliases are independent input slots.
  VTime mask = arg(input mask, input m, "mask")
  VTime area = arg(input area, input a, "area")
  VTime size = arg(input size, input s, "size")
  VTime time = arg(input time, input t, "time")
  VTime created = arg(input created, input cr, "created")
  VTime modified = arg(input modified, input mod, "modified")
  VTime accessed = arg(input accessed, input acc, "accessed")
  VTime cmd = arg(input cmd, input c, "cmd")
  VTime path = arg(input path, input p, "path")
  VTime flags = arg(input flags, input f, "flags")
  VTime help = arg(input help, input h, "help")
  VTime recursive_arg = arg(input recursive, input r, "recursive")
  if help != NONE {
    return help_text()
  }
  VTime recurse = false
  if recursive_arg != NONE {
    if recursive_arg == "1" {
      recurse = true
    } else if recursive_arg != "0" {
      return(ERR=["-recursive/-r expects 0 or 1"][2])
    }
  }
  if cmd != NONE {
    if lower(cmd) == "selftest" {
      if selftest() != 0 {
        return(ERR=["Self-test failed"][1])
      }
      return 0
    }
    if (size != NONE) or ((time != NONE) or ((created != NONE) or ((modified != NONE) or (accessed != NONE)))) {
      return(ERR=["Size and time filters are search-only in DEV2"][2])
    }
    # Convert the ordinary status only after file_command has released its lock
    # and persisted any remaining CUT entries. ERR aborts the entire program.
    if file_command(cmd, path, mask, area, flags, recurse) != 0 {
      return(ERR=["File operation failed; see diagnostics above"][3])
    }
    return 0
  }
  if (path != NONE) or (flags != NONE) {
    return(ERR=["-path and -flags require -cmd"][2])
  }
  if (mask == NONE) and ((area == NONE) and ((size == NONE) and ((time == NONE) and ((created == NONE) and ((modified == NONE) and (accessed == NONE)))))) {
    if recursive_arg == NONE {
      return help_text()
    }
  }
  if mask == NONE {
    mask = "*"
  }
  VTime mod_rules = conditions(time, true)
  pick (conditions(modified, true)): rule {
    std::add(mod_rules, rule)
  }
  VTime options = [compile_masks(mask), conditions(size, false), mod_rules, conditions(created, true), conditions(accessed, true)]
  if search(areas(area, recurse), options, recurse) != 0 {
    return(ERR=["Search completed with errors; see diagnostics above"][3])
  }
  return 0
}
