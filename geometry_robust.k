namespace geometry_robust;

import std;
import .internal.geometry_robust_core;

struct OrientResult {
    ok:   bool = false,
    rc:   i64  = 0,
    sign: i64  = 0,
    det:  i64  = 0,
}

inline fn robust_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "coincident_reference_segment";
}

inline fn orient_points(ax: i64, ay: i64, bx: i64, by: i64, cx: i64, cy: i64) -> OrientResult {
    if ax == bx && ay == by {
        return OrientResult { ok: false, rc: 1, .. };
    }
    let det = geometry_robust_core::orient2d_det(ax, ay, bx, by, cx, cy);
    let sign = if det > 0 { 1 } else if det < 0 { -1 } else { 0 };
    return OrientResult { ok: true, rc: 0, sign: sign, det: det };
}
