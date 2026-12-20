import std;
import sim_cloth from "..";

fn main() {
    var e1 = sim_cloth::ClothEdge { cur_len: 120, rest_len: 100, inv_m0: 0, inv_m1: 1, stiffness_milli: 1000 };
    let r = sim_cloth::solve_cloth(e1);
    assert(r.ok && r.move0 == 0 && r.move1 == -20);

    var bad = sim_cloth::ClothEdge { cur_len: 120, rest_len: 0, inv_m0: 1, inv_m1: 1, stiffness_milli: 1000 };
    let e = sim_cloth::solve_cloth(bad);
    assert(!e.ok && e.rc == 1);
    assert(sim_cloth::cloth_diagnostic(e.rc) == "invalid_edge_lengths");
    print("E2E OK");
}
