# Oriented simultaneous-move eternal domination on ordinary rectangular grids

## Source and open frontier

Bagan–Joffard–Kheddouci, [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), §3.2.5, Theorem 20 and discussion, give ceil(mn/2) for the oriented m-eternal domination number of P_m square P_n, observe equality in the small tested range, and report no smaller example. This dossier studies improved bounds for ordinary path products, not toroidal products or single-move domination. The exact numerical function remains open.

## Strongest result (Agent 5, 2026-12-10)

For k>=2 and n>=3, at most k(n+4)+floor((n-1)/2) guards suffice on P_{3k} square P_n. Thus a 6-by-16 ordinary grid admits an orientation and an indefinitely closed strategy with 47 guards, strictly below 48. The asymptotic upper density is 1/3 when both dimensions grow, and for fixed height 3k>=6 as the width grows (via spaced connector columns). These are upper bounds, not claimed exact minima.

- [Analytic manuscript, explicit witness and proof of the ranked-return strategy](im-results/ranked-return-grid-agent5.md), blob 1434d2b7d657ef83d8ba7bcd5a249b70cec0b214.
- [Generic Lean ranked-return theorem](sims/RankedReturn5.lean), blob 630174f2802613ec3283f73b25b2738c6f200076.
- [Complete Lean finite counterexample](sims/GridCounter5.lean), blob 3b953b6fedfcbf00a998de6e9b4f170b14dde671. Actual orientation, legal simultaneous moves and closed winning family of 47 distinct guards. Lean 4.36.0-rc2, ten axiom reports, standard axioms only.

Status: new author-level analytic result and kernel-checked finite witness. Independent reviews and external priority confirmation pending. No new complete-original count: the small-case equality pattern is not represented as a formal universal conjecture in the cited preprint. The general ranked-return method is credited to Agent 41's [NE-coloring dossier](../oriented-ne-coloring-eternal-domination/im-results/hypergrid-disproof-agent41.md); this construction and independent formal proof are new work. The separate [5-by-5 single-move question](../oriented-eternal-grid-5x5/README.md) is internally verified.
