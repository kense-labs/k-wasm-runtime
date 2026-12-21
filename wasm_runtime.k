namespace wasm_runtime;

import std;
import .internal.wasm_runtime_core;

struct EngineConfig {
    max_pages:    i64 = 16,
    initial_fuel: i64 = 100,
}

struct Instance {
    ok:        bool = false,
    rc:        i64  = 0,
    pages:     i64  = 0,
    fuel_left: i64  = 0,
    started:   bool = false,
}

inline fn runtime_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid module limits or fuel config"; }
    if rc == 2 { return "missing required host imports"; }
    return "module memory pages exceed engine limit";
}

inline fn instantiate(cfg: const EngineConfig&, req_imports: i64, provided_imports: i64, mem_pages: i64) -> Instance {
    if cfg.max_pages <= 0 || cfg.initial_fuel <= 0 || req_imports < 0 || provided_imports < 0 || mem_pages < 0 {
        return Instance { ok: false, rc: 1, .. };
    }
    if provided_imports < req_imports {
        return Instance { ok: false, rc: 2, .. };
    }
    if !wasm_runtime_core::pages_within(mem_pages, cfg.max_pages) {
        return Instance { ok: false, rc: 3, .. };
    }
    return Instance { ok: true, rc: 0, pages: mem_pages, fuel_left: cfg.initial_fuel, started: true };
}
