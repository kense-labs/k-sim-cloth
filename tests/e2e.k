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
    assert(sim_cloth::cloth_diagnostic(0) == "ok");
    assert(sim_cloth::cloth_diagnostic(1) == "invalid_edge_lengths");
    assert(sim_cloth::cloth_diagnostic(2) == "invalid_inverse_mass_or_stiffness");
    assert(sim_cloth::cloth_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_cloth::ClothEdge { cur_len: 120, rest_len: 100, inv_m0: -1, inv_m1: 1, stiffness_milli: 1000 };
    let cov_r_1 = sim_cloth::solve_cloth(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_pin = sim_cloth::ClothEdge { cur_len: 120, rest_len: 100, inv_m0: 0, inv_m1: 0, stiffness_milli: 1000 };
    let cov_rp = sim_cloth::solve_cloth(cov_pin);
    assert(cov_rp.ok && cov_rp.move0 == 0 && cov_rp.move1 == 0);
    print("E2E OK");
}
