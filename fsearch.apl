# fsearch DEV1.5 -- Windows x64, AbSpL. No language/runtime modifications.
# Modules in this source: CLI, mask compiler, filters, Win32 paths, search.
# Function locals are VTime: AV declarations share the absolute runtime store.
# Typed parameter and return contracts are kept at function boundaries.
include >> raw_memory
include >> "kernel32.dll"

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
  out std::join(["Tests: ", std::str(total), "; failures: ", std::str(failures), "\n"], "")
  if failures > 0 {
    return 1
  }
  return 0
}

func AVInt help_text() {
  out "fsearch DEV1.5 / AbSpL / Windows x64\n"
  out "-mask/-m MASK[;MASK]   -area/-a PATH[,!PATH...]\n"
  out "-size/-s COMPARISONS   -time/-t AGE (modified)\n"
  out "-created/-cr AGE      -modified/-mod AGE      -accessed/-acc AGE\n"
  out "-recursive/-r 0|1     (default: 0)\n"
  out "-cmd/-c selftest      -help/-h 1\n"
  out "Masks: %, *, ?, $[n,m], [abc], [a-z], [!abc]\n"
  out "Default area: current directory only. Use -r 1 to recurse. No reparse traversal.\n"
  out "File operations are not implemented in this search-only DEV1.\n"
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
  if cmd != NONE {
    if cmd == "selftest" {
      return selftest()
    }
    return(ERR=[std::join(["File operations are not implemented in DEV1: ", cmd], "")][2])
  }
  if (path != NONE) or (flags != NONE) {
    return(ERR=["-path and -flags are not implemented in DEV1"][2])
  }
  VTime recurse = false
  if recursive_arg != NONE {
    if recursive_arg == "1" {
      recurse = true
    } else if recursive_arg != "0" {
      return(ERR=["-recursive/-r expects 0 or 1"][2])
    }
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
  return search(areas(area, recurse), options, recurse)
}
