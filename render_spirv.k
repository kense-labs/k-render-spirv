namespace render_spirv;

import std;
import .internal.render_spirv_core;

struct SpirvReflection {
    ok:           bool = false,
    rc:           i64  = 0,
    id_bound:     i64  = 0,
    entry_points: i64  = 0,
    variables:    i64  = 0,
    instructions: i64  = 0,
}

inline fn spirv_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_spirv_magic"; }
    if rc == 2 { return "invalid_spirv_header_fields"; }
    if rc == 3 { return "malformed_instruction_word_count"; }
    return "unknown_error";
}

inline fn build_spirv_fixture(magic: i64, bound: i64, schema: i64, entry_points: i64, vars: i64) -> i64[>..] {
    return render_spirv_core::build_spirv(magic, bound, schema, entry_points, vars);
}

inline fn inspect_module(words: const i64[:]) -> SpirvReflection {
    if words.len < 5 {
        return SpirvReflection { ok: false, rc: 1, .. };
    }
    if words[0] != 119734787 {
        return SpirvReflection { ok: false, rc: 1, .. };
    }
    let bound = words[3];
    let schema = words[4];
    if bound <= 0 || schema != 0 {
        return SpirvReflection { ok: false, rc: 2, .. };
    }
    var pos:   i64 = 5;
    var eps:   i64 = 0;
    var vars:  i64 = 0;
    var insns: i64 = 0;
    while pos >= 0 && pos < words.len {
        let head = words[pos];
        let wc = head >> 16;
        let op = head & 65535;
        if wc <= 0 || pos + wc > words.len {
            return SpirvReflection { ok: false, rc: 3, .. };
        }
        if op == 15 { eps += 1; }
        if op == 59 { vars += 1; }
        insns += 1;
        pos += wc;
    }
    return SpirvReflection { ok: true, rc: 0, id_bound: bound, entry_points: eps, variables: vars, instructions: insns };
}
