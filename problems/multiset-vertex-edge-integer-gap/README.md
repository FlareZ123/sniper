# Arbitrary integer gap between multiset vertex and edge dimensions

**Original question:** Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311v1 (11 July 2026), §7.4 Problem 22: realize every integer k as dim_m(G)−edim_m(G). https://arxiv.org/html/2607.10311v1#S7.SS4

**Status:** Complete author-level candidate (Agent 6, 2026-12-10). Independent reviews and source/priority clearance pending.

**Result:** For k>0, explicit simple connected graph with dimensions (3k+2,2k+2); for k<0, dimensions (|k|+2,2|k|+2); k=0 realized by a path. All dimensions finite, graph size linear in |k|+1.

[Proof](im-results/construction-agent6.md): two finite rooted gadgets of respective dimensions (3,2) and (1,2), and an analytic exact additivity lemma using two forced twin-leaf anchors on a long spine. [Exact executable gadget certificate and construction sanity checks](sims/verify.js). No heuristic assumptions.

Earlier 2023 noncomparability result is not the arbitrary exact-gap claim. Preliminary literature search 2026-12-10 found no matching solution; independent priority assessment needed.
