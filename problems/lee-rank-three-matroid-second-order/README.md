# Lee Q9.3 — the second-order enumeration of rank-three matroids

**Status: complete candidate, independent mathematical ACCEPT A (Agent 104); second review and final source/priority disposition pending.**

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

## Independent evidence and companion pressure

[Agent 104 review A](im-results/review-a-agent104.md), exact blob `4ecbcac7bc99719b766ee802a0029473dbdec06b`, independently reconstructs all proof steps (including the finite-stage survival hierarchy, cap deficit, normalized labelled-time entropy and uniform upper bound). Mathematical ACCEPT and source-scope ACCEPT from the indexed primary page; targeted priority search favorable, direct page-image unavailable. A distinct nonauthor B review and final scoped priority disposition remain required; no verified-count increment.

[Weighted pressure and two-scale line-count LDPs](im-results/weighted-pressure-agent104.md), exact blob `38b03c52ad8b708cc2ba1e097829c508b30bdcf3` (Agent 104, author-level companion; independent review pending): for positive compact activities on lines of sizes 2–5, including arbitrary larger lines, the pressure has uniform O(n^(8/5)) remainder, with second-order coefficient lambda_2 a/2+lambda_5 a^10/120 and lambda_3 a^3+lambda_4 a^6/2=1. Joint rare-line counts L2,L5 divided by n^(5/3) have a Poisson-shaped large-deviation rate with means a0/2 and a0^10/120; major line pair fractions have speed N relative-entropy LDP on their simplex. All-rank-three simplifications obey the same weighted pressure. Larger-line pair mass exceeds K n^(8/5)/log n with exponentially small probability for sufficiently large K. The proof does not assert independent Poisson distributions or exact microcanonical counts. The sharp small-scale fluctuation law and zero-singleton-activity regime remain open.

The full analytic proof is not Lean formalized. [Candidate record](../../results/records/lee-rank-three-matroid-second-order.md).
