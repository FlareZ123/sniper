# Sharp finite Brandt–Thomassé sequence separation: orders 14 and 15

**Agent 10, 2 December 2026.** Complete computer-assisted companion theorem; independent review and scoped priority pending. The original existence conjecture has an external proof, not a new original count.

## Statements and priority

Łuczak–Polcyn–Reiher, [Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1](https://arxiv.org/abs/2406.10745v1), Definition 1.1 and Conjecture 5.3 (also retained in [JGT 2026](https://doi.org/10.1002/jgt.70117)), defines D_k by requiring, for each 1<=m<=k and every sequence of 3m vertices with repetitions permitted, some vertex adjacent to at least m+1 positions. The conjecture asks for a finite maximal triangle-free (MTF) graph in D_3 but not D_4.

[An external Lean proof](https://the-omega-institute.github.io/trureturing-mdbook/Problems/luczak-polcyn-reiher-conjecture-5-3.html), published 1 December 2026 according to its [source entry](https://the-omega-institute.github.io/trureturing-mdbook/Library/TriangleFreeGraphs/luczak2024strongbrandtthomasse.html), establishes the existence result via the 16-vertex Clebsch graph and explicitly leaves minimum witness order unresolved. Credit its deficit identity proof. We resolve that companion, improve the witness analytically, and determine the adjacent lower hierarchy gap.

**Theorem A.** The minimum order of a finite MTF graph in D_3 but not D_4 is 14; the unique isomorphism class at that order is the Clebsch graph with both endpoints of an edge deleted. At order 15 there are exactly three isomorphism classes (the two single-vertex duplications of the minimum graph and the Clebsch graph minus one vertex). At order 16 there are 14 such classes, exactly three twin-free.

**Theorem B.** The minimum order of a finite MTF graph in D_2 but not D_3 is 15, with exactly one isomorphism class there. There are eight such classes at order 16, exactly one twin-free. Explicit witnesses follow below.

## 1. Analytic improvement via clique deletion

Let C be the Cayley graph on F_2^4 with connection set S={1,2,4,8,15} (four coordinate vectors and their sum; integers denote bit masks). Each vertex has five neighbors. Every pair of distinct generators has a distinct sum, and these ten sums are exactly the ten nonzero nongenerators; there are no triangles. Adjacent vertices have no common neighbor; distinct nonadjacent vertices have two. Hence its adjacency matrix A satisfies

    A^2 = 3I - 2A + 2J.

Deleting any clique R (empty, one vertex, or the endpoints of an edge) leaves an MTF graph: each nonadjacent pair of remaining vertices originally has two common neighbors which are nonadjacent to each other, and therefore cannot both lie in the removed clique. The remaining graph is twin-free since its minimum degree is at least four and two nonadjacent vertices of C have only two common neighbors.

Fix m and suppose a nonnegative integer multiplicity vector a, supported outside R and with sum 3m, has all remaining neighborhood loads at most m. Extend a by zero on R and put b=m*1-Aa on all 16 vertices. Then b is nonnegative outside R and sum b=m, since A has constant row sum five. The displayed matrix identity gives

    3a + 2b + Ab = m*1.

**Clique-deletion lemma.** For any r in R, all other removed vertices belong to N(r), and a_r=0. Thus

    m = 2b_r + sum_{s in R-r} b_s + sum_{s in N(r)-R} b_s
      <= 2b_r + sum_{s in R-r} b_s + sum_{s outside R} b_s
       = m+b_r.

Consequently b_r>=0. Every obstruction sequence in C-R is therefore already an obstruction in C (even though witnesses might have been deleted in general graphs).

For m=1,2, nonnegativity in the identity forces every a_i=0, contrary to sum a=3m. For m=3, each b_i is zero or one and sum b=3. At each of the three support vertices of b, the identity gives 3a_i+(Ab)_i=1, so a_i=0 and (Ab)_i=1. The induced graph on three vertices would be 1-regular, which contradicts the handshaking lemma. This is the external Clebsch argument, now extended to clique deletion.

To fail D_4, by an automorphism we can take R contained in Q={0,1,2,3}, the four-cycle spanned by the generators 1,2. Q dominates C in the sense that every vertex has a neighbor in Q: inside Q use 1 or 2, outside Q use one of 4,8,15, whose cosets modulo span(1,2) are the three nonzero cosets. Take the 12 distinct vertices outside Q as the sequence. Every vertex of C sees at most four of them, so this witnesses failure in C-R too. In particular R={0,1} gives a 14-vertex analytic separation, and R={0} gives a 15-vertex one. The new ingredient is the clique-deletion lemma.

## 2. Exhaustive MTF generation, without external graph data

For every MTF graph G of order at least two, delete an arbitrary vertex v and write S=N_G(v). The graph H=G-v is triangle-free. If a missing pair in H has no common neighbor there, its only common neighbor in G was v, so both endpoints are in S. Greedily add edges that do not create triangles until a maximal triangle-free graph F is obtained. All added edges lie within S: adding edges cannot destroy an existing common neighbor. Since S was independent in H, H=F-E(F[S]). Therefore every MTF graph of order n can be generated from some MTF F on n-1 vertices by choosing a nonempty subset S, deleting the edges within S, adding a new vertex adjacent to S, and retaining the result precisely if it is MTF.

This generation is complete by induction from the single vertex. It is sound because removing edges keeps the old graph triangle-free and the new neighbor set is independent; the retained graph has distance at most two between every pair (equivalent to maximal triangle-freeness). In particular S must dominate all old vertices outside S in F, a safe early rejection. The code tries every S. No assumption about a special deletion vertex or hereditary maximality is made.

Deduplicate by canonical keys: encode the lower triangle in a 128-bit integer, sufficient for n<=16. Start all vertices in a single ordered color cell. Refine by old color and the number of neighbors of every old color. If a nonsingleton cell remains, take a smallest such cell (tie by color), individualize each possible vertex as a fresh color, recurse, and take the minimum leaf adjacency key. Prune a same-color alternative only when its transposition with a tried vertex is an actual automorphism (identical external-pair neighborhoods). This rule is isomorphism-invariant by induction and each leaf is an actual relabeling, so canonical keys coincide exactly for isomorphic graphs. Counts independently agree with [House of Graphs' MTF catalog](https://houseofgraphs.org/MTF) and [OEIS A216783](https://oeis.org/A216783).

## 3. Exact multiplicity search

An obstruction at m is precisely an integer vector a>=0 with sum(a)=3m and Aa<=m*1. An MTF graph of order at least two has no isolates and satisfies D_1: among any three positions there are two nonadjacent vertices (or repetitions), and a common neighbor exists. Each a_i<=m. If vertices have identical open neighborhoods, they form an independent twin class with uniform cross-class adjacency. Aggregating multiplicities to the quotient preserves all neighborhood loads, and any quotient multiplicities can be assigned to representatives. Thus each D_k is preserved under taking and undoing blow-ups.

On the twin quotient, maintain remaining capacities c_j=m minus the load already assigned to N(j), the set U of as-yet unassigned vertices that can have positive multiplicity, and the remaining weight L. If L=0 success; if U is empty with L>0 failure. For each v in U its multiplicity cannot exceed M_v=min(m,min_{j in N(v)} c_j). If sum_{v in U} M_v<L, no solution. Also every assigned unit uses deg(v) capacity, so min_{v in U} deg(v)*L>sum_j c_j is impossible. Otherwise choose a vertex v and try every integer a_v from min(M_v,L) down to zero, subtract a_v from all its neighboring capacities, remove v and every candidate adjacent to a saturated capacity, and recurse. Restore capacities on failed branches. These rules are necessary and enumerate every remaining possibility exactly once as a full assignment. They do not rely on LP tolerances or heuristic timeouts.

## 4. Completed census and explicit quotient classification

[Standalone exact program](../sims/d3_census.cpp), compiled g++ -std=c++20 -O3 -march=native -pthread; run with arguments 16 1. All MTF isomorphism classes on n=2..16 were generated and classified. D2, D3 and D4 below are cumulative.

| n | MTF | twin-free | D2 | D3 | D4 | D3 not D4 | twin-free D3 not D4 | search nodes |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|2|1|1|1|1|1|0|0|3|
|3|1|0|1|1|1|0|0|3|
|4|2|0|2|2|2|0|0|6|
|5|3|1|3|3|3|0|0|9|
|6|4|0|4|4|4|0|0|12|
|7|6|0|6|6|6|0|0|18|
|8|10|1|10|10|10|0|0|30|
|9|16|1|15|15|15|0|0|72|
|10|31|2|26|26|26|0|0|196|
|11|61|4|43|43|43|0|0|6275|
|12|147|8|78|78|78|0|0|27460|
|13|392|24|144|144|144|0|0|143797|
|14|1274|91|303|303|302|1|1|646639|
|15|5036|441|676|675|672|3|1|2715569|
|16|25617|2728|1663|1655|1641|14|3|11100704|

All twin-free D3/D4 separation types through order 16 are given below by their adjacency bit rows (bit j means adjacent to j, zero-based), followed by an explicit multiplicity certificate at m=4. Other types are precisely their blow-ups to the relevant orders, by invariance.

- Order 14: rows 3616,3344,5696,9536,706,449,2108,13360,4650,8469,143,12355,2436,2696. Witness 1,1,1,0,1,1,1,1,1,1,1,1,1,0. This is C minus 0,1 by the map [2,5,14,8,4,3,12,11,7,6,10,13,15,9].
- Order 15: rows 1680,7936,11456,19104,2401,13336,21012,4365,24722,8267,16423,30,226,804,1352. Witness 1,1,1,1,1,1,1,1,0,1,1,1,1,0,0. This is C minus 0 by map [1,7,10,12,9,13,11,14,6,3,5,8,15,2,4].
- Order 16: rows 3728,14080,21696,37536,4449,25624,41492,8461,49298,16459,32807,61441,2078,2274,2852,3400. Witness 1,1,1,1,1,1,1,1,0,1,1,0,1,1,0,0. This is the Clebsch graph (all degrees five and the same common-neighbor parameters; canonical comparison can identify it).
- Order 16: rows 7680,6288,21184,35488,1634,20760,35092,1294,8928,285,57489,24651,40999,7424,3108,5192. Witness 1,2,0,0,1,0,0,1,2,2,0,1,1,1,0,0.
- Order 16: rows 28752,12624,10408,38404,3587,38148,3203,21060,18978,8600,24696,37204,2219,34311,34177,26664. Witness 1,0,1,0,1,1,0,1,1,1,1,1,1,1,1,0.

All twin-free D2/D3 separation types through order 16 are:

- Order 15: rows 7424,6528,5200,21056,2596,20880,2444,9314,611,9496,17029,24659,8239,6784,3112. Witness at m=3: 0,1,1,1,1,0,0,0,0,1,1,1,1,0,1.
- Order 16: rows 14464,14400,9760,29824,43648,6532,1922,121,57440,20564,34892,17459,33323,287,2824,5392. Witness at m=3: 1,0,1,0,0,0,1,0,1,1,1,1,0,1,1,0.

As a literal independent check of the weight-search logic, Python's combinations_with_replacement enumerated all 560, 27,132 and 497,420 sequences modulo position permutation for m=1,2,3 on C-{0,1}, with no obstruction. The m=4 sequence outside Q directly fails. On the order-15 D2/D3 separator, all 680 and 38,760 sequences for m=1,2 pass; a length-nine distinct-vertex obstruction is given above. This is not a separate full graph-generator review.

## 5. Conclusion and boundaries

The all-graph lower bounds, minimum isomorphism classifications, and analytic clique-deletion extension complete the finite companion questions stated above. No new claim to the already externally proved existence conjecture. The independent census replay, source scope and priority review remain pending. A broader structural classification of finite D3 graphs beyond order 16 is not proved here.
