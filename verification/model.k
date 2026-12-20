import std;
import geometry_robust from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let bxs: const i64[2] = [0, 10];
    let cys: const i64[4] = [-4, 0, 4, 8];
    let cxs: const i64[2] = [0, 5];
    for bi in 0..2 {
        for yi in 0..4 {
            for xi in 0..2 {
                let exp = bxs[bi] != 0;
                let r = geometry_robust::orient_points(0, 0, bxs[bi], 0, cxs[xi], cys[yi]);
                let wsign = if cys[yi] > 0 { 1 } else if cys[yi] < 0 { -1 } else { 0 };
                let post = if exp { r.rc == 0 && r.sign == wsign } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
