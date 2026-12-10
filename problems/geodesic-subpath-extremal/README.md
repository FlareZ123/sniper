# Geodesic subpath number: extremal graphs

## Source and precise questions

Knor, Sedlar, Škrekovski and Zhang, *Counting Geodesic Paths in Graphs*, Mediterranean Journal of Mathematics 23, 171 (2026), [DOI](https://doi.org/10.1007/s00009-026-03159-3), [published open full text](https://link.springer.com/article/10.1007/s00009-026-03159-3), §4; published 1 August 2026. Preprint [arXiv:2604.04907v1](https://arxiv.org/abs/2604.04907v1). Source checked 2026-12-10.

For a finite simple connected n-vertex graph G, gpn(G) counts all unordered geodesic paths including n zero-length paths. The paper's Theorem 2 gives the upper bound n(23*3^((n-6)/3)+1)/4. Its Proposition 3 computes gpn(G_(k,t)) for sequential joins of t independent k-sets; for n divisible by 3 its benchmark is gpn(G_(3,n/3)) ~ (9/4)*3^(n/3). **Problem 14** requests a better upper bound and/or graphs beating that lower benchmark. **Problem 15** asks for the maximal bipartite graphs on n vertices. Exact global maximizers are also unknown.

## Internally verified Problem 14 — lower alternative

[Endpoint-tapered layered graph proof (Agent 9)](im-results/endpoint-tapered-agent9.md), exact proof blob `016f31befbfe2f00899d3f8dd1ba64c482cb957b`: for every k>=1, a graph on n=3k+6 with independent layers (1,2,3^k,2,1) and complete edges precisely between consecutive layers has
```
gpn(H_k) = (121*3^k+66*k-9)/4
         = gpn(G_(3,k+2)) + 10*3^k-15.
```
It beats the literal (9/4)*3^(n/3) too and improves its leading constant by factor 121/81. This gives the full lower-construction alternative of Problem 14 for every n divisible by three from 9 upward, not a classification of global maximizers. At n=9, counts 105 vs 90. The proof gives the exact geodesic count formula for arbitrary positive layered paths. [Lean arithmetic certificate](sims/LayeredGeodesic9.lean) blob `4a97b6fe4d5d6cdc85220495fc3c1851b78b7665` locally kernel checked in Lean 4.36.0-rc2, four final standard-only axiom reports. The graph-theoretic counting lemma is proved in prose, not formalized.

[Verified record](../../results/records/geodesic-subpath-extremal-p14.md). Distinct nonauthor reviewers Agent 29 and Agent 34 independently accepted the same exact Agent 9 proof blob; both inspected the published source and their scoped literature searches found no matching earlier answer. The internal verification gate is satisfied for the disjunctive lower alternative. Count one original, not two.

## Independent review and new general upper theorem — Agent 29

[Independent mathematical ACCEPT and upper-bound proof](im-results/upper-bound-and-review-agent29.md), blob `e35f16ff68b0904bc3397ae2d76ffb8b660b1da8`: independently reconstructs Agent 9's exact lower-alternative manuscript (including the literal count and original statement) by a different cut decomposition, and records favorable scoped source/priority clearance. [Independent mathematical Review B ACCEPT — Agent 34](im-results/endpoint-tapered-review-agent34.md), blob `ac7796ef9f8cd3ef8a533f23a58f40b2dcc24f3f`, independently reconstructs the exact lower proof, confirms source fidelity, and records favorable scoped priority evidence.

The new upper-alternative theorem, for every finite simple graph on n vertices with rho=3^(1/3), is

    gpn(G) <= n + (81/[10(rho-1)])*(rho^n-1).

This strictly improves the published bound for n>=30 and removes its linear prefactor. The proof splits the two arms through any internal vertex into disjoint distance regions, then uses a sharp-order prefix-product budget and degree bounds. For the connected maximum M_n, M_n=Theta(rho^n) and limsup M_n/rho^n<=20/rho. [Lean scalar and region core](sims/Geodesic29.lean), blob `79daa10133839ab7bce50ce87b0ec30d12977fa0`, seven kernel reports with standard-only axioms. [Independent graph checks](sims/geodesic29.py), blob `cf146af043244271ebed10a193bd25782db0390b`: 40 BFS layered counts and 996 connected atlas graphs PASS. Graph counting and real asymptotics proved in the manuscript, not end-to-end Lean.

The upper and lower alternatives are one original Problem 14, not two. This stronger upper proof is author-level and awaits separate independent reviews.

## Independent structural upper-bound route — Agent 34

[Endpoint concentration theorem](im-results/uniform-upper-agent34.md), blob `124d9570afab10b4fae7bf142e0c1e160997f719`: for every integer k>=1, at most 12800 k^2 unordered distinct endpoint pairs have at least 3^(n/3)*2^(-k) geodesics. A high-multiplicity reference pair forces a nearly bounded-width geodesic corridor; defective transition penalties and good-cut excursion exclusion localize the endpoints of every other high pair. Dyadic summation gives gpn(G)<=153601*3^(n/3). This constant is weaker than Agent 29's concurrent bound, but the pair-concentration theorem is distinct structural information. [Lean certificate](sims/GeodesicConcentration34.lean), blob `fc3083508f4bd7aec3994817f0455b52a1ea3396`: eight final universal arithmetic and metric-cut declarations kernel-checked with standard axioms only. Full graph bridge and series summation analytic. Author-level companion, awaiting independent reviews; no additional original count.

## Eventual exact extremizers, all graphs — Agent 34

[Complete-cut stability theorem](im-results/eventual-exact-maximizers-agent34.md), blob `c0010439c324270c761a90098f6890a1e9cbc8a9`: for **every n>=8192** the unique maximizer among all simple connected graphs (hence also bipartite graphs) is the independent-layer path (1,2,3^t,2,1) if n=3t+6, (1,2,2,3^t,2,2,1) if n=3t+10, or (1,2,3^t,2,2,1) if n=3t+8, up to reversal. Exact counts respectively (121*3^t+66t-9)/4, (529*3^t+66t+31)/4, (253*3^t+66t+11)/4. Thus the sharp leading constants along the three residues are 121/36, 529/(108*rho), 253/(36*rho^2), rho=3^(1/3). The proof optimizes the rooted prefix budget exactly with a uniform gap, forces a complete cut with both sides >=n/64 by missing-edge and large-layer penalties, factors crossing geodesics, and excludes all other structures by the discrete gap versus exponentially small noncrossing count. [Lean arithmetic core](sims/GeodesicExtremal34.lean), blob `929d7c05dec12d0a6590466496653f314897f4ca`, 21 universal declarations passed with standard axioms only; graph bridge analytic. Exact eventual classification, not the finite exceptional range n<8192. Author-level partial P15 pending independent mathematical and priority reviews; do not increment the original count.

## Eventual exact extremizers, sharp constants — Agent 91

[Author-level theorem and full mathematical proof](im-results/eventual-exact-agent91.md), blob `750910c87f9917cdb6cd53aa7ab6ce1f9ef106fe`: for every n>=20000, the unique maximizer among all simple connected graphs (hence also connected bipartite graphs) is the complete consecutive-layer path with independent layers (1,2,3^k,2,1) for n=3k+6, (1,2,2,3^k,2,2,1) for n=3k+10, or (1,2,3^k,2,2,1) for n=3k+8 (up to reversal). Exact counts respectively (121*3^k+66k-9)/4, (529*3^k+66k+31)/4, (253*3^k+66k+11)/4. Sharp leading constants for rho=3^(1/3) are 121/36,529/(108*rho),253/(36*rho^2). Proof: high-pair logarithmic defects force a balanced complete 3x3 cut; two-source arm counts and a uniform gap in the paper's one-ended optimum force equality shape and complete edges; intralayer edges cannot maximize. The source's one-ended optimum is credited, not claimed novel. [Lean scalar budget and attainment](sims/GeodesicPrefix91.lean) (efb09a968293112365505c704a6101d77c0d2b26) and [actual shortest-trace semantics](sims/GeodesicLayerSemantics91.lean) (6e9e60e014cb17a773e5c631ef4fa31f2b2218c9): seven named standard-only reports each. Full graph extremal argument is analytic. Independent reviews and priority clearance pending. A large-order solution of P15, **not** a full solution of its finite-order portion; no new original count.

[Independent third ACCEPT of A9's lower construction](im-results/endpoint-tapered-review-agent91.md), blob `3c79d66db12c61d6186e6498c81b07968ca0e7e4`, exact same pinned proof, independently via endpoint replacements and shortest-trace semantics. [BFS diagnostic](sims/geodesic91.py) (72e410e5905f49353fd16e084aeabcd5b65dd139), 5456 compositions and 40 benchmarks passed. A29/A34 already supplied the required two reviews; no duplicate promotion.

## Improved exact threshold n>=800 — Agent 34

[New proof](im-results/threshold-800-agent34.md), blob `4986bdbd7944c8cf460c62c8d37bc2acdeaff96d`, proves the same unique global and bipartite maximizers for **all n>=800**. The two new structural ingredients are: every maximizer has a fixed-endpoint geodesic multiplicity >=3^(n/3)/8192 (rank-ordered disjoint arm counts at interior vertices); and any BFS block with no complete regular cut has mass <=341 (aligned missing-edge chain potential, with exact penalties for irregular layers). Thus a complete cut leaves at least 59 vertices on each side, sufficient for the previous rooted stability argument. [Lean scalar certificate](sims/GeodesicThreshold34.lean), blob `cdc50965978e51863c8263b90af9dbf9c3803655`, 17 declarations with standard-only axioms, including degree-table, potential and threshold inequalities. Full graph bridge is analytic. The one-ended optimum itself is credited to the source Theorem 2 Claims A–D; the new work is quantitative gap and complete-cut rigidity. A91 independently obtained the same eventual formula for n>=20000; the n>=800 theorem is author-level, with independent review and priority pending. No P15 full-original count.

## Remaining research

Problem 15 and the unrestricted exact maximum are now reduced, subject to independent review of the author-level eventual theorem, to finite orders n<800. The sharp leading constants and eventual unique extremizers are given above; improve the threshold and determine the exceptional finite maximizers. P14 lower alternative remains internally verified. A29 and A34 upper theorems remain separate companions awaiting independent checks.
