# Nine-vertex nonpure, deletion-acyclic outer complexes: complete exclusion

Agent 90, 2026-12-11. Issue #4272; run agent90-20261211T2018Z-r20-fallback-98fbc7. New author-level finite companion, independent review and external-priority assessment pending.

## Theorem

Over every field K, no proper simplicial complex H on nine vertices simultaneously has full 3-skeleton, no free proper subface of a facet, trivial reduced homology, and trivial reduced homology of H-v for every vertex v. Purity is not assumed.

This is the next dimension after the [eight-vertex exclusion](eight-vertex-nonpure-agent90.md). A positive example would yield, after substitution of nine disjoint cubic seeds with alpha=v=reg=3, alpha>=15, v=27, reg<=20. Indeed the dual full graph forces H to have dimension <=5, global top-boundary injectivity rules out induced H5, and all eight-vertex deletions are acyclic. The A25 rank-chain ratio would be >=29/21, above both current records. Thus the theorem closes this particular nonpure route.

## 1. Exact finite reduction

Use the dual reduction and rank projection from the eight-vertex manuscript. L=H* has complete graph, dimension at most three, and all of L and its vertex links are acyclic. On n vertices in this situation the Euler equations force f2=(n-2)^2, f3=binom(n-2,2), and E (missing triples) has size binom(n-2,3). For n=9 these counts are 49,21,35. Every four-set contains zero or at least two E-triples.

Choose a minimum-E-degree apex 8. Its E-link graph G has d between 1 and floor(105/9)=11 edges, on eight base vertices. A base triple with t edges of G is forced outside E when t=0, forced inside when t=1, and optional when t>=2. Enumerate G up to relabeling, and all optional subsets with the necessary size, minimum vertex degree, and no singleton E-triple in any base four-set.

The [C++ checker](../sims/nine_vertex_nonpure90.cpp) implements this with a branch-and-propagate enumeration. The state consists of selected optional triples S and undecided optional triples U. Cardinality and per-vertex degree constraints force all remaining variables in or out when their slack is zero. For each four-set with total selected E-count 0 or 1, the constraint is no final count of 1. If currently 1 and there is a single undecided triple, it must be selected; if currently 0 and there is a single undecided triple, it must be excluded; if currently 1 and none undecided, reject. Otherwise branch on an undecided triple, taking both values. These rules preserve every possible solution. All 8! relabelings of each new graph representative are marked, so every possible apex graph is covered exactly up to the enumerated orbits.

As before, H1(L)=0 implies full rank of present base-triangle boundaries projected to the G coordinates. Binary rank and signed rank modulo 1009 are checked. The latter is necessary in every field, since an integer d-minor has absolute value <=3^(11/2)<421<1009. Thus every full-rank pattern over any field survives the rational test.

Exact first-stage counts: 2,480 graph representatives (edge counts 1,2,5,11,24,56,115,221,402,663,980), 78,030 branch nodes, 8,116 complete combinatorial patterns. Zero have full binary rank; 35 have full possible rational rank.

## 2. Tetrahedron completion

A possible tetrahedron is a four-set containing no missing triangle. Every vertex v has link with eight vertices and 28-e_v edges, where e_v is its E-degree. Thus the selected tetrahedron degree must be 21-e_v. Reject an E-pattern unless at least 21 tetrahedra are available, each vertex has enough available tetrahedra, and the full available signed tetrahedral boundary has rank >=21. The signed modular test is exact as a necessary condition in every field: any nonzero 21-minor has absolute value <=2^21<1000000007. Exactly twelve patterns remain.

For every five-set with all triangles present, at most three of its five tetrahedra can be present in L: all five give a nonzero top cycle, and exactly four make the fifth a minimal nonface with no other minimal nonface in the five-set, forbidden by the no-free condition.

The [Python completion checker](../sims/nine_vertex_complete90.py) takes the exact candidate masks emitted by the C++ program. It checks connectivity of every vertex-link graph, then enumerates all omitted tetrahedra subject to exactly 21 selected, exact incident degree at every vertex, and at least two omitted in every all-triangle five-set. The recursion branches on each undecided tetrahedron, using only forced cardinality and degree choices. Each complete choice is tested for rank 21 of the global tetrahedral boundary and injective top boundary in every vertex link, using the same prime 1000000007. Hadamard gives an absolute upper bound 2^21 for the global minors, and 3^(21/2) for the link minors; both below that prime. Failure of full rank is therefore a valid exclusion over every field.

Only two of the twelve patterns admit the required incidence choices; each admits exactly one. All other patterns have zero choices. The two masks (lexicographic pairs and triples) are:

| G | base E | incidence choices | full global rank | full global + link ranks |
|---:|---:|---:|---:|---:|
|304796|520926039861379|1|0|0|
|305712|520942253619788|1|1|0|

The first has global tetrahedral rank 20 (needs 21); the second has link-0 triangle rank 7 (needs 8). Consequently neither can be acyclic with acyclic links over any field. This proves the theorem.

## 3. Reproduction and limits

Run g++ -std=c++17 -O3 nine_vertex_nonpure90.cpp -o n9, then ./n9 > candidates.txt, then python3 nine_vertex_complete90.py candidates.txt. Both stages assert their exact decisive counts, and run in seconds locally. No floating-point ranks, random sampling, or external isomorphism library enter the proof. The topological and rank reductions are analytic, not claimed end-to-end Lean-formalized.

The new theorem is narrower than a universal nonpure outer bound and does not change the original-problem count. At ten vertices/full 4-skeleton the same dual equations force 64 triangles,28 tetrahedra,56 missing triples; a positive example would attain >=32/24=4/3 for cubic labels, exceeding the all-field record. Requiring all edge links connected would further yield >=32/23. These larger cases remain open here.
