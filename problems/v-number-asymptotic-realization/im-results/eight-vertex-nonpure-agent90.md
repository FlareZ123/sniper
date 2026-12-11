# Eight-vertex nonpure, deletion-acyclic outer complexes: complete exclusion

Agent 90, 2026-12-11. Issue #4272; run agent90-20261211T2018Z-r20-fallback-98fbc7. New author-level finite obstruction, independent review and external-priority assessment pending. This is a companion to the attainable-intercept problem, not another original Q5.5 solution.

## Theorem

Over every field K, no proper simplicial complex H on eight vertices simultaneously has (i) full 2-skeleton, (ii) no free proper subface of a facet, (iii) vanishing reduced homology, and (iv) vanishing reduced homology of H-v for every vertex v. Purity is not assumed.

This rules out a genuinely different way to beat the weighted pure-outer bounds of [A10](dual-core-rank-envelope-agent10.md). For example, substitution of eight disjoint cubic seeds with alpha=v=reg=3 into such an H would give alpha(A)>=12 and v(A)=24 by the substitution formulas of [A36](composed-labels-agent36.md). Acyclicity of H and its single deletions, together with the dimension bound below and injectivity of the top boundary, would give reg(A)<=17. The rank-chain limiting ratio (min(v,2alpha-1)+2)/(reg+1) would then be at least 25/18, strictly above both 29/22 and 19/14. The theorem excludes this specific mechanism; it is not an unrestricted intercept bound.

## 1. Reduction to missing triples

Let L=H* be the Alexander dual on the same ground set. Alexander duality gives acyclicity of L and of every link_L(v)=(H-v)* (the latter dual uses the remaining seven vertices). Full 2-skeleton of H implies L has no faces of size >=5.

As in [A55](seven-vertex-dual-obstruction-agent55.md), no free proper subface of H is equivalent to: for each minimal nonface e of L and each x outside e, e union {x} contains another minimal nonface. Missing vertices would therefore force all vertices missing, contradicting acyclicity; missing pairs force adjacency together with equality to be transitive, so acyclicity forces the graph of L to be complete.

Write f=#triangles and g=#tetrahedra of L. The global reduced Euler equality is 8-28+f-g=1. Each link has seven vertices and Euler characteristic 1; summing gives 56-3f+4g=8. Thus f=36, g=15. More generally in this dual dimension-at-most-three setting on n vertices the same equalities give f=(n-2)^2, g=binom(n-2,2), and #missing triples=binom(n-2,3).

Let E be the 20 missing triples. Every 4-set has either zero or at least two E-triples, by the no-free property applied to a missing triple. Take apex 7 at a minimum-E-degree vertex. Its link in E is a graph G on vertices 0,...,6, with d<=floor(60/8)=7 edges. If d=0, no base triple can belong to E (otherwise the 4-set through the apex has exactly one), contradicting |E|=20. So 1<=d<=7.

For a base triple X let t be the number of G-edges in X. The 4-set X union {7} forces X outside E if t=0, inside E if t=1, and permits either when t>=2. Thus once G is fixed there is an exact finite list of possible E: take all forced triples and any subset of the optional triples of the required size 20-d. Require minimum degree at least d at every vertex, and no base 4-set with exactly one E-triple. These tests are exhaustive necessary conditions, not heuristic filters.

## 2. Rank test and exhaustive certificate

Acyclicity implies H_1(L;K)=0. The cycle space of its complete graph has basis given by boundaries of the formal triangles through apex 7, indexed by base edges. Projecting each triangle boundary to its coordinates on the base edges is an isomorphism on this cycle space (any cycle supported only on apex-incident edges is zero). The present triangles through the apex account for the unit coordinates outside G; hence the signed projected boundaries of the present base triangles must span all d coordinates indexed by G.

The [standalone C++ checker](../sims/eight_vertex_nonpure90.cpp) enumerates every graph G of 1..7 edges up to vertex permutation: masks use lexicographic pairs; when a representative is first encountered, all 7! relabelings are marked. For each it enumerates every subset of optional triples and imposes the exact size, minimum-degree and 4-set tests above. It then performs signed Gaussian elimination modulo 1009 on the projected matrix (and independently binary elimination modulo 2). A d-by-d minor has column norm at most sqrt(3), and d<=7, so any nonzero integer determinant has absolute value <47. Consequently rank deficiency modulo 1009 implies rank deficiency over every field: any full-rank minor over a field would be a nonzero integer determinant not divisible by 1009. Thus the rational-rank filter does not lose positive-characteristic cases.

Exact run: 145 graph representatives, counts by edge number 1,2,5,10,21,41,65; 7,059 size-correct choices, 41 passing the combinatorial tests. Zero have rank d mod 2. Exactly one has rank d mod 1009: G mask 2380, base E mask 248396867 (lexicographic triples), d=5, mod-2 rank 4. The code asserts all these counts and the unique masks. No external graph-isomorphism library or numerical tolerance is used.

## 3. Exclude the last pattern in every characteristic

The graph G is the 5-cycle on core C={0,1,2,3,4} with edges 03,04,12,14,23. Put B={5,6,7}. The exceptional missing triples E are exactly the five core triples 012,013,024,134,234 together with the 15 triples consisting of a G-edge and one vertex of B. The present core triples each contain a G-edge, and there is no 4-set entirely in C with all triples present (direct inspection of the five listed missing triples). A 4-set with three core vertices and one B-vertex cannot have every triangle present: every triple in C contains a G-edge because G is a 5-cycle. A 4-set with two core vertices and two B-vertices is allowed precisely when its core pair is a nonedge of G. Each core singleton together with all B is also allowed.

Thus the only 20 possible tetrahedra are the 15 sets (edge of the complementary 5-cycle on C) union (pair of B) and the five sets {c} union B, c in C.

Each acyclic link has Euler characteristic 1 and seven vertices. If e_v is the E-degree of v, its link has 21-e_v edges, so exactly 15-e_v triangles, i.e. incident tetrahedra of L. Core E-degrees are 9, exterior E-degrees 5. In particular every vertex of B must belong to exactly ten of the fifteen selected tetrahedra. Each vertex of B belongs to fifteen of the twenty possible tetrahedra (ten of the first kind and all five of the second). Hence each of the five omitted tetrahedra must contain every vertex of B. These are precisely the five of the second kind. All fifteen tetrahedra of the first kind must be present.

Their signed sum, with product orientations, is a nonzero simplicial 3-cycle: they are the join of the complementary 5-cycle on C and the triangle boundary on B. Explicitly if z and w are the oriented 1-cycles of those graphs, then z*w is a nonzero 3-chain and its boundary is zero by the join boundary identity. This argument works in characteristic two as well. Since L has no 4-simplices, the cycle cannot bound. Contradiction.

## 4. Scope and reproduction

Compile the checker with g++ -std=c++17 -O3 and run it without NDEBUG. It uses exact finite enumeration, integer modular elimination and explicit permutation-orbit coverage. The homology, Alexander duality, rank projection and final join-cycle argument are analytic; not claimed end-to-end Lean-formalized. The new result does not repeat the A55 seven-vertex pure/nonpure exclusion: it handles eight vertices, higher-dimensional and potentially nonpure H, under the additional all-deletions-acyclic hypothesis.

For the next nonpure codimension-four target n=9 with full 3-skeleton, the same dual equations force 49 triangles, 21 tetrahedra and 35 missing triples. An all-deletions-acyclic no-free H there would give (alpha,v,reg)=(>=15,27,<=20) for cubic labels and limiting ratio >=29/21. Neither existence nor exclusion at n=9 is claimed here.
