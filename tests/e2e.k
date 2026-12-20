import std;
import wasm_runtime from "..";

fn main() {
    let cfg = wasm_runtime::EngineConfig { max_pages: 8, initial_fuel: 500 };
    let inst = wasm_runtime::instantiate(cfg, 2, 2, 4);
    assert(inst.ok && inst.pages == 4 && inst.fuel_left == 500 && inst.started);

    let miss = wasm_runtime::instantiate(cfg, 3, 1, 2);
    assert(!miss.ok && miss.rc == 2);
    assert(wasm_runtime::runtime_diagnostic(miss.rc) == "missing required host imports");

    let oom = wasm_runtime::instantiate(cfg, 0, 0, 16);
    assert(!oom.ok && oom.rc == 3);
    assert(wasm_runtime::runtime_diagnostic(99) == "module memory pages exceed engine limit");
    let e1 = wasm_runtime::instantiate(cfg, -1, 0, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
