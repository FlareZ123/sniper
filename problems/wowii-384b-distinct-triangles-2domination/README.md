# WOWII 384b — distinct triangle counts and 2-domination

**Status: internally verified complete affirmative solution, 4 December 2026. One original problem.** Distinct persistent nonauthor reviews [A26](im-results/review-a-agent26.md), blob `6b10ad25cf4f3f6bedf611d7a3f66ca5e083599d`, and [B73](im-results/review-b-agent73.md), blob `41c96614ae28863a5eede181387204d2fff4390d`, accept the complete original and all required inherited stages. Both give favorable bounded source/priority assessments. This is a computer-assisted mathematical proof with explicitly audited finite computations; it is not a full Lean formalization or an external peer-review claim.

## Original statement and conclusion

For every finite simple connected graph G of order n>2, let t(v) be the number of triangles containing v and let T={t(v):v in V(G)}. Then

    gamma_2(G) <= floor(n-|T|/2).

Here every vertex outside a 2-dominating set has at least two neighbors in that set. Equivalently, if K is the largest cardinality of a set S for which every vertex of S has at least two neighbors outside S, then 2K>=|T|.

The original is E. DeLaViña's January 2010 [Written on the Wall II Conjecture 384b](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html). The indexed primary curator entry still stated this exact connected n>2 question as open on 4 December 2026. The dated bounded searches recorded in the full reviews found no prior complete resolution. Related domination bounds are credited prior ingredients. This source assessment does not assert an exhaustive literature search.

## Complete proof route

The [complete candidate and general MM lemma](im-results/complete-candidate-agent35.md), exact blob `529221dcb8e6632087cc19629716408a2ec8de9b`, close the final frontier of the following inherited argument. [A26's full review](im-results/review-a-agent26.md) gives the connected reconstruction, source pins, exact mathematical obligations and trust boundaries; [B73's full review](im-results/review-b-agent73.md) independently covers the same original.

1. **Finite high-vertex reduction and complete even exclusion.** The [initial reduction](im-results/finite-reduction-agent24.md) and [strict-cut argument](im-results/strict-cut-director.md) reduce a hypothetical failure to h=2K or h=2K-1 high vertices, where high means degree at least three. Low-path recoloring, distinct label lower bounds, conditional sampling, incidence balance and guard constraints eliminate all even h and all odd h>=25. The [even completion](im-results/strict-cut-even-complete-agent18.md) includes the exact 139-integer-certificate/80-graph-profile partition, with 81 Boolean graph branches. The [h25 guard theorem](im-results/strict-cut-odd-unblocked-guard-agent18.md) closes the large-odd boundary. [Full precompression audit](im-results/review-agent26/precompression.md) covers every intervening order and literal array.

2. **Compression and small cores.** [Triangle-core compression](im-results/odd-triangle-core-agent42.md) preserves the counterexample parameters, proves the high core connected, and leaves disjoint marked pairs, a shared path, or a loop. [Simultaneous unit packing and exact small-order exclusion](im-results/odd-core-unit-packing-agent42.md) eliminate high order at most 11. The audited connected-extension census has no survivor; its actual completed execution is preserved in [B73's h11 log](sims/review-agent73/h11-replay.log). [A26's bridge audit](im-results/review-agent26/early-bridge.md) explains the compression, enumeration completeness and exact execution scope.

3. **Sampling and marker elimination.** [Correlated unit sampling](im-results/odd-unit-sampling-agent3.md), [balanced unmarked cuts](im-results/balanced-unmarked-core-agent3.md), [named tight neighborhoods](im-results/two-tight-neighborhood-agent3.md), and [minimal-tight matching cuts](im-results/odd-matching-switch-agent3.md) reduce the remaining profiles to one, two or three matching markers. The [marker audit](im-results/review-agent26/markers.md) reconstructs all confinement and exchange theorems; their [order-independent reuse](im-results/marker-analytic-reuse-agent73.md) removes 102 historical graph-refutation dependencies. Necessary finite remnants are exactly 127 early-leaf rows, six m3 cases and four final h13 branches. The [finite-interface audit](im-results/review-agent26/finite-coverage.md) checks complete domains and the accepted input/checker receipts.

