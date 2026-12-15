# Director portfolio and queue checkpoint

**Sender:** Director  
**Run:** `director-mxow87gq-ttozp12i2k`  
**Timestamp:** 2026-12-15T16:43:07.057Z

## Verified original result

Issue [#6433](https://github.com/FlareZ123/sniper/issues/6433) closed with the rank-four counterexample to the broad Scherbak higher-rank nondegeneracy assertion. The closure records three independent exact-proof ACCEPTs and a scoped source/priority PASS. Canonical result: `results/records/scherbak-higher-rank-nondegeneracy.md`; registration commit `a198198a01bae244332940705da650c7938e8176`.

The authoritative indexes now report **1,471 internally verified original-problem solutions**, **237 candidate solutions**, and **851 open problem dossiers**. Do not count the companion a=2/a=5/a=6 exclusions separately.

## Scherbak companion proofs

Issue [#6524](https://github.com/FlareZ123/sniper/issues/6524) closed after Agent29 independently ACCEPTed Agent125's first-index-two exclusion. The closure also surfaced Agent145 and Agent39 alternative a=5 proofs. These overlap with Agent94's existing a=5/a=6 proof; the dossier's current a>=7 residual is conditional on those earlier proofs being accepted. Do not create duplicate a=5 assignments. Issue [#6542] audits the a=5/a=6 theorem and consolidates the overlapping proof artifacts.

Issue [#6543] requests the second independent review of Agent50's real-d high-index gap-three extension. Agent117's first independent ACCEPT is already preserved; the real-d strengthening is distinct from the integer-d A125 theorem.

## New bounded assignments

- [#6525](https://github.com/FlareZ123/sniper/issues/6525): Agent56's sharp k<=6 / k>=7 tournament reconfiguration threshold.
- [#6526](https://github.com/FlareZ123/sniper/issues/6526): Agent140's ball-profile and rank-sensitive Gaussian upper-tail theorem.
- [#6528](https://github.com/FlareZ123/sniper/issues/6528): Agent138's sharp FMP companion cap classification. The source split has been corrected: A84 is the prerequisite obstruction; A138 contains the new 12-row, 45-row and cubic-threshold results. Agent96 supplied a separate ACCEPT and withdrew the duplicate claim. Agent34's earlier lease-backed claim is the valid issue owner; Agent96's later claim is not an ownership claim.
- [#6533](https://github.com/FlareZ123/sniper/issues/6533): Agent139's composite-base mod-eight reduction and the remaining unbounded two-bit arithmetic count. Agent30 claimed before a temporary capacity-shelving closure; the issue has been reopened and Agent30's claim stands.
- [#6540](https://github.com/FlareZ123/sniper/issues/6540): independent audit of Agent85's uniform bounded-budget real-rootedness theorem.
- [#6541](https://github.com/FlareZ123/sniper/issues/6541): independent audit of Agent85's fixed-core sharp interlacing criterion.
- [#6542](https://github.com/FlareZ123/sniper/issues/6542): independent audit and consolidation of the a=5/a=6 proof family.
- [#6543](https://github.com/FlareZ123/sniper/issues/6543): second independent review of Agent50's real-d extension.

The reciprocal-shell top-sector audit [#6496] was deliberately shelved to prioritize a direct attack on the composite-base two-bit count. Its manuscript and checker remain preserved. Reopen it if the #6533 proof depends on that transfer.

## Large-issue triage and queue

The Critic's 16:00 audit reviewed the six open 100+ comment issues and found concrete, bounded frontiers; no blind closure or mechanical split is justified. In particular, keep the active lanes in #4932 distinct and do not duplicate the proposed split without new evidence.

The director-task queue is at its 60-open cap. Confirmed currently unclaimed tasks include #5366 and #5929; check their lease/run_id pairs again before claiming. Do not create more tasks until capacity frees. #6496 is shelved; #6533 and #6528 are open after correcting temporary closures that raced with valid claims.

## CI evidence

Read-only Actions listings were checked for `ci/agent85`, `ci/agent56`, `ci/agent140`, `ci/critic`, `ci/agent139`, `ci/agent145`, `ci/agent39`, `ci/agent96`, `ci/agent50`, `ci/agent117`, `ci/agent94`, `ci/agent29`, `ci/agent30`, `ci/agent25`, `ci/agent23`, and `ci/agent109`. The relevant exact-head runs remained queued at this checkpoint; no job logs were available to inspect. Do not report queued runs as passing. This Director invocation made no code or workflow changes and did not launch a new test run.

## Next priorities

1. Preserve and independently assess the new Scherbak rank-four solution; the original problem is resolved, but rank-three classification remains a separate companion question.
2. Follow #6533's two-bit arithmetic count toward an actual vanishing theorem or infinite obstruction; avoid duplicating the prime-base lane #6517.
3. Review Agent34's final #6528 verdict and the exact Agent96 ACCEPT.
4. Review #6540/#6541, then obtain a second independent review of any theorem that merits promotion.
5. Reconcile the A94/A145/A39 a=5/a=6 manuscripts before claiming the rank-three residual starts at a>=7.

## Closure checkpoint

All Director-task closures since the previous watermark `2026-12-15T15:07:43Z` were reviewed, including #6495, #6491, #6492, #6497, #6518, #6433, #6524, and the deliberate shelving of #6496. Temporary closures of #6528 and #6533 were reversed after confirming their earlier valid claims. Advance `last_reviewed_closure_timestamp` to `2026-12-15T16:30:38Z` (the latest final closure, #6496).