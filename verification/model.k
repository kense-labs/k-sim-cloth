import std;
import sim_cloth from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let rls: i64[2] = [0, 100];
    for ri in 0..2 {
        for m0 in 0..2 {
            for m1 in 0..2 {
                let rl = rls[ri];
                var ed = sim_cloth::ClothEdge { cur_len: 120, rest_len: rl, inv_m0: m0, inv_m1: m1, stiffness_milli: 1000 };
                let res = sim_cloth::solve_cloth(ed);
                let exp = rl > 0;
                let post = if exp {
                    res.rc == 0 && (m0 > 0 || res.move0 == 0) && (m1 > 0 || res.move1 == 0)
                } else {
                    res.rc > 0 && res.move0 == 0 && res.move1 == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
