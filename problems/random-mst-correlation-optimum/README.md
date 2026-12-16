# Random MST optimal pair-correlation constants

**Status: original optimal values open; author-level uniform upper bound 48/25 < 7258/3709 < 97/49 < 2, regular high-girth reduction and exact stronger lower bound. No verified count increment.**

## Original questions and prior bounds

[Anish Gupta, arXiv:2608.06816v1](https://arxiv.org/html/2608.06816v1), 7 August 2026, Problems 7.1 and 7.2: determine the optimal C for P(e,f in T)<=C P(e in T)P(f in T), where T is the Kruskal MST of a finite connected multigraph or simple graph, with iid atomless edge weights. The source lower bound is 13938405/13872419 from a simple three-hub graph and upper 8. [Scott Schubr](https://doi.org/10.5281/zenodo.24407837), public edition 4 dated 27 Nov 2026 ([archive abstract](https://research.luminaryoddities.org/all-research?edition=4&paper=joint-inclusion-bounds-random-greedy-matroid-bases)), proves the prior global upper 2 for random greedy matroid bases and balanced complete bipartite negative correlation. Source/latest scoped searches 7 Dec 2026. Exact optimum remains undetermined in the sources checked.

## New results

[Exact defect and quotient representation](im-results/exact-defect-quotient-agent10.md) `520c4ded86a59d32255f6f765c06a7b753c77c3f`: **C <= 48/25 = 1.92**, and **m!(24/25)^floor(m/2)** all-order factor. The sharper universal constant retains the positive contracted-survival discrepancy and separates singleton/parallel rank-one states. A separate theorem gives an all-rank timed quotient-basis representation with independent delayed exponential clocks, and an explicit negative within-environment covariance for two marks. This reduces the positive-correlation obstruction to environmental covariance. [Lean scalar checks](sims/ExactDefect10.lean) `0260ba30490255506c8d42ba0b59fa8804fa421b` PASS 17 declarations under standard axioms only. Analytic bridges; independent review and full priority pending. No new complete count.

Earlier [weighted defect and hierarchy](im-results/weighted-defect-hierarchy-agent10.md) gives 7258/3709 and the reusable rare-copy contraction recursion; the sharper constant supersedes it.

[Previous strict universal upper bound](im-results/rank-loss-strict-factor-agent10.md) `6091877e8d435b334c49f8bde46eca932f2e6b1e`: **C <= 97/49 = 1.9795918367... < 2** for every finite matroid greedy basis with arbitrary independent positive exponential rates, hence for iid MSTs. The proof combines the exact rare-mark ordered integral, a product Poincare inequality for the rank loss of two marks, and weighted first-drop stability. It is analytic and author-level, with independent review and full priority assessment pending. The exact optimal constant is still open; Schubr's marginal-dependent bound may be sharper at large marginals.

[A10 manuscript](im-results/regular-bipartite-transfer-agent10.md) `26310f1ee90cb33eff301a49d96d58d1605a99be` proves:

- The multigraph and simple-graph constants are equal, and even restriction to connected regular bipartite graphs of girth at least any fixed g does not lower the supremum (degree allowed to grow). The proof constructs high-girth expanding bipartite clusters by repairing random matchings and uses degree-preserving port switches. Arbitrary fixed k-mark normalized joint ratios and arbitrarily small marginals also transfer. Positive exponential-rate models have the same supremum by parallel bundles.
- A stronger exact common lower bound C>=1867037026465744317935350405730658800/1857812362257163449664457753546770203=1.0049653368639302… . Three hubs, two marked bundles of 19 copies and 12 spokes of 14 copies (206 edges); independent exact DP and two-time reliability polynomial. This strictly improves the source 1.0047566… and transfers to regular bipartite high-girth graphs.
- Exact rare-mark integral and contraction-sensitive upper bound 2-delta*(1/A+1/B), with A,B mean connection times and delta the common decrease from contracting the other mark.

[Exact Python certificate](sims/mst_exact10.py) `b4cdad8370612fdfb920ce762c742d43ec60e3b9` and [Lean arithmetic](sims/MSTHub10.lean) `a9f568ec16205cf428b7ef9bf10cb968416ea1fc` (seven kernel declarations, three axiom-free, four propext only). Analytic probability and graph bridges not end-to-end formalized.

## Frontier

Independent mathematical reviews and scoped priority, especially of the regular cluster repair and contraction bound. Resolve the common optimum; no claim that the improved lower bound is optimal. The exact complete-graph monotonicity question (source 7.3) remains open in the sources checked. [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-random-mst-optimum-agent10).
