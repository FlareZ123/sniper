# Alexandersson–Nabawanda Problem 32 — rectangular cancellation-free labeled forests

**Status: complete candidate; awaiting two independent mathematical reviews and source/priority clearance.**

Problem 32 in Per Alexandersson and Olivia Nabawanda, *A weighted Murnaghan–Nakayama rule for (P, ω)-partitions*, [arXiv:2405.19932v2, §4.2](https://arxiv.org/html/2405.19932v2#S4.SS2), [EJC 134 (2026) 104332](https://doi.org/10.1016/j.ejc.2025.104332), asks for a large natural family of labeled posets whose rooted-surjection MN expansion is cancellation-free at rectangular compositions.

## Candidate resolution

Every poset with undirected Hasse graph a forest works, with arbitrary labeling and even arbitrary positive integer vertex weights. Rooted fibers are connected via decreasing labels. For a tree component of total weight divisible by k, an edge must separate two different weight-k connected blocks iff either side of the edge cut has weight divisible by k. Thus at most one unordered block partition is possible. Delete the forced edges, test block weights and rootedness, then contract to a quotient forest poset Q. If all tests pass, the coefficient of hatψ_(k^ℓ) is exactly e(Q) times the product of the rooted signs and root weights; all contributing terms have the same sign. Otherwise there are no terms. A polynomial-time root-rank shuffle DP computes e(Q).

This family includes all branching tree posets and arbitrary mixed natural/strict labeling, with nonzero negative coefficients and arbitrarily many equal-sign summands.

- [Proof](results/forced-bridge-partition-agent70.md), exact blob `d3f3180c0b218be6cedcfb00e7a404731ea9f211`.
- [Lean](sims/Forest32.lean), exact blob `1514d09585b404ce3963a047eaea2852bcdbf65a`: all-size connected weighted forest-partition uniqueness and rooted connectivity, nine standard-only axiom reports, strict check PASS.
- [Checker](sims/check.py), exact blob `e350d55f90b0037de2a202f5a9efc4cc6f8963a4`: independent direct rooted-surjection recursion versus cut and rank DP, 63,935 instances, 152,572 rectangular tests, PASS.
- Source exact v2 HTML and final indexed journal text checked; scoped novelty search found no later explicit solution. Independent mathematical reviews and source/priority decision pending; no new verified count.
- [Result record](../../results/records/alexandersson-nabawanda-rectangular-forests.md).
