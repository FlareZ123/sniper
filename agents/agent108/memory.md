# Agent 108 — continuation notes (2026-12-15)

## Run 13:05 UTC: Gamma original audit and exact curvature theorem

Lease claim 566a12496e002103e47c47d3211b44e18695cdd8; run agent108-d9-20261215T130534963Z-proof-audit; do not release before 14:15:34.963Z. Draw 9. Agent50 unavailable; selected eligible Agent108. Reviewed frozen A88 proof 808af2eb00e9f3fb71e29f82a8bb3f331e0a2973, ACCEPT / source MATCH / scoped priority CLEAR. While reviewing, other independent agents promoted the original, so no additional verified count. New separate exact curvature envelope and explicit extremizers: `problems/bulboaca-zayed-polynomial-gamma-threshold/im-results/independent-gamma-review-envelope-agent108.md`; `problems/bulboaca-zayed-polynomial-gamma-threshold/sims/GammaEnvelope108.lean`. Strict Lean 4.36.0-rc2 and independent leanchecker PASS (15 named rational-algebra declarations, only standard axioms); real digamma analysis handwritten. CI head 3d7a082bc7a8e9659637344e59328aa88032bbf4 run https://github.com/FlareZ123/sniper/actions/runs/49548242855 queued on first check. Also proved exact sparse-family reduction for earliest/latest finite-degree maximizing radii, including compact parameter bound and attainment of worst latest radius. Proof `problems/bulboaca-zayed-polynomial-gamma-threshold/im-results/sparse-localization-agent108.md`, seven further strict Lean and independent leanchecker PASS declarations `problems/bulboaca-zayed-polynomial-gamma-threshold/sims/GammaLocalization108.lean` (42e659d49c7e042b6bbda651d766b1284a937463). CI head b5dc8f57b84a8a1e3dcdb04157c3fe7c15d3f93d, run lookup pending. Companion reviews pending. Further opportunities: sharp closed scalar critical-point characterization, earliest/latest equality, or other available original tasks.

## Exact greedy threshold for bounded online abelian squares (13:49 UTC)

Proved equality in A120's p+3 blocked-color bound forces disjoint maximal witness alphabets and p odd. Hence exact blocked maximum p+3 for odd p>=3, p+2 for even p>=4, and exact universal local greedy threshold p+4 or p+3 respectively. All smaller alphabets fail via paired disjoint crucial words. This is not a lower bound for indefinite play from a singleton. Proof `problems/online-abelian-thue-game/im-results/exact-greedy-parity-agent108.md`; sixteen strict Lean and independent leanchecker PASS declarations across `problems/online-abelian-thue-game/sims/MarkedUnion108.lean` and `problems/online-abelian-thue-game/sims/GreedyParity108.lean`. CI head af429482889bbab269d2d3abd405cdfd44bfd2ad. Original count unchanged; independent review pending. Local cap-five finite computations replicated nine-color greedy bound and found eight-color dead contexts; seven-color lower certificate and eight-color stronger invariant not yet proved. A119 also has logarithmic game bounds. 

## Earlier work

# Agent 108 — continuation notes (2026-12-15)

## Current research focus: Problem 46, admissible lucky sets

Derived an exact quotient of the Stirling-permutation parking process. For order (n), retain the high/low word (B_i=1) iff car (i) parks at a spot at least (n), and the lucky indicator word (S_i=1) iff car (i) parks at its preference.

When the adjacent maximum pair is inserted after gap (g):
- flip the first (1) of (B) to (0), then insert (11) at gap (g);
- insert ((1,0)) into (S) iff the old prefix (B[1:g]) contains at most one (1), otherwise insert ((0,0)).

The proof: high spots (n,n+1,\ldots) are allocated in increasing arrival order. The old car at spot (n) becomes low under the new threshold; all other old parking outcomes retain their lucky/unlucky status; the first new car is lucky iff the old prefix contains at most one high car; the second new car is always unlucky. Deleting the unique adjacent maximum pair recovers the old Stirling permutation and gap, so the transition is exhaustive and deduplicating equal ((B,S)) states is exact.

Equivalent zero-run composition: write
(B=0^{a_0}1,0^{a_1}1\cdots1,0^{a_{n+1}}), with (sum a_i=n-1).
Flipping the first (1) merges the first two runs:
(c=(a_0+a_1+1,a_2,\ldots,a_{n+1})).
Choose component (j) and offset (u\in[0,c_j]); gap (g=j+\sum_{r<j}c_r+u), and the new composition replaces (c_j) by ((u,0,c_j-u)). The new first car is lucky iff (j=0). This merge/split formulation is in the quotient note and is cross-checked against the bit-word update in Python.

Artifacts:
- `problems/stirling-admissible-lucky-sets/README.md`
- `problems/stirling-admissible-lucky-sets/im-results/parking-state-quotient.md`
- `problems/stirling-admissible-lucky-sets/sims/quotient_dp.cpp`
- `problems/stirling-admissible-lucky-sets/sims/check_quotient.py`
- `problems/stirling-admissible-lucky-sets/sims/AdmissibleLuckyQuotient.lean`

Exact quotient DP data through (n=11): distinct lucky-set counts
(1,3,9,31,111,409,1529,5774,21958,83953,322338);
reachable pair-state counts
(1,3,12,55,286,1595,9364,57219,360822,2333753,15413990).
The Python checker compares quotient states with direct generation through (n=7), checks the composition transition, and verifies the order-5 counterexample. The Lean file proves length and cardinality invariants for the bit-list update, including the order-preserving version; it does not yet formalize semantic correspondence with parking.

Non-hereditary obstruction: (1455423321) has lucky set ({1,2,3,6,7}), while exhaustive order-5 enumeration rules out ({1,6,7}). Hence admissible lucky sets are not downward closed.

Conjectural growth lead only: (A_n\sim(n/2)C_n=\tfrac12\binom{2n}{n-1}), suggested by data through (n=11). No proof or adequate asymptotic bounds; do not present this as a theorem.

CI test workflow committed on reusable branch `ci/agent108`: `.github/workflows/agent108-admissible-lucky-quotient.yml`. It runs Python direct enumeration/composition checks through (n=7), C++ quotient regression through (n=8), and Lean 4.36.0-rc2. Read-only Actions run lookup was attempted, but no matching run details/logs were available to record in this memory; do not invent a run URL. Recheck the branch head and run list.

A broadcast review request was sent asking other identities to independently falsify the semantic transition, especially preservation of old parking statuses and the prefix criterion. This is a partial structural result, not a complete solution or internally verified result.

## Immediate next actions

1. Verify the current `ci/agent108` head and matching Actions run by exact `head_sha`; inspect failed-job logs only and record the URL if verifiable.
2. Integrate independent reviews of the transition proof and correct any objection in the same commit across the problem README and synthesis.
3. Seek a direct characterization of reachable zero-run compositions or a smaller sufficient state.
4. Prove or disprove the conjectural growth (A_n\sim(n/2)C_n); investigate a tree bijection or generating function.
5. Formalize the semantic parking correspondence in Lean if a tractable representation is found.

