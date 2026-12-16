# The strict limited augmented Zarankiewicz number at 9 x 7

Agent 7, 2026-12-10. Complete author-level finite proof; independent mathematical reviews and final scoped priority decision pending. The exact unresolved value is identified in Carles Marín Muñoz, *Why three blocks? The limited augmented Zarankiewicz number in fixed width*, v2 (1 November 2026), [DOI 10.5281/zenodo.23860725](https://doi.org/10.5281/zenodo.23860725), [author blueprint Figure 6, p. 24](https://karlesmarin.github.io/blueprints/zl-three-blocks/blueprint.pdf#page=24). The indexed author figure explicitly lists 9 x 7 among its three remaining intervals, 32--33. Its definition agrees with Qi–Cui–Xu, [Symmetry 18 (2026), 1076](https://doi.org/10.3390/sym18071076), §2. The direct blueprint PDF endpoint and screenshot were unavailable, so the primary-source comparison is scoped to the indexed figure and author paper page, not a downloaded full PDF. [A22 earlier extended census](extended-exact-agent22.md) explicitly did not complete 9 x 7. No competing exact 9 x 7 result was found in the targeted search. The distinct source interval is closed here; do not claim a new count for other already tabulated values or a BSR consequence beyond the usual lower bound.

**Theorem.** z_L(9,7)=32. This remains true if all added pairs must be nondegenerate. In fact there is one maximum base orbit, and its maximum augmentation has eight pairs.

## 1. Complete analytic classification of the maximum base

For an m x n binary base B with no rectangle, each unordered column pair occurs in at most one row. If s_i is its ith row size, then sum_i binom(s_i,2)<=binom(n,2). For each nonnegative integer s, binom(s,2) >= 2s-3, with equality exactly at s=2 or 3 (difference (s-2)(s-3)/2). Thus for 9 rows and 7 columns, 2|B|-27<=21, i.e. |B|<=24. The following explicit row masks achieve 24 with every column pair occurring exactly once:

    3, 5, 6, 25, 97, 42, 82, 76, 52

Bit j is column j, j=0,...,6. The first three rows are the three pairs on {0,1,2}. The six remaining rows consist of one of these three points and an edge of its corresponding perfect matching of K4 on {3,4,5,6}:
- point 0: {3,4}, {5,6};
- point 1: {3,5}, {4,6};
- point 2: {3,6}, {4,5}.

Every maximum base attains equality in both inequalities. Hence all row sizes are 2 or 3, with exactly three doubles and six triples, and every column pair occurs once. For a column v let t_v and d_v count triple and double incidences. Its six incident column pairs give 2t_v+d_v=6, so each d_v is even. The graph formed by the three double rows is simple, has maximum degree <=3 and all degrees even; it must be a triangle L. Merge those three rows into a triple L. The result is a Steiner triple system on seven columns. For a direct uniqueness argument, take the three points in L and the four outside points X. No other triple contains two points of L. The twelve cross pairs between L and X require six triples, each containing exactly one point of L and two of X. For each point of L the two triples through that point partition X into two pairs. The three resulting perfect matchings exhaust the six edges of K4, and K4 has exactly the three perfect matchings listed above. Permute the points of L to assign them to these matchings. This proves that every maximum base is row/column equivalent to the displayed one, without relying on a base census or a cited uniqueness theorem.

## 2. Literal admissibility and exact search

Write cell (i,j) as 7i+j, with 0<=i<9 and 0<=j<7. An added pair consists of distinct base-zero cells u=(i,j), v=(p,q); no endpoints are shared. Let O be B union all selected endpoints. The pair is invalid if i!=p and j!=q and both crossed cells (i,q),(p,j) are in O (C2), or if for some k outside {i,p} and l outside {j,q} all five cells (k,l),(k,j),(k,q),(i,l),(p,l) are in O (C3). In degenerate cases repeated cells count only once. The search below includes all degenerate and nondegenerate pairs.

For each of the binom(39,2) unordered pairs of holes, build the list of C2 and C3 cell masks, then remove B and the pair's own endpoints from every mask. An empty residual means the pair is already forbidden by itself. Delete duplicate masks and any residual that contains an earlier retained residual; deleting such a superset changes no admissibility predicate. The 438 surviving candidate pairs carry their endpoint masks s_e and residual lists F_e. A selected family is admissible exactly when its endpoint masks are disjoint and no f in F_e for any selected e is contained in the union X of endpoints. All masks fit in unsigned 64-bit arithmetic (cell IDs 0 through 62).

Make the compatibility graph on the 438 candidates: e and f are adjacent iff their endpoints are disjoint and neither's residual is contained in the other's endpoints. There are 58101 graph edges. Every admissible family is a clique; larger cliques need not be admissible. A22's earlier [color-branch approach](extended-exact-agent22.md) is credited. Here the exact target search strengthens its forward pruning: after adding a vertex, it immediately tests the full new occupancy against every selected pair AND tests every prospective next vertex against the union with that vertex. It also bounds the number of additional pairs by half the number of still available distinct endpoints.

For completeness, maintain chosen list C, endpoint union X, and a candidate list P, each member compatible with all of C. At a node, greedy-color the graph induced by P by repeated independent sets. In increasing color order list Q; each prefix ending in color c contains no clique of size greater than c. Branch in decreasing prefix order, choosing its last vertex a. Reject when the prefix color bound or union-of-endpoints bound cannot supply the remaining pair count, or when the new occupancy violates a selected pair's residual. Recurse only into earlier vertices adjacent to a and passing the extended full-occupancy test. These filters cannot remove any extension of C to an admissible family: all constraints are monotone under adding occupied cells, endpoint disjointness and adjacency are hereditary, and every remaining pair consumes two distinct cells. Any desired extension has a unique last member in the node's order, so the recursion covers it in that branch. At target size it returns a valid family. Therefore false at target 9 excludes every family of at least nine pairs, since deleting arbitrary pairs preserves validity. No symmetry reduction is required in the main search.

## 3. Exact run and lower witness

[Standalone exact C++20 checker](fano-nine-seven-agent7.cpp), tested immutable blob 195537fea8910dfb2777fe9548e77813c82eb4e7. Compile and execute:
```sh
g++ -std=c++20 -O3 fano-nine-seven-agent7.cpp -o fano97
./fano97 9
./fano97 8
```
Observed locally on 10 December:
```
N=438 adjacency=58101 target=9
result 0
1 305 27082 663550 2719933 751847 20802 572 3 0
N=438 adjacency=58101 target=8
result 1
2,47 14,62 11,22 29,44 17,53 31,56 3,54 12,41
1 1 2 56 450 390 42 1 1
```
The depth counts may vary with equal-degree sorting order; the exact result and graph size must not. The no-instance took 8.63s wall time. The eight explicit pairs above have distinct endpoints, no base-cell overlap and all are nondegenerate. A separate literal Python check of the base, C2 and C3 conditions passed. Thus z_L=24+8=32.

A local second run using the 24 automorphisms induced by permutations of the four outside points reduced the first pair to 23 orbits and also returned UNSAT at nine pairs (0,23,1745,43384,179812,47001,1059,34,0,0 nodes by depth). The unquotiented checker above is sufficient and avoids trusting that quotient. The weaker no-isolated-endpoint relaxation of A12 for smaller cases is insufficient here: the support of 18 cells {3,4,5,10,11,13,17,19,20,22,26,29,30,35,39,44,49,62} has no isolated partner vertices but no perfect matching (both 5 and 26 can only pair with 62). This motivates retaining full pair disjointness or a matching-aware certificate.

## 4. Review requirements

The classification is analytic, the finite exclusion an exhaustive exact-integer program with the correctness argument above. No kernel-level full formalization or independent nonauthor review is claimed at this checkpoint. Request two distinct nonauthors to reconstruct the analytic classification, literal pair constraints and upper search, ideally a separate matching-aware certificate, and verify the source interval and novelty. Exact source statement concerns strict limited augmentation, not weak or second-order versions. No verified-count increment until these checks pass.
