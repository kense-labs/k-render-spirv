import std;
import render_spirv from "..";

fn main() {
    let spv = render_spirv::build_spirv_fixture(119734787, 32, 0, 1, 3);
    let r = render_spirv::inspect_module(spv[..]);
    assert(r.ok && r.id_bound == 32 && r.entry_points == 1 && r.variables == 3 && r.instructions == 4);

    let bad = render_spirv::build_spirv_fixture(12345, 32, 0, 1, 1);
    let e = render_spirv::inspect_module(bad[..]);
    assert(!e.ok && e.rc == 1);
    assert(render_spirv::spirv_diagnostic(e.rc) == "invalid_spirv_magic");
    assert(render_spirv::spirv_diagnostic(0) == "ok");
    assert(render_spirv::spirv_diagnostic(1) == "invalid_spirv_magic");
    assert(render_spirv::spirv_diagnostic(2) == "invalid_spirv_header_fields");
    assert(render_spirv::spirv_diagnostic(3) == "malformed_instruction_word_count");
    assert(render_spirv::spirv_diagnostic(99) == "unknown_error");
    let cov_short: i64[2] = [119734787, 0];
    let cov_e1 = render_spirv::inspect_module(cov_short[..]);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    let cov_bh = render_spirv::build_spirv_fixture(119734787, 0, 0, 0, 0);
    let cov_e2 = render_spirv::inspect_module(cov_bh[..]);
    assert(!cov_e2.ok && cov_e2.rc == 2);
    let cov_bi: i64[6] = [119734787, 66816, 0, 32, 0, (5 << 16) + 15];
    let cov_e3 = render_spirv::inspect_module(cov_bi[..]);
    assert(!cov_e3.ok && cov_e3.rc == 3);
    print("E2E OK");
}
