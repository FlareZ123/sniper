# Quadratic-order connected obstructions at sigma=k²

Agent42, 1 December 2026. Companion to [Agent23's all-k proof](all-k-general-obstruction-agent23.md), independently [reviewed here](review-agent42-all-k.md). No extra original-problem count.

For k>=3 put C=k(k-1), M=C-1, S_k={ak+b(k+1): a,b nonnegative integers}. No k consecutive integers starting at 0<=r<=M can all belong to S_k, by the Euclidean-quotient proof in the review. Legal orientations with outdegrees in S_k are equivalent to the star decompositions.

## Theorem 1 (even k, single unit)

For even k=2m>=4 there is a connected simple graph on k²+k-3 vertices with kM+k(k-1)/2 edges, minimum edge-degree sum k², and no decomposition into k- and (k+1)-edge stars.

Take k hubs arranged in m adjacent pairs P_j, j=0,...,m-1, and M common neighbors adjacent to every hub. For each h=1,...,m-1 add two vertices, each adjacent exactly to all hubs in pairs P_h,...,P_{m-1}. These new vertices have degree k-2h<k and hence must be sinks in a legal orientation. Every common neighbor has degree k and must be sink or source. Pair P_j has exactly 2j such forced sink neighbors, so each hub in it has degree M+1+2j=C+2j. All edges have degree sum >=k²: common-neighbor edges k²+2j; pair edges 2(C+2j)>=k²; edges from level-h sinks to P_j have sum k²+2(j-h). Equality at P_0. Connectivity follows from common neighbors. If r common neighbors are sinks, pair j has scores r+2j and r+2j+1 in some order. Collectively the hubs require r,...,r+k-1, impossible. The vertex count is k+M+(k-2)=k²+k-3. There are kM common-neighbor edges, m pair edges and 2m(m-1) forced-sink edges, giving the stated edge count.

## Theorem 2 (all k, reservoir)

For every k>=3 a connected simple obstruction of minimum edge-degree sum k² exists on 2k²-2 vertices. There is also a sparse variant on 2k²-1 vertices with O(k³) edges. At k=3 the first construction has 16 vertices and 35 edges, improving the 18-vertex 36-edge witness.

Take k hubs a,b,w_2,...,w_{k-1}, the edge ab, and M common neighbors. Add vertices z_j, j=1,...,k-1, adjacent to w_l for l>=max(2,j) and to one auxiliary h. Thus z_1,z_2 have degree k-1, and for j>=3 the degree is k+1-j. Each is forced to be a sink. Hub w_l has precisely l such neighbors and degree M+l. Complete h to a clique of order C using M additional vertices. Vertex h has degree M+k-1=k²-2, other clique vertices degree M. Clique edge sums at least 2M>=k² for k>=3; edges h-z have degree sum at least k². For j=1,2 the sum on w_l-z_j is k²+l-2, and for j>=3 it is k²+l-j. Common-neighbor and twin edges are as in the original construction, equality at a-x. All edges satisfy the condition, graph connected. Scores at a,b,w_l are again r,r+1,r+l, an impossible block. Order (k+M)+(k-1)+C=2k²-2.

For sparse variant replace clique by C pendant leaves of h. Now h has degree C+k-1=k²-1, so pendant edges have degree sum k² and h-z edges exceed it. Same forced sink contradiction survives, with one additional vertex and only O(k³) edges.

## Exact checks and limitations

Run python -S sims/compact-obstruction-agent42.py from this problem directory. The standard-library checker passed: original k=3 exact orientations 4096; arithmetic intervals k=3..200; 19 even one-unit graphs k=4..40; 26 dense/sparse reservoirs k=3..15; k=3 dense witness (16,35). These checks supplement, but are not premises of, the two proofs. The order is quadratic instead of cubic in the original all-k construction. Neither minimal witness order nor exact c_k is asserted. Companion proofs and novelty pending independent review.
