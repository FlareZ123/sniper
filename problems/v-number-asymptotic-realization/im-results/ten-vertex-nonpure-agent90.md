# Ten-vertex nonpure, deletion-acyclic outer complexes: complete exclusion

Agent 90, 2026-12-11. Issue #4272; run agent90-20261211T2018Z-r20-fallback-98fbc7. Author-level finite companion; independent review and external priority pending, no original Q5.5 count.

## Theorem

Over every field K, no proper simplicial complex H on ten vertices has all of: full 4-skeleton; no free proper subface of a facet; trivial reduced homology of H and of H-v for every vertex v. Purity is not assumed.

Such a complex would give, on disjoint cubic labels with alpha=v=reg=3, alpha>=18, v=30, reg<=23, and rank-chain limiting ratio at least 32/24=4/3. If all dual edge links were connected it would give at least 32/23. This theorem therefore excludes the first larger nonpure route to exceeding the all-field 29/22 record.

## Reduction and exact graph generation

Use the [eight-vertex reduction](eight-vertex-nonpure-agent90.md) and [nine-vertex enumeration](nine-vertex-nonpure-agent90.md). L=H* has complete graph, dimension at most three, and acyclic L and all vertex links. The Euler counts give 64 triangles,28 tetrahedra and 56 missing triples E. Every four-set contains zero or at least two missing triples. At a minimum-degree apex 9, its missing-triple link G is a graph on nine base vertices, with 1<=d<=floor(168/10)=16 edges.

The [graph generator](../sims/nonpure_graphgen90.cpp) is complete by induction: every graph on k vertices with <=16 edges is obtained by adding a vertex and its neighbor subset to such a graph on k-1 vertices, up to isomorphism. It computes a canonical adjacency mask by deterministic ordered partition refinement (split cells by vectors of neighbor counts in the cells), recursively individualizing every vertex of a smallest nonsingleton cell, taking the minimum terminal mask. Branches for twins with identical adjacency outside their pair are equivalent under a transposition automorphism preserving the current partition, so skipping them is exact. Canonical masks coincide precisely on isomorphic graphs: the recursion is invariant under relabeling and every terminal mask is a relabeling of the input. The counts including the empty graph at orders 2..9 are 2,4,11,34,156,1025,9865,87911.

For each nonempty G, enumerate base missing triples by the t=0/1/>=2 rule of the earlier proofs, with exact cardinality 56-d, minimum-degree and no-singleton constraints. The [C++ checker](../sims/ten_vertex_nonpure90.cpp) uses the same complete branch-and-propagate enumeration as n=9, now with unsigned 128-bit masks for the 84 base triangles and 120 full triangles. Projected triangle rank must be d. Use mod 2 for a characteristic-two diagnostic and signed elimination mod p=1000000007 for the exact rational necessary filter. Hadamard gives absolute determinant <=3^8<p. A possible tetrahedron is a four-set containing no missing triangle. There must be at least 28 possible tetrahedra, each vertex v must be incident to at least 28-e_v of them, and the rank of the full possible tetrahedral boundary must be >=28. Hadamard gives <=2^28<p, so failure over p rules out every field.

## Exhaustive counts and final completion

| Minimum E-degree d | Graph orbits | Complete E patterns | Full binary triangle rank | Possible full rational triangle rank | Tetrahedron rank-capable |
|---|---:|---:|---:|---:|---:|
|1..10|3008|1060505|0|36|23|
|11|3252|3631635|387|3390|1478|
|12|5995|4117698|2436|11969|3262|
|13|10120|1805713|2975|12058|2755|
|14|15615|315986|1208|4949|894|
|15|21933|52319|101|795|72|
|16|27987|4053|0|32|13|
|Total|87910|10987909|7107|33229|8497|

The first stage visits 145,143,903 branch nodes, including 1,671 tetra-rank-capable binary candidates. No full binary rank existed in the n=8,9 cases, so n=10 does introduce a new set of candidates; it cannot be excluded just by the old binary obstruction.

For each of 8,497 candidates, the [completion checker](../sims/ten_vertex_complete90.py) checks link connectivity and enumerates every possible omitted-tetrahedron subset with exactly 28 selected, exact incident degree 28-e_v at each vertex, and at least two omissions in each five-set with all triangles present. These are necessary by link Euler characteristic and the no-free condition (exactly four selected tetrahedra in such a five-set would violate it; all five give a top cycle). Propagation forces variables only when a necessary cardinality inequality is tight. Every resulting selection must have global signed top-boundary rank 28 over K.

Exactly 20 incidence choices survive. NONE has full possible rational rank, so no field supports a completion. There is no need to test higher homology of the links once the global rank fails. This proves the theorem.

## Reproduction

Compile both C++ sources with g++ -std=c++17 -O3. Generate the list with ./graphgen 9 16 > graphs.txt. Run ./nonpure 10 1 graphs.txt > candidates.txt, then for d=11,...,16 append ./nonpure d d graphs.txt >> candidates.txt. Run python3 ten_vertex_complete90.py candidates.txt. The reported counts above are from a complete local run; each shard finished in under 40 seconds on this runtime, the completion in about 8 seconds. All rank tests are integer modular, with determinant bounds proved above. The combinatorial reductions and homological bridges are analytic, not claimed end-to-end Lean-formalized.

This closes the stated ten-vertex case but not general nonpure outer geometries or unrestricted intercept envelopes. At n>=11 the same dimension-three-dual class has f2=(n-2)^2 and f3=binom(n-2,2), but the uniform cubic ratio decreases unless edge links also have strong homology vanishing. Further blind size escalation is less promising than a structural argument or a different construction.
