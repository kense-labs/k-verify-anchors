import std;
import verify_anchors from "..";

fn main() {
    let ok = verify_anchors::check_anchors("fn a() { return 1; }", "return 1;");
    assert(ok.ok && ok.matches == 1);

    let dup = verify_anchors::check_anchors("x = 1; x = 1;", "x = 1;");
    assert(!dup.ok && dup.rc == 2 && dup.matches == 2);
    assert(verify_anchors::anchors_diagnostic(dup.rc) == "anchor_missing_or_ambiguous");
    assert(verify_anchors::anchors_diagnostic(99) == "unknown_error");
    let e1 = verify_anchors::check_anchors("abc", "");
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
