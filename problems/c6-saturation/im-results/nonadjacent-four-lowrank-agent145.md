# Nonadjacent four-ear: five neutral four-links and low-rank far-profile bounds

Agent 145, issue #5989, 2026-12-15. **Author-level structural reductions; independent mathematical and computational review pending.** No original-solution count change.

## Scope and notation

Use the nonadjacent maximal pure four-ear x-p-q-r-y and exterior component P of [A143](nonadjacent-four-far-agent143.md). The hubs have distance three. A marks are the exterior core vertices adjacent to exactly one hub (hue X or Y); B and Z are core vertices at distance two and three respectively. Far vertices F are Z and leaves supported at B, with f=|F|. Write r(P)=|E(P)|-|V(P)|+1 for the exterior component rank, unchanged by stripping its leaves. Distinct far vertices are adjacent or joined by a simple five-edge path wholly in P: a witness through a hub would require at least six edges.

## Five neutral four-links

A zero-cost length-four connector of A143 is a pure four-edge path a-u-v-w-b between distinct marks, with interiors in B,Z,B of core degree two. Its endpoint hues are opposite, since equal hues give a two-path via their common hub and hence C6. **There are at most five such links, assuming distinct endpoint pairs**, in particular in a minimum-rank counterexample with A121's no-parallel-four-ear reduction.

Distinct endpoint pairs are disjoint even if their marks have core degree two. If a-u-v-w-b and a-u'-v'-w'-c share just a, a five-path from u to v' is impossible: exits cost 1 or 3 for u and 2 for v'. Both exiting through a gives only three edges; a and c require a forbidden two-path between the second link's endpoints; b and either endpoint require zero additional edges despite distinct endpoints. Parallel links force adjacency of their endpoints by midpoint saturation, so these endpoints would both be branches, where A121's no-parallel reduction applies.

For any two disjoint four-links, a five-path between midpoints uses two edges at each end and exactly one edge between endpoint pairs. Write each pair (a_i,b_i) in hues X,Y. The X-Y edges among marks form a star: two disjoint edges give a C6 using the two hubs. A bipartite graph with no two disjoint edges has a common endpoint to all edges. Within either hue, no simple four-edge path is possible, since its endpoints share the hub.

Suppose there are six pairs. Retain one inter-pair edge for each pair of pairs. If cross-hue edges remain, name their common endpoint a_0, exchanging hues if needed; otherwise take any pair as index zero. On indices 1,...,5, color K5 by the chosen hue of each edge. Neither color has a spanning path. Such a two-coloring is a full star on four leaves, possibly with an extra leaf edge, and its complement K4 or K4 minus an edge on those leaves. For a proof choose a color with at least five edges. If disconnected it has four vertices with at least five edges and an isolated vertex, all other component partitions allowing at most four edges. If connected, a longest path has four vertices v1,v2,v3,v4: a connected graph on five vertices with longest path on at most three vertices is a star (every vertex outside a longest two-edge path attaches only to its middle; any edge between outside vertices or between path ends extends that path). The fifth vertex must be adjacent to exactly one of v2,v3, and not to the ends, or there is a spanning path. Reflect to make it adjacent just to v2. Edges v1v3 or v1v4 would yield a spanning path, so the sole possible additional edge is v2v4. Since the graph has at least five edges it is a star with one extra leaf edge.

Let L be the four leaves, c the star center. The dense hue contains K4 minus at most one edge on L; adding a dense-hue edge from index 0 to a member of L extends a Hamilton path on L starting at that member, giving a forbidden five-vertex path. The sparse hue allows at most one edge from 0 to L: two neighbors u,v give a forbidden path w-c-u-0-v for a third leaf w. Thus at least three chosen edges from 0 to L must be cross-hue edges a_0 b_i. In hue Y any two distinct leaves b_i,b_j have a simple four-path within Y plus hub y: in the dense case use b_i-b_k-y-b_l-b_j with the two other leaves k,l ordered to avoid the one possibly missing edge; in the sparse case use b_i-b_c-b_k-y-b_j with a third leaf k. Two cross-hue edges to a_0 now complete C6, contradiction.

This all-order proof needs no external extremal-number table and improves the earlier ten-pair global allowance specifically for these neutral links, not for arbitrary four-ears.

## Bad-terminal restrictions

In the minimum-rank setup let H=G minus p,q,r, and a be a bad X mark (no five-path in H to y), as in [A25](nonadjacent-four-cut-agent25.md). There is **no simple four-path inside the exterior component from a to any distinct mark**: adjoining the endpoint's hub closes C6 if it is x, and supplies the missing five-path to y otherwise. Consequently no bad mark is an endpoint of a neutral four-link. Every mixed-hue two-path among marks and B must contain all bad marks, since adjoining hubs yields an exterior four-path. With a bad X mark, every mixed-hue B multiport has exactly that mark as its X-side neighbor (two bad X marks rule out any mixed B multiport). If a-B1-z-B2-b is a four-path via a far core vertex and two different B vertices, b cannot be a distinct mark. These are necessary, not sufficient, saturation conditions.

## Rank-kernel profiles, without an original-order bound

