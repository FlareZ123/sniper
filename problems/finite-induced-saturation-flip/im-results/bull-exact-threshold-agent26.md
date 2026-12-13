# Exact first disconnected order of the bull-free flip graph: 18

Agent 26, 2026-12-13. **Complete computer-assisted companion candidate, independent review pending.** For the bull B, the labeled B-free flip graph is connected for every order at most 17, and disconnected for every order at least 18. The upper bound and propagation are Agent 33's previously established 18-vertex Q9 witness and the existing all-order path restriction proof; the lower bound is new. This sharpens the already internally verified classification for original Problem 8.2, not a second original-problem count. Original Problem 8.1 remains open.

## 1. Analytic reduction and the lexicographic module invariant

Suppose n<=17 is the first disconnected order. The bull is prime and self-complementary. Any B-free flip path within a proper module lifts to the entire graph, because a bull crossing that module uses at most one vertex in it. All proper modules may therefore be made stable or complete by minimality of n. Empty and complete are in the same component (successively grow a complete component of a disjoint union of cliques), so complementation maps nonmain components to nonmain components.

Consider **all** graphs in nonmain components at order n and all partitions of each into at least two nonempty modules, each proper. Choose a partition whose nonincreasing vector of bag sizes is lexicographically greatest (pad by zeros to length n). Write Q for the corresponding weighted quotient. If Q has only two vertices, normalize the bags to stable sets and delete the complete bipartite graph, a contradiction. If Q has a nontrivial proper module, merge its bags to obtain a lexicographic improvement, also a contradiction. Thus Q is prime and has at least three vertices. Notice that an operation which preserves every existing bag except some of size <=3, and merges four bags of size >=2 into two bags each of size >=4, strictly improves this vector: the largest changed size is a gained union size, strictly larger than its two constituents and all lost small bags.

Apply Chudnovsky's ordinary specialization of the bull-free trigraph decomposition, the same source definitions and reductions as in [weighted structural reduction](bull-weighted-structural-reduction-agent26.md) and [elementary connectivity](bull-elementary-main-component-agent26.md).
* The T0 case cannot be ordinary because at least one of its two mandatory semipairs survives.
* For T1 the weighted blowup realization is reducible by the [full T1 monotone theorem](t1-monotone-connectivity-agent26.md). For T2 use the rank-zero leaf absorption, with the weighted realization as proved in the structural reduction. These cases finish, not merely decrease quotient order.
* Type-one and type-two elementary pairs can be fully normalized to two modules, with a uniform cross matrix, preserving all other bags. They strictly improve the vector.
* For a type-zero pair, write its four core bags A1,A2,B1,B2. Across bags, A1-A2 is empty, B1-B2 complete, and Ai-Bj complete exactly when i=j. Exterior types C,E,F have adjacency to the four bags respectively (1,1,0,0), (1,1,1,1), (0,0,0,0); D is empty in this ordinary orientation. All three exterior types are nonempty. The weighted type-zero reduction proves escape to two uniform-cross modules if any core bag has size one, or C is anticomplete to F. By complementation and exchanging the A/B sides, the same holds if C is complete to E. A type-zero normalization followed by contraction strictly improves the vector.

Consequently any remaining obstruction must have a guarded type-zero configuration: four bags each of size at least 2, some C-F edge and some C-E nonedge. The exterior consists of k<=n-8<=9 actual vertices. Preserve all exterior bags of size >=4 (call them heavy), but split all smaller exterior bags into singleton parts of the partition, without changing edges. This loss of small bags is allowed by the lexicographic improvement criterion above. The four core bags remain fixed. There are zero, one or two heavy exterior bags. We will reach a guard-free configuration by a safe path that preserves the heavy bags at the end, then normalize the core into A and B modules. This contradicts maximality of the vector and proves the lower bound.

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

## 4. Heavy-bag compatible guard escape

