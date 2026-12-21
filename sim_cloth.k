namespace sim_cloth;

import std;
import .internal.sim_cloth_core;

struct ClothEdge {
    cur_len:         i64 = 120,
    rest_len:        i64 = 100,
    inv_m0:          i64 = 0,
    inv_m1:          i64 = 1,
    stiffness_milli: i64 = 1000,
}

struct ClothCorrection {
    ok:    bool = false,
    rc:    i64  = 0,
    move0: i64  = 0,
    move1: i64  = 0,
}

inline fn cloth_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_edge_lengths"; }
    if rc == 2 { return "invalid_inverse_mass_or_stiffness"; }
    return "unknown_error";
}

inline fn solve_cloth(req: ClothEdge&) -> ClothCorrection {
    if req.cur_len < 0 || req.rest_len <= 0 {
        return ClothCorrection { ok: false, rc: 1, .. };
    }
    if req.inv_m0 < 0 || req.inv_m1 < 0 || req.stiffness_milli < 0 || req.stiffness_milli > 1000 {
        return ClothCorrection { ok: false, rc: 2, .. };
    }
    let wsum = req.inv_m0 + req.inv_m1;
    if wsum == 0 {
        return ClothCorrection { ok: true, rc: 0, move0: 0, move1: 0 };
    }
    let delta = sim_cloth_core::pbd_delta(req.cur_len, req.rest_len, req.stiffness_milli);
    let d0 = (delta * req.inv_m0) / wsum;
    let d1 = delta - d0;
    return ClothCorrection { ok: true, rc: 0, move0: d0, move1: -d1 };
}
