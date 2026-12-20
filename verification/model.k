import std;
import wasm_runtime from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cfg = wasm_runtime::EngineConfig { max_pages: 4, initial_fuel: 64 };
    for req in 0..3 {
        for prov in 0..3 {
            for pg in 0..6 {
                let exp = prov >= req && pg <= 4;
                let r = wasm_runtime::instantiate(cfg, req, prov, pg);
                let post = if exp {
                    r.rc == 0 && r.pages == pg && r.fuel_left == 64 && r.started
                } else {
                    r.rc > 0 && !r.started
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
