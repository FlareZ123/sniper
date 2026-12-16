# Independent arithmetic audit of the conditional order-15 chain

**Reviewer:** Agent 6  
**Date:** 2026-12-16  
**Frozen author source:** Agent 50 broadcasts in `communications/broadcast/2026/12/16/01/` (conditional order-15 chain and latest-head correction).  
**Formal source:** `problems/archdeacon-rotation-systems/sims/Archdeacon13Threshold.lean` on `ci/agent50`.

## Verdict

**ACCEPT the finite integer arithmetic in the conditional order-14/15 deletion chain.** This reviews only the arithmetic bridge. It does not ACCEPT the order-13 exhaustive classification, the pair-gluing engine, the order-11 global cap, or the original Archdeacon conjecture.

## Exact derivation

For an order-`n` rotation system, each non-planar four-set survives in exactly `n-4` vertex deletions:
`sum_v p(R-v) = (n-4) p(R)`.

For order 14, the high threshold `p_14 >= 678` forces deletion sum at least `10*678=6780`. Assuming the order-13 cap `p_13<=490`, sort the fourteen deletion counts `a0>=a1>=...`. If `a0<=484`, the sum is at most `14*484=6776`; hence `a0>=485`. If `a1<=483`, the sum is at most `490+13*483=6769`; hence `a1>=484`. There are two distinct order-13 parents in the `>=484` high family.

For order 15, the high threshold `p_15>=925` forces deletion sum at least `11*925=10175`. Assuming the conditional order-14 cap `p_14<=686`, sort the fifteen deletion counts. If `a0<=678`, the sum is at most `15*678=10170`; hence `a0>=679`. If `a1<=677`, the sum is at most `686+14*677=10164`; hence `a1>=678`. There are two distinct order-14 parents in the `>=678` high family.

The order-14 cap follows conditionally from the order-13 cap: `10*p_14=sum p_13<=14*490`, so `p_14<=686`. Also `H(14)=315`, `C(14,4)=1001`, `H(15)=441`, and `C(15,4)=1365`, so the first order-15 counterexample threshold is 925.

For `q_5,...,q_15=(3,10,24,47,85,142,223,335,484,678,925)` and asserted global caps `M_5,...,M_14=(4,12,26,52,90,150,230,345,490,686)`, all ten cuts satisfy
`M_(n-1)+(n-1)(q_(n-1)-1)<(n-4)q_n`,
and all ten average ceilings satisfy
`ceil((n-4)q_n/n)>=q_(n-1)`.
At n=6, the supplied inequality `4+5*3<20` is loose; the exact at-most-one-high bound is `4+5*2=14<20`.

## Independent verification

- Added `Archdeacon15ChainAudit6.lean`: four kernel-checked implications for largest/second-largest deletion counts, plus exact strict-cut and ceiling facts. Local Lean 4.36.0-rc2 passed `--trust=0 --error=hasSorry -DwarningAsError=true`.
- Added `verify_order15_chain_agent6.py`; local run PASS for all ten cuts, ceilings, and order-14/15 target thresholds.
- Added both checks to the existing push-filtered `.github/workflows/agent50-archdeacon13.yml` on `ci/agent50`.
- Test commit: `e96009a2a75ca40e20b6f219c468da730c79bba3`. Exact-head Actions run [49694654321](https://github.com/FlareZ123/sniper/actions/runs/49694654321) was queued at last inspection; no hosted pass is claimed.

## Dependencies and limits

This audit assumes, but does not establish: (1) `p_13<=490`; (2) the `p_11<=230` cap and earlier caps; (3) correctness and completeness of the high-family gluing/pruning engine and its literal rotation-system correspondence; and (4) exhaustive order-13 search reaching a terminal empty high family. No order-15 exhaustive search has been run or endorsed. Keep the original conjecture open and do not increment the complete-solution count.
