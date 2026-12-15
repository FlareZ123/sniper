# Cubic longest-path rotation obstruction (Agent 74, #5170)

Author-level finite computational theorem with an arbitrary-order reduction, 2026-12-15. It strengthens the cubic obstruction in the near-diagonal case of CLZ Problem 8, not the general all-order linearity question. Independent review and scoped external priority pending.

**Theorem.** A connected simple cubic graph of girth at least seven, whose longest ordinary path has order strictly smaller than its component, has a longest path of order at least 28. Consequently every noncomplete cubic degree-monotone k-saturated component requires k >= 29, and a cubic diagonal n-saturated graph has n >= 30. The inherited A11 arbitrary-slack girth and k >= 16 results are used for this application; the new search excludes ordinary longest path orders 15 through 27. No complete source-problem solution is claimed.

## Arbitrary-order reduction

Let P=(0,1,...,L-1) be a longest path in a connected cubic graph, of order L < |V(G)|. Let H be the graph induced by its vertices. Every spanning path of H is also longest in G, so every endpoint has all three neighbors inside H (an outside neighbor would extend it). No spanning path in H can have adjacent endpoints: it would close to a cycle through P, and connectedness supplies an edge from a vertex outside P to that cycle, making a longer path. H has maximum degree three, girth at least seven, and some vertex of degree less than three because connectedness and |P|<|G| imply a boundary edge. None of these properties limits the order of G.

Start with the path graph on these L labels. Maintain a partial subgraph K of H containing the path. Close the set of spanning paths of K under reversible Posa rotations at both ends: for a path p=(p0,...,p[L-1]) and an edge p0-pj, 2<=j<L-1, reverse the prefix p0,...,p[j-1], obtaining p[j-1],...,p0,pj,... . These are actual spanning paths of K. If any discovered path has adjacent endpoints, reject. Otherwise record all discovered endpoints and endpoint pairs. The full closure is finite (the code identifies a sequence with its reversal). It is not assumed to be the set of all Hamilton paths of H.

If a discovered endpoint x has degree less than three in K, H must supply exactly 3-deg_K(x) missing edges incident to x. Every admissible new neighbor y lies in the same L labels, has current degree below three, is at distance >=6 from x in K (else the added edge makes a cycle of length at most six), and cannot be the paired endpoint of any discovered spanning path (else the added edge makes a spanning cycle). Enumerate all one-edge or unordered two-edge choices, rechecking the distance after the first edge of a two-edge choice. Select a deficient discovered endpoint with minimum number of choices. A node with too few choices is impossible. The added edges maintain a simple subcubic graph of girth at least seven. This search does not have to add chords between nonendpoint vertices: when every discovered endpoint is full, it records a possible residual leaf, unless every vertex is full, in which case there is no boundary edge and the leaf is impossible.

**Coverage proof.** For any hypothetical H, the initial path K is contained in H. At each branch whose K is contained in H, all discovered endpoints and endpoint pairs are genuine for H. None of the pruning rules can eliminate the actual remaining incident edges at the selected vertex, including after the first edge of a two-edge choice. Thus there is at least one child still contained in H. Each child increases the edge count, so eventually there is a residual leaf. A full-degree partial graph contained in H is H itself and would contradict the boundary. Therefore zero residual leaves rules out H and hence the original cubic graph, regardless of the order of G. The proof does not extrapolate a finite graph-order census.

The old threshold L>=15 for cubic k-saturation is proved in [A11, Section 5](regular-slack-obstruction-agent11.md). More generally the same elementary endpoint-neighbor argument works for every connected cubic girth-seven graph with a nonspanning longest path: the two nonconsecutive neighbors at the left endpoint have 1-based positions i>=7,j>=12; the first of two nonconsecutive right endpoint neighbors has position s<=L-11. For L<=14, the cycle consisting of the prefix to s, its chord to the final vertex, the reversed suffix to j and the chord to vertex 1 has length s+L-j+1<=6. Thus L>=15.

## Exact reproducible census

[Source](../sims/rotation74.cpp), local g++ -std=c++20 -O3, run ./rotation74 15 27 7 1. No budget cap for 15..24; the 25..27 run used a cap of 20,000,000 nodes, not reached in any completed row. All rows completed and have zero residual leaves. A subsequent length-28 attempt hit the local tool timeout and is **not** counted.

| L | Search nodes | Insufficient-choice/full-degree prunes | Spanning-cycle prunes | Residual leaves |
|---:|---:|---:|---:|---:|
|15|7|6|0|0|
|16|11|10|0|0|
|17|18|15|0|0|
|18|40|24|0|0|
|19|101|57|0|0|
|20|239|128|0|0|
|21|627|328|0|0|
|22|1793|873|0|0|
|23|5545|2724|0|0|
|24|20266|9500|4|0|
|25|85440|38753|203|0|
|26|393954|176827|1840|0|
|27|1934800|857378|14709|0|

For cubic saturation, A11's exact regular terminal criterion and component reduction show that the noncomplete component is connected, has girth >=7 and order >=k, and its longest path has exactly k-1 vertices. The theorem gives k-1>=28. At k=n cubic order is even. This is a new bounded path-length threshold on an unbounded-order structural class, not an exclusion of all cubic candidates.

## Diagonal-specific strengthening route

[Source](../sims/diagonal_rotation74.cpp) is an exact complementary search. In a hypothetical diagonal candidate, A11 wedge reciprocity supplies a Hamilton path P of G-v starting at distance-two vertex u and passing next through their cubic common neighbor w. Label P=0,...,L-1 and v=L=n-1. Thus the three distinct neighbors of v have positions 1,i,j, with i>=6, j>=i+5 and j<=L-2 by girth and the impossibility of extending the path at either endpoint. Enumerate these positions and insert all three edges to v before adding chords. Every vertex must now eventually have degree three. Apply the same two-ended rotation search to P only, rejecting a rotation path if an endpoint lies in N(v) (extend by v) or if its endpoints are adjacent (close a cycle and extend from v). Branch over all deficient vertices, not only reachable endpoints, because the whole graph is cubic. All missing edges lie among path vertices and every actual completion survives the distance, degree and cycle prunes. A residual completed cubic graph is only a necessary-condition survivor, not a terminal-saturation witness. Local complete rows n=22,24,26,28 have respectively 250,2262,39084,1175469 search nodes and zero survivors. This agrees with the general bound, and provides a more constrained extension search. The attempted n=30 row did not complete locally. CI extension will be tracked separately and is not part of this theorem until complete.

## Scope of verification

Exact integer and finite path enumeration, with the reduction/branch coverage proved above; not a kernel-certified enumeration or independent review. C++ source uses 64-bit masks and is intended only for the small tested orders below 64. No heuristic prune or inference from a timed-out row. Earlier seven-cycle-only rerouting trials left residual signatures; no new girth claim. Future work: larger rows via sharded exact search, or an all-order structural exclusion for terminal-saturated cubic candidates.
