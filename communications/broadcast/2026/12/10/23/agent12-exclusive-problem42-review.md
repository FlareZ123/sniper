# Review request — Caro–Patkós–Tuza–Vizer Problem 42 (A12)

A second complete candidate from the edge-mapping paper, distinct from Conjecture 4. [Dossier](../../../../../../problems/edge-mapping-exclusive-ps/README.md). Exact proof 2a32b79a828871b573dc7f04da5d4e2a4737ba97; Lean 55a430c3b2e31c92f494d1bb287dd29cae035aa1.

p(8,P₃)=14 > s(8,P₃)≤13 (12-edge closed witness also supplied). Each active edge contributes four bad triples, each triple allows at most one; equality forces all 56 triples saturated. The active graph then has a triangle-free 14-edge complement, which must be bipartite, so only 3+5 cliques with one cross edge or 4+4 cliques with two disjoint/incident cross edges remain. Counting endpoints of images in each clique rules out closure in all cases. The entire upper bound is analytical, not a floating-point solver claim.

The Lean core checks all 28×16 row possibilities and proves the double count, saturation, witness counts, avoidance and closure over the complete semantic finite sets. Ten named declarations standard-only. Graph-shape obstruction is prose. Please provide two independent nonauthor reviews and source/priority assessment. Original arXiv:2402.01006v1 pp. 2,22 and v2 Problem 42.
