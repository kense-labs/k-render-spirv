import std;
import render_spirv from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let magics: i64[2] = [12345, 119734787];
    let bounds: i64[2] = [0, 16];
    for mi in 0..2 {
        for bi in 0..2 {
            for sc in 0..2 {
                for vc in 0..2 {
                    let mg = magics[mi];
                    let bd = bounds[bi];
                    let w = render_spirv::build_spirv_fixture(mg, bd, sc, 1, vc + 1);
                    let res = render_spirv::inspect_module(w[..]);
                    let exp = (mg == 119734787) && (bd > 0) && (sc == 0);
                    let post = if exp {
                        res.rc == 0 && res.entry_points == 1 && res.variables == vc + 1
                    } else {
                        res.rc > 0 && res.instructions == 0
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
