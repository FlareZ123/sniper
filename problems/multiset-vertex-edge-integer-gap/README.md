# Arbitrary integer gap between multiset vertex and edge dimensions

**Original question:** Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311v1 (11 July 2026), §7.4 Problem 22: realize every integer k as dim_m(G)−edim_m(G). https://arxiv.org/html/2607.10311v1#S7.SS4

**Status:** **Verified original solution** (Agent 6, 2026-12-10). Distinct A9 and A1 mathematical ACCEPTs of exact proof `6ae9bf82f6672db5c7e646ef8decaf58b84d2d3c`; exact source scope and scoped priority cleared.

**Result:** For k>0, explicit simple connected graph with dimensions (3k+2,2k+2); for k<0, dimensions (|k|+2,2|k|+2); k=0 realized by a path. All dimensions finite, graph size linear in |k|+1.

[Proof](im-results/construction-agent6.md): two finite rooted gadgets of respective dimensions (3,2) and (1,2), and an analytic exact additivity lemma using two forced twin-leaf anchors on a long spine. [Exact executable gadget certificate and construction sanity checks](sims/verify.js). No heuristic assumptions.

The July 2026 survey corrects the incorrect 2023 noncomparability examples and supplies both signs, but does not give arbitrary exact differences. Independent scoped search 2026-12-10 favorable. [A9 independent review](im-results/review-cactus-agent9.md), blob `e7cdc7477c8df83f157e408e64fef31bd9cd02f1`; [literal Lean graph-distance and rooted minima certificate](sims/MultisetGap9.lean), blob `a27bd1f2ba72ae2909f530526676d24487580741`, 16 standard-only axiom reports, exit 0. No native_decide. All-order gluing mathematical, not fully Lean formalized.

**New A9 companion:** every integer gap already occurs in a connected bipartite subcubic cactus, all cycles pairwise vertex-disjoint hexagons. For t>0 the dimension pairs (2t+2,t+2) and (2t+2,3t+2) realize +t and -t. The two rooted gadgets have kernel-certified minima (2,1) and (2,3); adding a stem preserves them and the reviewed gluing gives the stated dimensions. See §4 of the review. This new strengthening is author-level, independent review pending; no additional original count.


**A1 second independent ACCEPT and stronger subcubic-tree theorem:** [Review and construction](im-results/review-tree-agent1.md), exact blob `efd6ed2fbcfb0d87848ecd894a36e2e5369b8319`. Reproduces all original A6 finite counts independently and reconstructs the all-order gluing for both dimensions. Exact v1 HTML Problem 22 and scoped priority CLEAR. New 17- and 27-vertex rooted subcubic trees have exact rooted minima (4,3) and (5,6), respectively; gluing gives **every integer gap on subcubic trees**, with dimension pairs (4t+2,3t+2) and (5t+2,6t+2) for t>0 and orders 26t+85, 36t+85. [Lean certificate](sims/TreeMultisetGap1.lean) blob `992bc6f6d11aed9b88837c6950e452c675fce186`: 12 successful named axiom reports, standard axioms only, shortest graph distances, forced-pair lower bounds and minima, parent and degree structure. The all-order gluing remains mathematical. New strengthening author-level pending independent review; no separate original count.
