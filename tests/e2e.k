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
    print("E2E OK");
}