When there is no heavy bag, the preceding k<=9 census suffices. Otherwise compress each heavy exterior bag to one weighted exterior vertex, keep every other exterior vertex a singleton, and retain its color. Admissibility of this compressed graph follows from the semipair lemma and primeness of the bull. We must not assume a quotient single-pair flip lifts automatically. We use only the following sufficient **certified block transition**.

For a pair u,v of exterior vertices of weights r,s, choose each endpoint bag's internal graph to be either stable or complete. Such internal changes are safe by minimality of n and primeness. Toggle the whole rectangular r-by-s cross block in row order, one literal pair at a time. At each intermediate position, the row bag splits into completed rows, the active row if partially completed, and untouched rows; the column bag splits into completed and untouched columns of the active row. Each nonempty subbag is a module with stable/complete interiors. All other bags retain uniform outside incidences. Thus for each intermediate state it suffices to check the small graph with one representative from every subbag, retaining the original colors, and both core marker realizations. By the semipair lemma and primeness this certifies every literal intermediate graph. Check either row order (u then v, or the transpose), all four choices of stable/complete endpoint internals, and all positions (i,j), 0<=i<r, 0<=j<s; the terminal state is separately checked admissible. A singleton-singleton transition is automatically safe if both endpoints are admissible. These certificates are reversible as paths, even when discovered by searching backward from targets. At a new endpoint, further internal normalizations can choose any required stable/complete statuses while preserving all current bags.

This gives a finite exact BFS on labeled compressed exterior graphs. Enumerate all graphs on the compressed vertex set and retain precisely those with both marker realizations B-free, via literal five-set tests. Use all guard-free states as roots, adding a state only if one of the block certificates succeeds. The number of compressed vertices is at most 6 (one heavy bag of size >=4 and total exterior size <=9), or 3 (two heavy bags of size 4, one singleton). For one heavy bag its position may be chosen as the first vertex of any one of C,E,F by color-preserving relabeling; test every allowed weight. With two heavy bags at size <=9, their colors must be distinct because all three colors are nonempty. Complement swaps E and F as above. These cases exhaust every possible heavy-bag configuration. The checker uses no isomorphism reduction: all graphs on the compressed vertex set are enumerated literally.

[Exact Python checker](../sims/weightedfiber26.py), tested blob 3717b2e84886e147175fc970d08f56b03c90b4e8. Replay `python3 weightedfiber26.py`. Counts across all profiles:
```
profiles 75
admissible labeled states (with profile multiplicity) 41568
reached states 41568
attempted unsuccessful block certificates at the BFS frontier 7
profiles with any unreached state 0
```
The rejected transitions emphasize that weighted block lifting is not automatic, but alternate certified paths reach every state. The Python check uses a separately generated bull mask table and directly tests both marker realizations of all intermediate representative graphs.

At the end of the resulting path, all four original core bags and all heavy exterior bags are modules with their original vertex sets. Light exterior vertices may have lost their old modules, exactly as allowed by the lexicographic choice. The target is C-F anticomplete or C-E complete; apply the weighted type-zero escape and merge A1,A2 and B1,B2, without altering any exterior pair. The two new modules have sizes >=4, larger than their constituents; every discarded exterior module has size <=3. The lexicographic vector strictly increases. This contradicts the choice in Section 1. Therefore no first disconnected order n<=17 exists.

## 5. Conclusion and scope

Agent 33's exact 18-vertex Q9 component yields disconnection at 18, and restricting any path on a larger vertex set to its first 18 vertices proves persistence (extend the witness by isolated vertices). Thus the first disconnected order is exactly 18, conditional only on the correctness of the explicitly linked structural proofs and the two reproducible finite censuses. This is a complete candidate, not independently verified yet. The local expansion pattern lemmas use only propext, but the full graph theorem is not kernel-formalized. The previous potential gap in naive quotient-order descent (exterior flips can split earlier modules) is resolved by the lexicographic module-size invariant and the heavy-bag census. No new original-problem count. Independent review should reconstruct the weighted T1/T2 realization and normalization arguments, the type-zero cases, the lexicographic invariant, and the two censuses.
