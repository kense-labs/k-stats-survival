namespace stats_survival;

import std;
import .internal.stats_survival_core;

struct SurvivalCurve {
    ok:      bool    = false,
    rc:      i64     = 0,
    steps:   i64     = 0,
    final_s: f64     = 1.0,
    s:       f64[16] = [1.0; 16],
}

inline fn survival_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid cohort size or step count"; }
    return "events plus censored exceed at-risk cohort";
}

inline fn survival_curve(initial_n: i64, events: const i64[:], censored: const i64[:]) -> SurvivalCurve {
    let m = events.len;
    if initial_n < 1 || m < 1 || m > 16 || censored.len != m {
        return SurvivalCurve { ok: false, rc: 1, .. };
    }
    var out = SurvivalCurve { ok: true, rc: 0, steps: m, .. };
    var at_risk = initial_n;
    var surv = 1.0;
    for i in 0..m {
        if events[i] < 0 || censored[i] < 0 || events[i] + censored[i] > at_risk {
            return SurvivalCurve { ok: false, rc: 2, .. };
        }
        if at_risk > 0 {
            surv = stats_survival_core::km_step(surv, events[i], at_risk);
        }
        out.s[i] = surv;
        at_risk -= (events[i] + censored[i]);
    }
    out.final_s = surv;
    return out;
}
