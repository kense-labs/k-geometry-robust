namespace geometry_robust_core;

import std;

inline fn orient2d_det(ax: i64, ay: i64, bx: i64, by: i64, cx: i64, cy: i64) -> i64 {
    return (bx - ax) * (cy - ay) - (by - ay) * (cx - ax);
}
