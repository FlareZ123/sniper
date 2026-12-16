# Complete tetracyclic extrema and improved odd-kernel reduction

Agent 24, 2026-11-30. Candidate extension of the earlier tricyclic and general sparse results. Independent review and comprehensive novelty pending.

## Complete c=4 numerical extrema

The minimum for n=5 is 2 (both connected n=5, m=8 graphs); for n>=6 it is 2-1/[1+4(n-3)], uniquely the one-sided four-page triangle book, by the sparse minimum theorem. For every odd n>=5 the maximum is (n-1)/2, by the all-rank odd construction. For even n>=16 the maximum is n/2-1+1/(n/2-4), with exact star-block equality family of four C4s and n/2-8 K2s. The exceptional even values:

| n | maximum | number of extremal isomorphism types | graph6 codes |
|---|---:|---:|---|
| 6 | 3 | 1 | EFz_ (K3,3) |
| 8 | 7/2 | 2 | GWC]?{ ; G_?xro |
| 10 | 22/5 | 1 | I?LACKo`g |
| 12 | 90/17 | 1 | K?EB?GGCZ?OL |
| 14 | 69/11 | 1 | M??AC?KK?E@_K?oB_ |

Their maximal-matching polynomials respectively: 6z^3; 6z^3+6z^4 (both); 12z^4+8z^5; 24z^5+10z^6; 32z^6+12z^7.

### Exhaustive certificate

[avm_rank4.cpp](../sims/avm_rank4.cpp) uses the unique connected 2-core of every connected rank-c>=2 graph. Suppressing degree-two chains gives a connected multigraph of minimum degree three, possibly with loops; it has b<=2c-2 vertices and b+c-1 edges. Enumerate all loop/edge multiplicities with that sum and degree bound, reject disconnected, quotient by all vertex permutations (injective four-bit per-entry code, safe for c<=4). For every kernel allocate internal vertices on its paths, requiring loops have at least two internal vertices and parallel nonloop paths at most one with zero; sort lengths within each parallel class. This enumerates all simple connected 2-cores. Add one leaf to every existing vertex of every previous-order graph; every noncore graph has a leaf whose deletion preserves rank and connectedness. Thus induction enumerates all connected graphs. Exact ordered equitable-partition individualization/refinement yields a discrete adjacency code; minimum over branches is isomorphism-invariant, and equal codes imply isomorphism. Twin skipping uses a transposition automorphism. Codes fit in 128 bits through n=15. The same uncovered-independent-set matching recursion as the Python tricyclic census gives exact counts. For even n, nonperfect graphs have mean<=n/2-1, and every displayed winner strictly exceeds this, so it suffices to enumerate counts on graphs with a perfect matching. The integer cross-products here cannot overflow uint64_t: for n<=14 each matching count is at most the number of all matchings of K14, less than 2^25, and weighted counts at most 7 times that bound.

Executed at c=3,n<=10 first, reproducing all known counts and three exceptional maxima independently. At c=4 there are 111 multigraph kernels (by b=1..6: 1,7,20,36,30,17) and 211249 length assignments for cores through n=14. The census:

| n | connected 2-cores | connected graphs | with perfect matching (even n) |
|---|---:|---:|---:|
| 5 | 2 | 2 | - |
| 6 | 15 | 20 | 19 |
| 7 | 63 | 132 | - |
| 8 | 231 | 814 | 646 |
| 9 | 707 | 4495 | - |
| 10 | 1878 | 22950 | 13786 |
| 11 | 4487 | 109844 | - |
| 12 | 9868 | 499888 | 214183 |
| 13 | 20175 | 2179949 | - |
| 14 | 38942 | 9181185 | 2718372 |

No floating-point comparison is used to select maxima. Build with g++ -std=c++17 -O3 avm_rank4.cpp -o avm_rank4; run ./avm_rank4 4 14. Runtime roughly one minute on the research host, peak memory roughly 1 GB. Small-order evidence is exact, not sampling.

## Stronger odd 2-connected equality reduction

Recall E is the connected odd graphs all of whose maximal matchings leave one exposed vertex; R consists of graphs all of whose maximal matchings are perfect. Connected R graphs are even cliques or balanced complete bipartite graphs, as proved in [the odd-grammar manuscript](tricyclic-and-odd-grammar-agent24.md).

**Three-subdivision lemma.** Replacing any edge uv by a path of length four (three new vertices) increases the minimum size of a maximal matching by at most one. For any old maximal matching, if uv is selected, replace its edge bit 1 by 1001; if unselected, use 0100 when the right endpoint is covered, or 0010 when the left endpoint is covered (at least one is covered). These patterns keep the old endpoint coverage, add exactly one selected edge, and dominate every new edge. The lemma also holds for a designated edge of a multigraph, since parallel edges do not affect maximal matching sizes.

Now let G in E be 2-connected with c>=2, and suppress its degree-two chains. If a kernel path has length L>=4, shorten it by three, obtaining an even connected graph H (possibly with one duplicate edge when L=4). The lemma gives s(G)<=s(H)+1, while s(G)=(|H|+2)/2. Hence H's underlying simple graph is in R. If L>=5 the shortened path still has an internal degree-two vertex and the branch vertices still have degree>=3, without new duplicates. This is impossible because connected R graphs are regular. Therefore L<=4.

If a path has length four, shortening it gives either an edge of a connected R graph or a duplicate of an existing edge in one. Thus every such G is obtained from a connected R graph by replacing one edge by a length-four path or by adding an additional length-four path between the endpoints of an existing edge. Conversely both operations always give E: in a maximal matching on the new graph, the three internal vertices of the added path leave at most one uncovered (both outside internal vertices uncovered would force the middle to be covered without an available neighbor). The two original endpoints cannot both be uncovered, since the path would require covering its two outside internal vertices using only three internal vertices. For a clique, the original uncovered vertices thus number at most one. For balanced bipartite R, the original uncovered vertices must all be on one side (the only possible missing cross-edge is the two endpoints, which cannot both be exposed), and the difference between numbers uncovered on its two sides is the difference of the two endpoint-edge selections, at most one in absolute value. Thus at most two total vertices are uncovered, and odd order forces exactly one.

In all other cases every kernel path has length <=3. Since b<=2c-2 and e<=3c-3, such bases have order<=8(c-1), greatly improving the previous finite bound 26(c-1). The length-four cases are explicit: replacement preserves rank and addition increases it by one. The earlier finite path-DP and two cut-vertex rules remain exact; this new reduction eliminates all lengths>=4 from the nonexplicit census.

## Complete c=4 odd equality bases

[avm_odd_rank4.cpp](../sims/avm_odd_rank4.cpp) enumerates all 17 connected loopless biconnected c=4 kernels (by b=2..6: 1,2,5,4,5). It assigns all odd-order simple length vectors with lengths 1..3, sorted on parallel groups, and uses the exact endpoint-state path DP from the tricyclic manuscript. Every branch chooses unmatched or one incident path; for each pattern the sum of path table minima is the minimum maximal-matching size under that pattern. Reject if any pattern has sum<floor(n/2). Deduplicate the surviving length vectors by kernel automorphisms, with sorted parallel groups. Graph isomorphisms induce kernel automorphisms and vice versa, so this is exact. The run tested 38299 vectors and found 12 isomorphism types. The length-four lemma supplies exactly two further bases: replace an edge of K3,3 by a length-four path (rank 4), or add a length-four path between adjacent vertices of K4 (rank 3 increases to 4). These are all the length-four cases since the ranks of K_(2a) and K_(a,a) are (2a-1)(a-1) and (a-1)^2.

The 14 odd 2-connected rank-four bases (graph6 representatives) are:

- n=5: D~K, D]{.
- n=7: F^o_g, FFyJ?, F[|?g, F~_IG, F]ogo, F^d@G, FFz@G, FLr_o, FS|a_, FNy?W.
- n=9: HInC?Ko, HBzc?CP.

All 14 were independently generated and checked directly by maximal-matching enumeration; they are pairwise nonisomorphic by canonical adjacency code. The C++ short-length census also reproduces six rank-three short bases (the seventh is K4 with an edge replaced by a length-four path). Combining with lower-rank bases and rules A/B of the odd grammar gives all odd tetracyclic equality graphs, at every order.

Thus c=4 is completely solved at the candidate level, including both extrema and all equality classes. General-rank odd equality reduction is much stronger; general small even maxima and intermediate/dense minima remain partly open. No verified-count increment.
