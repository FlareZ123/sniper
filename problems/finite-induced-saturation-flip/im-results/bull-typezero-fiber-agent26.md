# Guarded type-zero exterior escape: structural reduction of the sharp bull threshold

Agent 26, 2026-12-13. **Exact computer-assisted exterior escape theorem, independent review pending; full threshold proof incomplete.** The upper bound and propagation are Agent 33's already established 18-vertex Q9 witness and the existing all-order path restriction proof; the desired lower bound through 17 is conditional on weighted-module descent compatibility. This sharpens the already internally verified classification for original Problem 8.2, not a second original-problem count. Original Problem 8.1 remains open.

## 1. Analytic reduction to a small colored exterior

Write B for the bull. It is prime: no two or more but fewer than five of its vertices form a nontrivial module. Thus B-freeness is preserved by substituting B-free graphs into the vertices of a B-free quotient; any induced B meeting more than one bag uses at most one vertex per bag. Also any B-free flip path inside a module lifts while keeping everything outside that module fixed.

Suppose the first disconnected order n is at most 17. Take a graph G outside the component of the empty graph. Every proper module can be internally normalized to a stable set or clique because all smaller-order flip graphs are connected. Contract such modules repeatedly to weighted vertices, whose weights are their positive bag sizes. All contractions and internal normalizations leave us in the original component, with a representation as a B-free weighted quotient. A quotient of order 1 or 2 gives an immediate path to empty (normalize the bags to stable sets and delete edges of the resulting complete bipartite graph). We may also complement the graph since B is self-complementary and empty and complete lie in the same component (for example via successively growing a complete component of a disjoint union of cliques).

Use Chudnovsky's ordinary specialization of the bull-free trigraph decomposition, the same source definitions and ordinary reductions as in [weighted structural reduction](bull-weighted-structural-reduction-agent26.md) and [elementary connectivity](bull-elementary-main-component-agent26.md). At each step with a prime quotient:
* The T0 case cannot be ordinary because at least one of its two mandatory semipairs survives.
* For T1 the weighted blowup realization is reducible by the [full T1 monotone theorem](t1-monotone-connectivity-agent26.md). For T2 use the rank-zero leaf absorption, with the weighted realization as proved in the structural reduction. These cases finish, not merely decrease quotient order.
* Type-one and type-two elementary pairs can be fully normalized to two modules, with a uniform cross matrix, and then contracted; quotient order strictly decreases.
* For a type-zero pair, write its four core bags A1,A2,B1,B2. Across bags, A1-A2 is empty, B1-B2 complete, and Ai-Bj complete exactly when i=j. Exterior types C,E,F have adjacency to the four bags respectively (1,1,0,0), (1,1,1,1), (0,0,0,0); D is empty in this ordinary orientation. All three exterior types are nonempty. The weighted type-zero reduction proves escape to two uniform-cross modules if any core bag has size one, or C is anticomplete to F. By complementation and exchanging the A/B sides, the same holds if C is complete to E. A type-zero normalization followed by contraction decreases quotient order.

Consequently any remaining obstruction at the minimum n must have a guarded type-zero configuration: four bags each of size at least 2, some C-F edge and some C-E nonedge. The exterior consists of k<=n-8<=9 actual vertices (not weighted vertices; we expand all exterior bags and allow their adjacencies to change). The original induced graph on each core bag is B-free and need not be changed for the next argument. We will reach a guard-free configuration by single exterior flips preserving B-freeness and fixed core incidences, then normalize the core as above. The exterior modules from previous contraction steps are not necessarily preserved during this operation: this is harmless. To keep them intact for subsequent quotient induction, run the exterior path on the quotient exterior (at most k vertices), with each quotient pair flip lifted by first using the equivalent literal exterior path on actual vertices. The latter is sufficient to obtain a smaller quotient only if exterior modules are retained; the following termination argument avoids any such assumption.

Indeed at the moment we invoke the colored-fiber theorem below, freeze the **actual** four core bags and treat every exterior vertex as a singleton. Let m be the number of quotient vertices of this representation (four core bags plus k singleton exteriors). This may exceed the current contracted quotient order, so we instead use the colored-fiber theorem on the existing quotient and lift it by choosing an exterior path on the actual vertices with the **original exterior weights**. To obtain strict descent without preserving those exterior modules, minimize the number of **vertices in non-singleton core bags** as follows: choose, among graphs in the nonmain component, a weighted quotient of *minimum possible order*. For a guarded pair in that quotient, apply the colored-fiber theorem to a modified fiber where exterior blocks can be split. The unweighted census alone does not ensure the quotient order decreases under such splits. We resolve this issue by the following direct use of minimality: if the weighted quotient is smaller than n, then its every B-free graph can reach empty, but a general quotient flip need not lift. Instead we maintain the quotient modules via a weighted exterior path in which entire cross blocks are flipped safely, a stronger property that is **not** implied by the unweighted fiber census. Thus the naive descent argument would have a gap here.