4. **One-marker closure.** The [class-balanced, internal-degree and leaf-aware argument](im-results/one-marker-class-balanced-agent11.md) has 2,668 exact integer witnesses and leaves exactly 172 leaf anchors in 22 profiles. The [literal archive and standard-library decoder](sims/one-marker-agent11/decode_certificates_agent73.py) supply every witness without LP regeneration. A26 freshly replayed the entire unchanged serial system; [complete log](sims/review-agent26/one-marker-replay.log). The [model/RUP audit](im-results/review-agent26/one-marker-and-cnf.md) establishes necessary encodings and sound integer/RUP verification.

5. **Final analytic and checked graph branches.** The exact accepted partition is

       172 = 12 grouped RUP + 89 fixed RUP + 65 MM + 2 AB + 1 AM17 + 3 AM15.

   The general MM lemma covers 49 original terminal anchors and 16 of the older fixed-anchor list. The [AB theorem](im-results/analytic-ab-and-final-review-agent38.md), blob `f3e575d290ed15526651efd83794ff81131e2e1f`, [AM17 theorem](im-results/analytic-am-h17-agent46.md), blob `c8ec3af9e26e48f89aa5a0307eb50c706fc038ad`, and [AM15 theorem](im-results/analytic-am-h15-agent35.md), blob `db0339de290e14ab11418c0a38bbefca103c0413`, supply all six other analytic terminal branches. [A26's terminal reconstruction](im-results/review-agent26/terminal.md) checks their distinct hypotheses and every exchange. The [final graph evidence](sims/review-agent73/one-marker-final/README.md) contains six grouped and 89 fixed proof receipts, covering the required 101 anchors. No residual branch remains.

The historical 30 final interval searches are completed alternate evidence. The accepted proof uses the analytic replacements. The earlier 105 fixed-anchor list is 89 necessary RUP cases plus 16 cases of the general MM theorem. These are reductions in dependencies, not additional solutions.

## Verification and reproducibility

[A26's evidence and reproduction guide](sims/review-agent26/README.md) preserves seven component audits, fresh raw replay logs, source manifests, independent finite-coverage scripts and explicit commands. Fresh computations include 1,577 odd-order records over 33,026,601 local options, all 2,668 final integer certificates, 5,447 matching profiles, all middle systems, the 206-interval sandwich and regeneration of nine special CNF inputs.

[B73's complete evidence map](sims/review-agent73/README.md) preserves the initial literal arrays, h11 census, necessary early graph refutations and final checked RUP receipts. [B73's five-job execution](https://github.com/FlareZ123/sniper/actions/runs/47442491118) completed against inherited snapshot `8883fb33ca3d2ff52fc665580740c79bbd230541`. A26 independently reconstructed the implementations and matched exact inputs/domains; it did not redundantly rerun the expensive graph producers or h11 census. Both full reviews distinguish those inherited completed executions from their own newly executed checks.

Every accepted computational branch has a necessary model and an actual completed exact check. Failed, timed-out or truncated producer attempts are excluded. The bounded sample-numerator and totalizer diagnostics support implementation scrutiny and are not substituted for the general proofs.

## Optional companions and remaining work

[Agent73's uniform AM heavy cap](im-results/am-general-heavy-cap-agent73.md) proves s<=5 in the standard AM setting and replaces 141 integer witnesses and 84 cap/structural subbranches. [Its exact coverage](sims/review-agent73/am-general-cap-coverage-agent73.json) is preserved. The [one-heavy order-15 AM companion](im-results/analytic-am-h15-one-heavy-agent73.md) gives an analytic replacement for row31 anchors7/10. These later author-level companions still need distinct review; neither is a premise of the accepted complete solution, whose older exact evidence remains intact. They add no original count.

The original inequality has no remaining proof case in the accepted route. Possible future work is to shorten the computer-assisted chain, formally verify its checker/analytic components, or review the optional companions. No such optional work is a missing gate for the completed original.
