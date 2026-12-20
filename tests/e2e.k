import std;
import geometry_robust from "..";

fn main() {
    let ccw = geometry_robust::orient_points(0, 0, 10, 0, 5, 5);
    assert(ccw.ok && ccw.sign == 1 && ccw.det == 50);
    let cw = geometry_robust::orient_points(0, 0, 10, 0, 5, -5);
    assert(cw.ok && cw.sign == -1);
    let col = geometry_robust::orient_points(0, 0, 10, 0, 5, 0);
    assert(col.ok && col.sign == 0 && col.det == 0);

    let bad = geometry_robust::orient_points(3, 3, 3, 3, 5, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(geometry_robust::robust_diagnostic(bad.rc) == "coincident_reference_segment");
    print("E2E OK");
}