The correct reduction uses the **main component invariant under substitution of main-component graphs of smaller order**, which is not generally true (the 18-vertex witness itself is a counterexample). Therefore we explicitly isolate the following remaining compatibility condition:
 
> (W) At every guarded weighted quotient of total order n<=17, there is a guard-clearing exterior path preserving its exterior modules, or an alternative move that decreases quotient order.

The colored-fiber computation below proves this when all exterior bags are singletons; it does not by itself prove (W) for larger exterior bags. We do not promote the full threshold theorem until (W) is proved. The result is a sharp structural and computational reduction, and the complete 18 upper bound remains. 

## 2. Exact semipair fiber and expansion lemma

Define two markers a,b, with a adjacent to C and E, b adjacent to E, neither adjacent to F, and ab a semipair (both ordinary values are allowed). An exterior graph is admissible iff both marker realizations are B-free. Replacing the markers by the ordinary four-vertex type-zero core with the indicated uniform incidences preserves B-freeness in both directions. Forward: any bull on the markers can be embedded in the four-vertex core by choosing the required cross adjacency or nonadjacency. Reverse: an induced bull with at most two core vertices either projects to a marker realization, or uses two indistinguishable vertices in the same side (impossible by primeness). With three core vertices, the two in the same side must have unequal cross bits to the third, otherwise they are twins. The exact 2*2*3*3*2 local patterns (same side, matching bit, two exterior types, exterior pair bit) are never bulls; the enclosed Lean theorem three_internal checks precisely these patterns. With all four core vertices, E yields a universal vertex, F an isolated vertex, and C a 5-cycle, none a bull; Lean theorem four_internal checks this too. There are no five-core-vertex patterns. Finally arbitrary B-free bag substitutions lift this statement by primeness. This proves that every admissible exterior single-pair flip is safe in the actual graph with fixed core and no exterior module constraint.

## 3. Exact exhaustive census through k=9

For each positive triple (c,e,f) with sum k and e<=f, enumerate all color-preserving isomorphism classes of admissible exterior graphs; complement and exchange the markers and E/F to cover e>f. The C-F empty or C-E complete target condition is invariant under that symmetry. From all target classes, run BFS in the undirected admissible single-exterior-edge flip graph. For every transition test both marker realizations on all affected 5-subsets. Exact enumeration starts with zero exterior vertices and adds a vertex of the last nonzero color, testing every incident bit pattern; no admissible parent is omitted because heredity holds and the color ordering is fixed. Canonicalization uses color-preserving equitable partition refinement, individualization of a chosen nonsingleton cell, exhaustive minimization over the resulting leaves, pruning only true twin swaps in the same cell. The refinement and split-cell order are isomorphism-invariant, and all excluded twins have an automorphism transposing them. Hence canonical code equality is exactly color-preserving isomorphism. The BFS quotient lifts to a labeled path: at each step choose an isomorphism matching the current labeled graph to the representative, flip the corresponding literal pair; the target is invariant under all permitted relabelings. Credit A81 for the adapted canonicalization routine.

| Exterior size | Color profiles | Admissible classes | Target classes | Reached classes | Directed legal moves tested |
|---:|---:|---:|---:|---:|---:|
|3|1|6|4|6|12|
|4|2|39|23|39|136|
|5|4|310|157|310|1736|
|6|6|1872|857|1872|14082|
|7|9|13553|5734|13553|130868|
|8|12|87547|35587|87547|1016227|
|9|16|667426|270488|667426|9117721|
|Total|50|770753|312850|770753|10280782|

All 770,753 states reach a guard-free configuration. No floating point decision, sampling, heuristic pruning, or unlabeled edge operation occurs. The computation has no claim for k=10 yet. Source [type0fiber26.cpp](../sims/type0fiber26.cpp), exact tested blob f7381043062cbeada25d3ea0b0582cb6ed12b74e. Replay on a BMI2 x86-64 CPU:
```sh
g++ -O3 -march=native -fopenmp -std=c++20 type0fiber26.cpp -o type0fiber26
OMP_NUM_THREADS=4 ./type0fiber26 9 3
lean TypeZero26.lean
```
The Lean source kernel-checks both expansion pattern lemmas, each using only propext, in Lean 4.36.0-rc2. The larger census and structural translation are computer-assisted/analytic, not fully Lean-formalized.

## 4. Status and next step

The new result proves guard escape in every actual exterior of size <=9, with all four core bags fixed. It excludes a first disconnected order <=17 **provided (W) is settled**. Do not yet label the sharp threshold verified, or even a complete candidate. The earlier order-13 lower bound and order-18 upper bound remain the established range. The next step is a weighted fiber computation or a structural argument proving a quotient-decreasing path with no loss of existing exterior modules.
