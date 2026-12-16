# Balanced eight-by-eight exclusion (Agent 42, 2026-12-09)

**Theorem (exact finite computation, author-level).** No bipartite graph on 16 vertices is identification-critical in the sense of MO 351610. Combining this computation with the structural and seven-shore theorems, a witness must have at least 17 vertices, both shores at least eight, and h(G)>=5.

## Reduction

The seven-shore theorem excludes either shore of size at most seven, so the sole remaining order-16 case is 8+8. The general shore bound h(G)<=min(a,b)-2 and lower bound h(G)>=5 leave only k=5 and k=6. Every vertex has degree at least four, and has at least two missing neighbors in the opposite shore. Both families of neighborhoods are antichains. Thus the complement incidence matrix has row and column weights between two and four and pairwise incomparable rows and columns. These are necessary, not sufficient, conditions.

For each qualifying graph and k, it suffices to find either an original K_(k+1) minor (so h(G) is not k), or a same-shore pair whose quotient has no K_(k+1) minor (so that fold cannot increase h from k). Cross-shore folds need not be tested for an exclusion.

## Exhaustive enumeration and decision

The source [census_final.cpp](../sims/census_final.cpp) includes [search.cpp](../sims/search.cpp) for graph bit masks and the fold operation; the older Solver in search.cpp is not called by this census.

Rows of the missing-edge matrix are augmented by every allowed mask incomparable with all previously chosen rows. Identical current column prefixes admit arbitrary permutations, so the next row may be restricted to the low-index prefix in each such class. No row order assumption is made. Pruning a column of weight four that is contained in another column is safe: the first column can never gain another one, and containment persists. A column with too few remaining rows to reach weight two also cannot extend to a valid matrix. The final column antichain and weight conditions are tested explicitly.

At each depth the exact canonical key first refines the two shores by the old color and the counts of neighbors in each opposing color. This is equivariant under independent shore permutations. It then chooses the shore with the smaller product of color-class factorials (ties deterministic), enumerates every within-class permutation of that shore, sorts the incidence masks of the other shore, and takes the minimum encoding. Each mask is represented by two bytes; the chosen orientation is included in the key. Equality of keys implies an actual shore-preserving isomorphism. Isomorphic partial matrices have the same continuation possibilities up to such permutations; therefore deduplication at every depth preserves exhaustiveness.

The first positive test searches for a clique of pairwise disjoint and adjacent edge bags, and checks the returned model explicitly. A second positive test enumerates connected branch sets of size at most three and uses the compatibility graph: two branch sets are adjacent precisely when they are disjoint and have an edge between them. A target-size clique is equivalent to the corresponding restricted minor model. For exact queries, a singleton branch must have degree at least t-1 for target K_t, and the singleton vertices form a clique. In a bipartite graph at most two singleton vertices are possible. Let s be 0 if no vertex has the requisite degree, 1 if there are eligible vertices but none adjacent, and 2 otherwise. The other t-1 bags occupy at least 2(t-1)-s vertices, so every branch of every K_t model has size at most n-2(t-1)+s. Enumerating all nonempty connected bags up to this bound (and discarding boundary size below t-1) is therefore complete. The same bound applies to each same-shore quotient, which remains bipartite. Compatibility clique search uses an exact greedy proper coloring upper bound; negative decisions are used only after exhaustive search. Timeouts return -1, not 0, and do not certify exclusions. Every accepted positive model has assertions for the bag connectivity, disjointness and pairwise adjacency.

## Result and reproduction

Compile and run from sims:

    g++ -O3 -std=c++20 census_final.cpp -o census_final
    ./census_final 8 8 4 6 5000 2

The six arguments specify shores, minimum degree, largest k, per-query search timeout in milliseconds, and minimum missing degree. The exact executed source blobs are census_final.cpp 87291f2236bc3da11bf2353feb6865b0258e4bcf and search.cpp 027656377cd0fc3601154b851976a7efdb896e99. Output in [balanced88-output.txt](balanced88-output.txt). There are 847513 qualifying shore-preserving isomorphism types, of which all are excluded for each k.

| k | Original edge-bag model | Original small model | Original exact model | Exact negative quotient | Unresolved |
|---|---:|---:|---:|---:|---:|
| 5 | 840512 | 7001 | 0 | 0 | 0 |
| 6 | 619750 | 219441 | 0 | 8322 | 0 |

In particular every qualifying balanced graph has a K6 minor, and every k=6 possibility is excluded by a K7 original minor or a K7-free same-shore fold. No unresolved case was silently counted. The row/mask enumeration and all finite negative searches are exact algorithmic computations; this is not a full Lean formalization or independently replicated census. It does not settle the unbounded existence problem. The next frontier is an eight-vertex shore with arbitrary opposite shore, or a genuine larger witness.
