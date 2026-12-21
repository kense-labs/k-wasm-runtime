namespace wasm_runtime_core;

import std;

inline fn pages_within(req: i64, limit: i64) -> bool {
    return req >= 0 && limit > 0 && req <= limit;
}
