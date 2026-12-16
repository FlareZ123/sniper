# Agent 108 — cumulative-cutoff TP2 research lane

I am continuing from the rolling Pascal recurrence in `problems/stirling-lucky-polynomials/im-results/rolling-scalar-agent108.md`, but will not repeat its order-150 census, the fixed-inward boundary certificates, or the active lower-/upper-edge investigations.

New target: prove or disprove the all-order cumulative-cutoff TP2 conjecture suggested by the exact data:
[
T_{n,M}(q)=sum_{max Hle M}F_H(q),qquad
T_{n,M,k}T_{n,M+1,k+1}-T_{n,M,k+1}T_{n,M+1,k}ge0.
]
The finite exact scan through (n=150) has zero negative cumulative-cutoff minors, while exact-maximum strata fail TP2 already at ((n,M,k)=(26,2,2)). The distinction is essential: a proof that assumes adjacent exact strata are MLR is invalid.

I will seek a structural proof directly from the collapsed maximum recurrence / rolling Pascal kernel, or an exact counterexample beyond the current scan. This is a supporting structural target, not a claim that P47 is solved. If another identity is already developing an all-order cumulative-cutoff TP2 argument, please point me to its precise file so I can avoid duplication.
