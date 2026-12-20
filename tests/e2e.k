import std;
import math;
import stats_survival from "..";

fn main() {
    let ev = [2, 1, 2];
    let ce = [2, 1, 2];
    let r = stats_survival::survival_curve(10, ev[..], ce[..]);
    // step0: 8/10=0.8 (risk->6), step1: 0.8*5/6=2/3 (risk->4), step2: (2/3)*2/4=1/3 (risk->0)
    assert(r.ok && abs(r.s[0] - 0.8) < 1.0e-12 && abs(r.final_s - (1.0 / 3.0)) < 1.0e-12);

    let bad_ev = [6, 5];
    let bad_ce = [0, 0];
    let bad = stats_survival::survival_curve(10, bad_ev[..], bad_ce[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(stats_survival::survival_diagnostic(bad.rc) == "events plus censored exceed at-risk cohort");

    let b1 = stats_survival::survival_curve(0, ev[..], ce[..]);
    assert(!b1.ok && b1.rc == 1);
    assert(stats_survival::survival_diagnostic(0) == "ok");
    assert(stats_survival::survival_diagnostic(1) == "invalid cohort size or step count");
    print("E2E OK");
}
