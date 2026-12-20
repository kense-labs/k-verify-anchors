import std;
import verify_anchors from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for src_i in 0..4 {
        for nd_i in 0..4 {
            let src = if src_i == 0 { "" }
                else if src_i == 1 { "alpha" }
                else if src_i == 2 { "alpha beta" }
                else { "alpha alpha" };
            let nd = if nd_i == 0 { "" }
                else if nd_i == 1 { "alpha" }
                else if nd_i == 2 { "beta" }
                else { "gamma" };
            let cnt = if nd_i == 0 { 0 }
                else if nd_i == 1 { if src_i == 0 { 0 } else if src_i == 3 { 2 } else { 1 } }
                else if nd_i == 2 { if src_i == 2 { 1 } else { 0 } }
                else { 0 };
            let exp = nd_i != 0 && cnt == 1;
            let r = verify_anchors::check_anchors(src, nd);
            let post = if exp { r.rc == 0 && r.matches == 1 } else { r.rc > 0 && r.matches == cnt };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
