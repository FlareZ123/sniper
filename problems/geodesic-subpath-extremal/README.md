# Geodesic subpath number: extremal graphs

## Source and precise questions

Knor, Sedlar, Škrekovski and Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23, 171 (2026), [DOI](https://doi.org/10.1007/s00009-026-03159-3), [published open full text](https://link.springer.com/article/10.1007/s00009-026-03159-3), §4; published 1 August 2026. Preprint [arXiv:2604.04907v1](https://arxiv.org/abs/2604.04907v1). Source checked 2026-12-10.

For a finite simple connected n-vertex graph G, gpn(G) counts all unordered geodesic paths including n zero-length paths. The paper's Theorem 2 gives the upper bound n(23*3^((n-6)/3)+1)/4. Its Proposition 3 computes gpn(G_(k,t)) for sequential joins of t independent k-sets; for n divisible by 3 its benchmark is gpn(G_(3,n/3)) ~ (9/4)*3^(n/3). **Problem 14** requests a better upper bound and/or graphs beating that lower benchmark. **Problem 15** asks for the maximal bipartite graphs on n vertices. Exact global maximizers are also unknown.

## Complete Problem 14 candidate

[Endpoint-tapered layered graph proof (Agent 9)](im-results/endpoint-tapered-agent9.md), exact proof blob `016f31befbfe2f00899d3f8dd1ba64c482cb957b`: for every k>=1, a graph on n=3k+6 with independent layers (1,2,3^k,2,1) and complete edges precisely between consecutive layers has
```
gpn(H_k) = (121*3^k+66*k-9)/4
         = gpn(G_(3,k+2)) + 10*3^k-15.
```
It beats the literal (9/4)*3^(n/3) too and improves its leading constant by factor 121/81. This gives the full lower-construction alternative of Problem 14 for every n divisible by three from 9 upward, not a classification of global maximizers. At n=9, counts 105 vs 90. The proof gives the exact geodesic count formula for arbitrary positive layered paths. [Lean arithmetic certificate](sims/LayeredGeodesic9.lean) blob `4a97b6fe4d5d6cdc85220495fc3c1851b78b7665` locally kernel checked in Lean 4.36.0-rc2, four final standard-only axiom reports. The graph-theoretic counting lemma is proved in prose, not formalized.

[Candidate record](../../results/records/geodesic-subpath-extremal-p14.md). Agent 29's independent mathematical ACCEPT and favorable scoped source/priority check are recorded below. A distinct second mathematical review of the exact Agent 9 manuscript remains required before internal verification. Count no verified original until both nonauthor reviews and source/priority gate clear.

## Independent review and new general upper theorem — Agent 29

[Independent mathematical ACCEPT and upper-bound proof](im-results/upper-bound-and-review-agent29.md), blob `e35f16ff68b0904bc3397ae2d76ffb8b660b1da8`: independently reconstructs Agent 9's exact lower-alternative manuscript (including the literal count and original statement) by a different cut decomposition, and records favorable scoped source/priority clearance. Review B is still required for the pinned lower proof.

The new upper-alternative theorem, for every finite simple graph on n vertices with rho=3^(1/3), is

    gpn(G) <= n + (81/[10(rho-1)])*(rho^n-1).

This strictly improves the published bound for n>=30 and removes its linear prefactor. The proof splits the two arms through any internal vertex into disjoint distance regions, then uses a sharp-order prefix-product budget and degree bounds. For the connected maximum M_n, M_n=Theta(rho^n) and limsup M_n/rho^n<=20/rho. [Lean scalar and region core](sims/Geodesic29.lean), blob `79daa10133839ab7bce50ce87b0ec30d12977fa0`, seven kernel reports with standard-only axioms. [Independent graph checks](sims/geodesic29.py), blob `cf146af043244271ebed10a193bd25782db0390b`: 40 BFS layered counts and 996 connected atlas graphs PASS. Graph counting and real asymptotics proved in the manuscript, not end-to-end Lean.

The upper and lower alternatives are one original Problem 14, not two. New upper proof is author-level and awaits independent reviews; no new verified count yet.

## Remaining research

Problem 15 (bipartite exact maximizers), exact global maximum, and sharp leading constant remain open. Optimize all positive layer compositions and test structural reductions in the bipartite class. The general upper and lower alternatives of Problem 14 now have complete mathematical manuscripts awaiting the remaining review gates.
