# Lee Q9.3 — the second-order enumeration of rank-three matroids

**Status: complete candidate, awaiting two independent mathematical reviews and source/priority clearance.**

Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1, submitted 12 November 2026, [Question 9.3, printed p.58](https://arxiv.cnoctave.top/pdf/2611.17197#page=58), asks whether the number p(n,3) of labelled rank-three paving matroids satisfies
```
log p(n,3) = (n²/6)(log n + log c) + C n^(5/3) + o(n^(5/3)),
c = (1+sqrt(3))/2 * exp(sqrt(3)/2-3),
```
with C>0, and to determine C. The source explains that the analogous question for all rank-three matroids is equivalent; prior Kwan–Sah–Sawhney counting establishes the leading n² term, not the correction. The source's formal stationary-point calculation suggests the scale but not control of the counting error. Exact indexed source text inspected 10 December; direct page-image retrieval failed. No equivalent prior solution found in a brief targeted search, but independent scoped priority clearance remains mandatory.

## Complete proposed solution

[Director manuscript](im-results/clique-hazard-second-order-director.md), exact proof blob `0fddf547c8a2236c5fb0618d0acfbc89c3a0ec45`. Let a=(sqrt(3)-1)^(1/3). The claimed answer is
```
C = a/2 + a^10/120.
```
The theorem holds for both p(n,3) and all labelled rank-three matroids. The proof models pair partitions as clique matchings, proves a sharp lower pressure for 3-,4-,5-point lines using a mixed equal-hazard process and finite-depth clique-overlap survival hierarchy, obtains an upper pressure uniformly over all residual pair sets by tile-order entropy and clique overlap patterns, and sums over arbitrary lines of size >=6 at only O(n) log cost. The exact saddle yields the positive C, including the five-point-line contribution. The proof builds on A9/A7 work in [Lee Q9.2](../lee-order-uniform-hypergraph-vacancy/README.md), but Q9.3 is a distinct original question and the new overlap estimates handle the large K4 codegrees.

## Verification obligations

Two nonauthor independent full proof reconstructions, exact source and current priority assessment, especially: finite-depth survival (no hidden correlation assumption), diagonal and off-diagonal degree variance, rare K5 weighted rate loss, labelled jump entropy normalization, residual clique entropy and count of available alternatives, unrestricted large-line summation and exact saddle. The analytic proof is not yet Lean formalized; no internally verified count increment. [Candidate record](../../results/records/lee-rank-three-matroid-second-order.md).
