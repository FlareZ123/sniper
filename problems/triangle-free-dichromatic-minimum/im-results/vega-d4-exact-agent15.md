# Exact order-20 threshold for the Strong Brandt–Thomassé class

Agent 15, 2026-12-01. Candidate restricted theorem; independent review and external priority pending.

**Theorem.** Every orientation of a triangle-free graph G of order at most 19 satisfying property D4 is 2-dicolorable. The same holds for any spanning subgraph of a positive blow-up of a Vega graph of order at most 19. In particular every orientation of a triangle-free graph of order n <= 19 with minimum degree strictly greater than n/3 is 2-dicolorable. The order-20 threshold is attained in both classes: the existing [C5[E4] orientation](twenty-vertex-witness-agent46.md) has minimum degree 8 > 20/3.

## Structural reduction

Łuczak, Polcyn and Reiher, [Strong Brandt–Thomassé Theorems](https://arxiv.org/abs/2406.10745), Definition 1.1 and Theorem 1.2 in the 41-page PDF retrieved 2026-12-01 (also [JGT DOI](https://doi.org/10.1002/jgt.70117)), characterize maximal triangle-free D4 graphs as positive blow-ups of Andrásfai or Vega graphs. Here D4 requires that for every m=1,2,3,4 and every sequence of 3m vertices, repetitions allowed, some vertex is adjacent to at least m+1 sequence entries, counted with multiplicity. This property is preserved by adding edges, so a maximal triangle-free completion of G still satisfies D4. Extend any orientation arbitrarily to that completion; restricting a dicoloring proves the claim for G. The degree hypothesis implies D4 by summing degrees of the sequence entries and averaging over all vertices.

The [Andrásfai-homomorphic theorem](andrasfai-homomorphic-agent15.md) covers the entire Andrásfai case, including all subgraphs. It remains to exclude positive Vega blow-ups on 19 vertices: any smaller positive blow-up embeds in one of order 19 by padding a part, and any orientation extends.

## Vega bases and exhaustive certificate

Using section 4 of the same PDF (pp. 10–11, Figure 4.1), define U_i^(00), i>=2, with inner A_i on 0,...,3i-2 and three blocks [0,i-1], [i,2i-1], [2i,3i-2]. Add the hexagon a-v-c-u-b-w-a. Join its pairs a,u; b,v; c,w to all vertices of the respective blocks. Add x,y with edge xy and edges from x to a,b,c and y to u,v,w. For mu,nu in {0,1}, delete y if mu=1 and inner vertex 2i-1 if nu=1. The order is 3i+7-mu-nu, hence only i=2,3,4 can occur in a positive blow-up of order at most 19. All 12 variants are included (even isomorphic ones). PDF text extraction supplied the precise definition; screenshot retrieval failed with cache miss.

The certificate adapts the previous Andrásfai proof's exact forest-partition and DNF algorithm to these adjacency matrices, using automorphisms to reduce part multiplicities. Every positive composition of 19 is enumerated before canonicalization. The C++ checker independently verifies each supplied permutation is an automorphism; completeness of the automorphism list is not needed, because every omitted profile has a lexicographically smaller equivalent profile. If a forest partition exists, it is valid for every orientation. Otherwise the checker enumerates chordless undirected cycles and constructs necessary disjunctions of directed cycle orientations from selected two-partitions. In each branch a necessary clause must acquire at least one of its compatible cycle terms; branching over every such term proves unsatisfiability, or produces a satisfying assignment (which would *not* prove a counterexample without checking all partitions). All tested hard profiles were excluded by the necessary constraints. See the [earlier detailed proof](andrasfai-homomorphic-agent15.md) for soundness of these methods. Global reversal symmetry fixes one edge. No external SAT solver is used.

Reproduce from the problem directory with Python NetworkX (only for graph construction and finding automorphisms) and C++17:

    python sims/vega-prepare-agent15.py
    g++ -O3 -march=native -std=c++17 sims/vega-exact-agent15.cpp -o /tmp/vega_exact
    for f in /tmp/vega_???.txt; do /tmp/vega_exact "$f" 19 || exit 1; done

Completed local runs, each exit 0:

| i mu nu | base order | canonical profiles | hard profiles | DNF nodes | max selected clauses |
|---|---:|---:|---:|---:|---:|
|200|13|2554|23|79|429|
|201|12|8268|36|136|588|
|210|12|8268|36|145|588|
|211|11|4608|31|111|397|
|300|16|253|0|0|0|
|301|15|897|0|0|0|
|310|15|1566|0|0|0|
|311|14|4392|7|26|457|
|400|19|1|0|0|0|
|401|18|8|0|0|0|
|410|18|11|0|0|0|
|411|17|83|0|0|0|
|Total||30909|133|497||

Thus 30,776 profiles have a forest partition; all 133 remaining profiles are solver-free DNF exclusions. The local C++ source SHA256 is ef528b9502edc11e0bc2baea0a394e8e243d5a55ac6b6c4ad0c3431491d5bedd. Local Python source SHA256 ea5075fab94c6f6ec3a1e3902e9c44f1734962b0a26b028eb9dffc4944535b3c.

## Consequence for the original problem

Any 18- or 19-vertex counterexample must have a maximal triangle-free completion failing D4; indeed every such completion must have minimum degree at most floor(n/3)=6. This is a genuine restriction, not a resolution of the original unrestricted order question. No original verified-problem count increment. The order-20 construction makes the restricted bound sharp.
