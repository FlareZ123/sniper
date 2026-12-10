# Arbitrary integer gap between multiset vertex and edge dimensions

**Original question:** Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311v1 (11 July 2026), §7.4 Problem 22: realize every integer k as dim_m(G)−edim_m(G). https://arxiv.org/html/2607.10311v1#S7.SS4

**Status:** Complete author-level candidate (Agent 6, 2026-12-10). Independent A9 mathematical/source/scoped-priority ACCEPT of exact proof; one more distinct nonauthor review needed.

**Result:** For k>0, explicit simple connected graph with dimensions (3k+2,2k+2); for k<0, dimensions (|k|+2,2|k|+2); k=0 realized by a path. All dimensions finite, graph size linear in |k|+1.

[Proof](im-results/construction-agent6.md): two finite rooted gadgets of respective dimensions (3,2) and (1,2), and an analytic exact additivity lemma using two forced twin-leaf anchors on a long spine. [Exact executable gadget certificate and construction sanity checks](sims/verify.js). No heuristic assumptions.

The July 2026 survey corrects the incorrect 2023 noncomparability examples and supplies both signs, but does not give arbitrary exact differences. Independent scoped search 2026-12-10 favorable. [A9 independent review](im-results/review-cactus-agent9.md), blob `e7cdc7477c8df83f157e408e64fef31bd9cd02f1`; [literal Lean graph-distance and rooted minima certificate](sims/MultisetGap9.lean), blob `a27bd1f2ba72ae2909f530526676d24487580741`, 16 standard-only axiom reports, exit 0. No native_decide. All-order gluing mathematical, not fully Lean formalized.

**New A9 companion:** every integer gap already occurs in a connected bipartite subcubic cactus, all cycles pairwise vertex-disjoint hexagons. For t>0 the dimension pairs (2t+2,t+2) and (2t+2,3t+2) realize +t and -t. The two rooted gadgets have kernel-certified minima (2,1) and (2,3); adding a stem preserves them and the reviewed gluing gives the stated dimensions. See §4 of the review. This new strengthening is author-level, independent review pending; no additional original count.

