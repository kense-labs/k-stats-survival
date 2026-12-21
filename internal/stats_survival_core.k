namespace stats_survival_core;

import std;

inline fn km_step(s: f64, d: i64, n: i64) -> f64 {
    return s * (1.0 - (d * 1.0) / (n * 1.0));
}
