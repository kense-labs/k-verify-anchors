namespace verify_anchors_core;

import std;

fn count_occurrences(haystack: const u8[:], needle: const u8[:]) -> i64 {
    if needle.len == 0 || needle.len > haystack.len { return 0; }
    var cnt: i64 = 0;
    var i:   i64 = 0;
    while i + needle.len <= haystack.len {
        if haystack[i..(i + needle.len)] == needle {
            cnt += 1;
            i += needle.len;
        } else {
            i += 1;
        }
    }
    return cnt;
}