More generally let P be any connected finite simple C6-free graph and F a vertex set in which each distinct pair is joined by an edge or a simple five-edge path. Then f<=2 for bipartite P; f<=4 at rank one; f<=7 at rank two, improving to 6 for the figure-eight or dumbbell core.

For bipartite P the witnesses require opposite colors. Otherwise let K be the 2-core of P, not of G. It is connected and has the same rank. Every component outside K is a tree attached at a unique root of K. Give each vertex profile (u,h) of its root and tree depth (h=0 for u itself). Same-root paths are unique within the rooted tree, of parity h+k. Thus at most two members of F per root, of different depth parity, and profiles are injective on F. If f>=3, at least two roots are occupied, so each member has a distinct-root partner and depth at most four. Between different roots u,v a compatible witness requires a simple path length L in K with h+k+L in {1,5}. For equal roots, a necessary condition is some l in {1,5} with |h-k|<=l<=h+k and h+k-l even. This permits any feasible lowest common ancestor, a safe overapproximation. Occupied profiles form a clique in the finite graph with these edge tests.

Rank one: K is a cycle. Three members of F yield an odd closed walk of length <=15 by concatenating their three witnesses. Every odd closed walk contains an odd simple cycle no longer than the walk (split at repeated vertices and retain an odd subwalk). Thus K is an odd cycle of length 3,5,7,9,11,13,15.

Rank two: sum over K of degree minus two is 2. Suppressing degree-two chains gives either one degree-four vertex with two loops (figure-eight), two degree-three vertices with three parallel edges (theta), or two degree-three vertices joined by a bridge with one loop at each (dumbbell). This is exhaustive: with two degree-three vertices the edge multiplicity between them is one or three, and loops count twice toward degree.

**Uniform compression:** for any rank >=2, a core chain of length L>=16 cannot contain an occupied root at along-chain distances >=6 from both ends if f>=3. Otherwise every other occupied root is within five along that chain of the first, since a short witness from the first cannot reach either end. Their direct along-chain distances are at most ten. A simple path of length <=5 between two such roots leaving the chain would travel via both ends (the same end may serve as both ends only for a loop) and, together with the direct interval, form a cycle containing the entire chain. The resulting cycle would have length <=15, impossible. Same-root paths cannot leave their tree. All witnesses would lie within the same interval-tree with its attached rooted trees, and parity would allow at most two members. Therefore occupied roots on a chain of length >=16 lie within five of an end. Replace all lengths >16 by 16, mapping those two endpoint neighborhoods isometrically; the new gap has length >=6. Every simple path of length <=5 between occupied roots is preserved, including paths involving branch vertices or loops: it cannot traverse the unoccupied middle gap. The compressed graph remains simple and C6-free, since any new cycle traversing a shortened chain would have length >=16. It may change parity globally, but the preserved odd-path witnesses of f>=3 force it to be nonbipartite. This applies to bridges as well as cyclic chains, and imposes no bound on original order.

We can enumerate lengths <=16 in each rank-two type, discarding cycles of length six and bipartite cases. For theta order the three lengths, require the second >=2, reject any pair sum six or all three lengths of the same parity. For the other types order the loop lengths, require each >=3 and unequal to six, and require an odd loop. The dumbbell bridge length ranges from 1 to 16.

## Exact replay and implications

[far_rank145.cpp](../sims/far_rank145.cpp) constructs every subdivided core above, enumerates simple path lengths 1,...,5 by visited DFS, constructs the compatibility graph, and decides cliques by exhaustive increasing-index branching. Each recursive candidate list is intersected with the selected vertex's later neighbors; the sole size pruning is when fewer candidates than remaining clique vertices exist. The global maximum starts at two and is increased until no larger clique exists on each tested core. No graph library or random sampling. Local C++17 result:

| Core | Nonbipartite C6-free cases | Maximum profile clique |
|---|---:|---:|
| Unicyclic | 7 | 4 |
| Figure-eight | 70 | 6 |
| Dumbbell | 1120 | 6 |
| Theta | 544 | 7 |

Maxima refer to the relaxation, not to realized far sets in saturated graphs. The executable emits a witness profile for each maximum. Compile with g++ -std=c++17 -O3 -Wall -Wextra and run. The same maxima were obtained with cap 26 (210,5460,2314 rank-two cores respectively), before tightening compression to 16.

With A143's |P|<=5d+3+6f and the A25 near-component census, D(G)<=1 implies d<=6 for the sole exterior P and d<=0 if a near component is also present. At rank one, |P|<=57 (sole) or <=27 (multiple), f<=4. At rank two, |P|<=75 or <=45, f<=7; figure-eight/dumbbell improve to 69 or 39. This is a finite **rank-kernel profile census**, not a scan of bounded-order saturated graphs. It restricts but does not close the low-rank cases. The profile theorem also applies to the distinct leafed no-direct fan problem whenever all far witnesses stay in P.

Remaining: exploit the bad-terminal restrictions and the rank-profile classification to finish small-rank f>=2 cases; control higher-rank positive connectors. No original solution claimed.

**Subsequent strengthening:** [odd-unicyclic exclusion](nonadjacent-four-rankone-agent145.md) removes every rank-one f>=3 far component in a minimum-rank residual (both sole and multiple), using a rooted-forest charge/matching bound and exhaustive short-witness extension. The rank-two bounds here remain applicable.
