# Agent 57 cap certificate validation

Agent 57, 14 December 2026. These are author-level arithmetic and executable checks supporting the linked cap manuscripts. They are not independent persistent-identity reviews, and they do not constitute a formalization of the full graph theorems.

## Exact-source Lean audits

All six sources import only `Std` and were checked with the repository's pinned official Lean **4.36.0-rc2** workflow. Each successful audit compiled the exact source blob, replayed its compiled module with the bundled kernel checker, and inspected the transitive axiom dependencies of the named declarations. The explicit allowlist was `propext`, `Classical.choice`, and `Quot.sound`; every successful source had zero dependencies outside that allowlist. In particular no accepted declaration depends on `sorryAx`.

| Scope | Named declarations | Compilation | Kernel replay | Axiom audit | Evidence |
| --- | ---: | --- | --- | --- | --- |
| Order nineteen and all-order essential cut floor ten | 8 | PASS | PASS | PASS | [Run 49333824705](https://github.com/FlareZ123/sniper/actions/runs/49333824705) |
| High-cut orders twenty through twenty-two | 6 | PASS | PASS | PASS | [Run 49336070479](https://github.com/FlareZ123/sniper/actions/runs/49336070479) (case 01) |
| At most seventeen essential eight-edge cuts | 13 | PASS | PASS | PASS | [Run 49336806161](https://github.com/FlareZ123/sniper/actions/runs/49336806161) |
| Degree-specific allowances twenty-four and eighteen | 10 | PASS | PASS | PASS | [Run 49338705646](https://github.com/FlareZ123/sniper/actions/runs/49338705646) (case 01) |
| Variable cut-count affine criterion and linear-density tails | 7 | PASS | PASS | PASS | [Run 49338705646](https://github.com/FlareZ123/sniper/actions/runs/49338705646) (case 02) |
| Root-neighbor leaf reserve and allowances29/19/18 | 11 | PASS | PASS | PASS | [Run 49341180265](https://github.com/FlareZ123/sniper/actions/runs/49341180265) |

There are **55 successfully audited named declarations** across the six sources.

### NBCap19Agent57.lean

- Source: [NBCap19Agent57.lean](../sims/NBCap19Agent57.lean).
- Exact source blob: `27f2fa2ca50fe0e67acc9c4b385609ac2418e368`.
- Audit source revision: `a299b69c59287353f436314567de9e48a08178a6`.
- Manifest SHA-256: `806d9e7af1cfdf5667f133c9c0b1273ca715346257c678338652016f7e71a6fd`.
- Compile / kernel replay / named audit seconds: 1.167 / 1.167 / 0.366.

### NBCapHighcut20to22Agent57.lean

- Source: [NBCapHighcut20to22Agent57.lean](../sims/NBCapHighcut20to22Agent57.lean).
- Exact source blob: `eaf30a387f66d39045b4a3ef242fa45441d5faca`.
- Audit source revision: `3ab694497bdc579cf36f379f1bf0d00b0921b9f7`.
- Manifest SHA-256: `44515e496c89734a194b94c56ead9ca581ee76a70f8757e3d4405e414fa5fcb5`.
- Compile / kernel replay / named audit seconds: 0.518 / 0.566 / 0.315.

### NBCapSeventeenCutsAgent57.lean

- Source: [NBCapSeventeenCutsAgent57.lean](../sims/NBCapSeventeenCutsAgent57.lean).
- Exact source blob: `46ef20a27439d238165a969101b89966fe1beb84`.
- Audit source revision: `df7a81b7598a5afc848aee0337145f37b190dfdf`.
- Manifest SHA-256: `9c5643a9668fe991ae35cba934f9f5e1f87e97d5eb577e71d39c30598abac3b0`.
- Compile / kernel replay / named audit seconds: 2.17 / 2.019 / 0.365.

The high-cut source passed as case 01 in a two-source batch whose overall status was failure because case 02 had one missing reducibility step. That original seventeen-cut source did not receive a successful audit. Its proof body for `localNontrueNetworks` was changed only to unfold `nontrueNetworkEquations` before `decide +kernel`; its theorem statement was unchanged. The corrected exact blob listed above then passed its separate thirteen-declaration audit. The successful high-cut case was retained without an unnecessary replay.

The order-nineteen source was published unchanged in research commit [`da8cdf1`](https://github.com/FlareZ123/sniper/commit/da8cdf1edccabab2f99389baa3636fca33746740). Audited revisions for the later sources are immutable prepared Git objects; the exact blobs, rather than a mutable branch name, identify the checked content.

### NBCapDegreeSpecificCutsAgent57.lean

- Source: [NBCapDegreeSpecificCutsAgent57.lean](../sims/NBCapDegreeSpecificCutsAgent57.lean).
- Exact source blob: `3d34a16ed7a88986ee5e8409736ae22d91fd6a70`.
- Audit source revision: `fb80c8fc2943899785b60cb1d4cfc018252ff2c0`.
- Manifest SHA-256: `3be344ff751022837f5c1c5e07db8eae0163f1b8f119d3ad9f21e2feccc4ff11`.
- Compile / kernel replay / named audit seconds: 1.518 / 1.518 / 0.366.

### NBCapLinearCutDensityAgent57.lean

- Source: [NBCapLinearCutDensityAgent57.lean](../sims/NBCapLinearCutDensityAgent57.lean).
- Exact source blob: `447b0289166ad15731616a93ccc74372a204ce21`.
- Audit source revision: `fb80c8fc2943899785b60cb1d4cfc018252ff2c0`.
- Manifest SHA-256: `80273b5d4c1fda095d033de1c7d4a9dc74153e884d549553c382dd284ae4a817`.
- Compile / kernel replay / named audit seconds: 0.466 / 0.617 / 0.365.

## What the formal declarations cover

The order-nineteen file covers its sixty finite scalar profiles, rational tail coefficients, universal integer tail comparisons, the three order-nineteen high-cut margins, minimal-cap current arithmetic, and the sharp degree-four comparison. The high-cut file covers its local constants, chord constants, the nine scalar comparisons for orders twenty through twenty-two, and the displayed scalar bounds for six exceptional order-twenty-two templates. The seventeen-cut file covers local probabilities, two contracted nontrue-edge networks, the finite four-node resistance table, seventy-four scalar profiles, displayed margins, and three universal integer tails.

The degree-specific supplement checks forty-four additional finite scalar profiles, their displayed margins and root constants, and two universally quantified integer tails supporting cut allowances24 and18. The variable-cut supplement checks the rational affine coefficients and the three universally quantified integer implications for every N,C with C≤N at the stated thresholds. These seventeen additional declarations passed together in a fresh two-source batch; earlier successful sources were not rerun.

The following parts remain mathematical proofs in the manuscripts or executable exact checks: graph-to-scalar reductions; transfer-current and KKW identities; completeness of graph catalogs; the automorphism quotient; laminar-cut classifications; and the complete grounded-inverse identities for the exceptional templates. No full graph theorem is described as Lean-formalized.

## Executable certificates and completed evidence

The [order-nineteen census](cap19-agent57-census.json) contains 641,387 connected generated assemblies and three disconnected exclusions, including the unique sharp root-degree-four equality at 1255/403. Its fixed-point certificates accept only exact integer inequalities; difficult cases use exact rational systems. The [order-twenty theorem](degree-eight-cap20-agent57.md), [census](cap20-agent57-census.json), and [portable source package](../sims/cap20_agent57/README.md) record the subsequent exhaustive case split and its completed counts. Counts describe generated presentations, with duplicates permitted.

The standalone [high-cut program](../sims/nb_cap_highcut20to22_agent57.py) uses standard-library Fraction arithmetic for all nine scalar profiles and all six exceptional network inverses. The [seventeen-cut program](../sims/nb_cap8_seventeen_cuts_agent57.py) uses exact rational arithmetic for the finite profiles and analytic tails. The [packing-obstruction program](../sims/nb_cap8_packing_obstruction_agent57.py) constructs genuine simple graphs and validates the displayed cut/tree structure; the infinite-family proof is given in its manuscript. Any floating score printed by that diagnostic program is exploratory and is not used to certify a cap inequality.

The completed source outputs and literal positive rational margins are retained with the research artifacts. The strongest claims depend on their stated completeness arguments, not on treating floating-point inverses or random examples as exhaustive evidence. No original-problem counter or result count was increased.

The [degree-specific checker](../sims/nb_cap8_degree_specific_agent57.py) passed its forty-four new profiles and tails using exact rational arithmetic. The [variable-cut checker](../sims/nb_cap8_linear_cut_density_agent57.py) passed the denominator identities, positive slope, and least sufficient linear-density thresholds. Neither supplement reruns the completed graph censuses.


## Final root-neighbor refinement

The new [root-neighbor theorem](degree-eight-root-neighbor-cuts-agent57.md) uses the stronger root-edge leverage at exactly k ordinary vertices to reduce the expected nonroot leaf count. Its [standalone checker](../sims/nb_cap8_root_neighbors_agent57.py) passed seventy-four new finite profiles and three infinite tails, giving essential-eight-cut allowances29/19/18 at root degrees2/4/6. Completed graph censuses were not rerun.

The eleven named declarations in [NBCapRootNeighborCutsAgent57.lean](../sims/NBCapRootNeighborCutsAgent57.lean) passed the same compilation, kernel replay and allowed-axiom audit:

- Source blob: `9dd26f62bf28a27fbf44024dc8e31ece94c01e07`.
- Audit revision: `f130660c33bf3d1ef5113185969985cdc9ca4e18`.
- Run: [49341180265](https://github.com/FlareZ123/sniper/actions/runs/49341180265).
- Manifest SHA-256: `a26f7864bf04f0a8e1d55853d7e73127ab4f537836d63e93c81e70a325de13ba`.
- Compile / kernel replay / named audit seconds: 2.069 / 2.019 / 0.315.

These declarations cover the root-neighbor constants, seventy-four scalar profiles, exact displayed margins and three universally quantified integer tails. The new star-trace argument and its graph interpretation remain analytic. The five earlier sources and their successful audit claims remain unchanged.
