namespace render_spirv_core;

import std;

inline fn build_spirv(magic: i64, bound: i64, schema: i64, entry_points: i64, vars: i64) -> i64[>..] {
    var w: i64[>..] = [];
    w.push(magic);
    w.push(66816);
    w.push(0);
    w.push(bound);
    w.push(schema);
    for _ in 0..entry_points {
        w.push((2 << 16) + 15);
        w.push(1);
    }
    for _ in 0..vars {
        w.push((2 << 16) + 59);
        w.push(2);
    }
    return w;
}
