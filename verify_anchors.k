namespace verify_anchors;

import std;
import .internal.verify_anchors_core;

struct AnchorResult {
    ok:      bool = false,
    rc:      i64  = 0,
    matches: i64  = 0,
}

inline fn anchors_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty_anchor_needle"; }
    if rc == 2 { return "anchor_missing_or_ambiguous"; }
    return "unknown_error";
}

inline fn check_anchors(source: const u8[:], needle: const u8[:]) -> AnchorResult {
    if needle.len == 0 {
        return AnchorResult { ok: false, rc: 1, matches: 0 };
    }
    let count = verify_anchors_core::count_occurrences(source, needle);
    if count != 1 {
        return AnchorResult { ok: false, rc: 2, matches: count };
    }
    return AnchorResult { ok: true, rc: 0, matches: 1 };
}
