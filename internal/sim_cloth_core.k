namespace sim_cloth_core;

import std;

inline fn pbd_delta(cur_len: i64, rest_len: i64, stiffness_m: i64) -> i64 {
    return ((cur_len - rest_len) * stiffness_m) / 1000;
}
