namespace verify_anchors_core;

import std;

inline fn _k_sub(b: const u8[:], a: i64, c: i64) -> const u8[:] {
    let lo = if a < 0 { 0 } else if a > b.len { b.len } else { a };
    let hi = if c < lo { lo } else if c > b.len { b.len } else { c };
    return b[lo..hi];
}
inline fn count_occurrences(haystack: const u8[:], needle: const u8[:]) -> i64 {
    if needle.len == 0 || needle.len > haystack.len { return 0; }
    var cnt: i64 = 0;
    var i:   i64 = 0;
    while i + needle.len <= haystack.len {
        if _k_sub(haystack[..], i, (i + needle.len)) == needle {
            cnt += 1;
            i += needle.len;
        } else {
            i += 1;
        }
    }
    return cnt;
}
