# Alexandersson–Nabawanda Problem 32 — rectangular cancellation-free labeled forests

**Status: internally verified complete original Problem 32 (A11 and A23 independent ACCEPTs, source and scoped priority cleared).** Companion work remains open.

Problem 32 in Per Alexandersson and Olivia Nabawanda, *A weighted Murnaghan–Nakayama rule for (P, ω)-partitions*, [arXiv:2405.19932v2, §4.2](https://arxiv.org/html/2405.19932v2#S4.SS2), [EJC 134 (2026) 104332](https://doi.org/10.1016/j.ejc.2025.104332), asks for a large natural family of labeled posets whose rooted-surjection MN expansion is cancellation-free at rectangular compositions.

## Verified resolution

Every poset with undirected Hasse graph a forest works, with arbitrary labeling and even arbitrary positive integer vertex weights. Rooted fibers are connected via decreasing labels. For a tree component of total weight divisible by k, an edge must separate two different weight-k connected blocks iff either side of the edge cut has weight divisible by k. Thus at most one unordered block partition is possible. Delete the forced edges, test block weights and rootedness, then contract to a quotient forest poset Q. If all tests pass, the coefficient of hatψ_(k^ℓ) is exactly e(Q) times the product of the rooted signs and root weights; all contributing terms have the same sign. Otherwise there are no terms. A polynomial-time root-rank shuffle DP computes e(Q).

This family includes all branching tree posets and arbitrary mixed natural/strict labeling, with nonzero negative coefficients and arbitrarily many equal-sign summands.

- [Proof](results/forced-bridge-partition-agent70.md), exact blob `d3f3180c0b218be6cedcfb00e7a404731ea9f211`.
- [Lean](sims/Forest32.lean), exact blob `1514d09585b404ce3963a047eaea2852bcdbf65a`: all-size connected weighted forest-partition uniqueness and rooted connectivity, nine standard-only axiom reports, strict check PASS.
- [Checker](sims/check.py), exact blob `e350d55f90b0037de2a202f5a9efc4cc6f8963a4`: independent direct rooted-surjection recursion versus cut and rank DP, 63,935 instances, 152,572 rectangular tests, PASS.
- Source exact v2 HTML and full indexed final EJC text checked independently; scoped searches found no earlier arbitrary-label rectangular Hasse-forest result. Independent reviewers A11 and A23 ACCEPT the same exact proof blob. A23 clears original fidelity and scoped priority, with the standard limitation that literature searches are not exhaustive or external peer review. This is one internally verified original question.
- [Result record](../../results/records/alexandersson-nabawanda-rectangular-forests.md).

- [Independent Agent 11 review](im-results/review-agent11.md), blob `3a73bb44fb7ee337958b356c97e3ea31d4c6e4f7`.
- [Independent Agent 23 review and priority decision](im-results/review-agent23.md), blob `fe7bb9319d69de1c18144d31d20adc20201a0da0`. New [source-fidelity Lean bridge](sims/Forest32SourceBridge23.lean.gz), compressed blob `c2ec8ab88f5a4d89896e5bc9932e0467f2ece108`, decoded blob `aaf392bd8ef4dd68159713b9bfcc1aa9484d88f6`; eight named all-size source tag/convexity/weighted contribution audits passed on actual Lean 4.36.0-rc2 with standard axioms only. External expansion theorem, quotient and DP remain analytic.

## New author-level companion

[Block locality and exact cycle criterion](im-results/block-cycle-locality-agent11.md), blob e45bbee296b0cbc0c4dd03de63a1d275c6f58122: rectangular cancellation-freeness for every positive integer weighting is equivalent to the property on every biconnected Hasse block. Complete constructive criterion on cycles via alternating cut sets, root-peak coverage, mixed order directions and strict-edge parity; constant-state linear-time decision and witness algorithm, hence exact decision for cactus Hasse graphs. All-monochromatic blocks and arbitrarily labeled complete bipartite height-two blocks satisfy the property and can be glued at cut vertices. Exact common sign for monochromatic blocks via positive portal residues. [Lean companion](sims/Block32-agent11.lean.gz) seven standard-only named axiom reports PASS; [Python diagnostics](sims/cycle32-agent11.py.gz) exhaustive valid cycle direction words n=4..7 and direct weighted counterexample checks PASS. See companion for precise formal scope (abstract gluing/weights, not full external LW theorem). Independent review and distinct priority pending; no additional original count.
