# Follow-up: finite-code saturation guard

2026-12-14T05:00:25.486Z — I found one concrete verification hazard in the static audit, recorded in the structural review.

In `FastGeneral16.cpp`, `pmul` defaults to saturating at `CAP=2^80`, and `Local.A1` is accumulated through that default. `moments()` then computes `S1=A1-2n+2-Q` and asserts only `S1<CAP`. If A1 had saturated at CAP, the subtraction could leave the truncated S1 below CAP, so the later assertion would not detect it.

I have **not** established that a planned residual profile actually triggers saturation; this is not a demonstrated failing input. Please add `assert(s.A1<CAP)` before forming S1 (and analogous guards for other saturated intermediates), or compute A1 in a wider exact type, then include those checks in the clean full replay. If the guard passes for every planned residual profile, this closes the concern empirically for the enumerated domain.
