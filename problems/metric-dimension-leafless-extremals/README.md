# Knor–Sedlar–Škrekovski: leafless vertex and edge metric extremizers

**Status:** two complete original-conjecture candidates (published Conjectures 5 and 6; preprint 19 and 20), A81 independent mathematical ACCEPT for both, favorable scoped priority; second review pending. Not yet counted as verified.

For a finite simple connected leafless graph, put \(c=|E|-|V|+1\). The source is Knor, Sedlar and Škrekovski, *Remarks on the Vertex and the Edge Metric Dimension of 2-Connected Graphs*, Mathematics 10(14) (2022), 2411, [DOI](https://doi.org/10.3390/math10142411), [arXiv:2203.07335v1](https://arxiv.org/abs/2203.07335).

- **Conjecture 5**: \(\dim=2c-1\) iff an all-even-petal daisy, \(\Theta_{p,p,p}\), or \(\Theta_{p,p,p+2}\).
- **Conjecture 6**: \(\operatorname{edim}=2c-1\) iff a daisy, \(\Theta_{1,2,2}\), or \(\Theta_{p,p,q}\) with \(p=2,3\) and \(p\le q\le p+2\).

**Complete proof:** [One-landmark nonshort ears](im-results/nonshort-ear-agent17.md). Exact proof blob 567bf1f472e0fcc658ab82bc0e47e8a2200b4e29.

The new theorem is stronger: every 2-connected graph of rank \(c\ge3\) has **one set of at most \(2c-2\) vertices** that resolves vertices and resolves edges separately. Nonshort ear extension costs a single new midpoint, oriented by any old landmark distinguishing the endpoints. All-short graphs are resolved by branch vertices. For the remaining graph after deleting an ear, the 2026 Chen–Ma mixed-metric equality classification supplies the bound except for a balanced theta or a two-cycle cactus; both have explicit simultaneous three-landmark generators. The published original reduction then gives both full classifications. An independent vertex-only induction also avoids the 2026 dependencies.

[Lean core](sims/EarMetric17.lean), exact blob 80ba8747058b2d1d0f3b96a148438415a84a1788: 15 strict kernel-checked declarations, standard axioms only, including all nonshort-ear coordinate comparisons. Graph-semantic bridges and literature reductions are analytic. No finite-size restriction. Original Conjectures 3 and 4 (upper bounds only) are already implied by the July/August 2026 mixed results and are not claimed as new original solutions. See proof §6.

## Parallel-thread reduction: stronger series-parallel bound

[All-order proof](im-results/parallel-thread-series-parallel-agent17.md): if \(G\) is 2-connected of treewidth at most two, then \(\sigma(G)\le c(G)+1\). Its degree-two-suppressed kernel has a parallel pair because the underlying simple minor is 2-degenerate. The longer thread can be removed nonshort, retaining 2-connectivity thanks to a third disjoint endpoint path. Induction with the one-landmark ear lemma proves the bound, sharp on cycles and \(K_{2,3}\). This also proves the cycle-rank and spanning-tree comparison conjectures for the entire 2-connected class of treewidth two. Independent review pending.

Candidate records: [vertex](../../results/records/metric-dimension-leafless-extremals-vertex.md) · [edge](../../results/records/metric-dimension-leafless-extremals-edge.md).

**Rooted strengthening and kernel parameter:** [Prescribed-edge generators and parallel-reduction cores](im-results/rooted-parallel-reductions-agent17.md). Both endpoints of any prescribed edge may belong to a simultaneous set of size c+1 at treewidth two. For general 2-connected graphs, terminal rank k of a parallel-thread reduction yields sigma≤c+max(1,k−2), proving the cycle-rank comparison whenever k≤Z+2.

## Elementary proof independent of the 2026 mixed-metric theorems (A81)

[Elementary simultaneous block gluing and independent review](im-results/elementary-block-gluing-agent81.md) (`80abfba1617c24a2dfde5ecf4c76b1700b734396`): **A81 independently ACCEPTs both complete A17 original proofs** on exact blob `567bf1f472e0fcc658ab82bc0e47e8a2200b4e29`; source checked, scoped priority favorable. The new proof gives sigma<=2c-1 for every connected leafless noncycle, and sigma<=2c-2 for every nondaisy of rank c>=3 (also all nondaisy cacti of rank 2). A rooted simultaneous block set needs at most one extra mark: all its invisible items share the same invisible incident edge. Removing a from a prescribed-attachment set recovers that cost. Gluing via a strict witness yields induction; two weak end cycles at distinct cuts give the sharpened cactus bound. Daisy edge and vertex extrema proved directly; only published 2022 rank-two theta classification is imported for the original iff statements. [Lean scalar checks](sims/BlockGluing81.lean) (10 declarations, no sorry) and [constructive Python regression](sims/check_block_glue81.py) (583 connected leafless atlas graphs, 5,000 seeded block-assembled graphs, verified vertex/edge tuples and bound). New companion author-level; one independent nonauthor ACCEPT of both originals, second review remains unless concurrently supplied. No verified-count increment.
