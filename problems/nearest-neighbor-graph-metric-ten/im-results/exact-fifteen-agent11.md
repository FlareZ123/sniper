# Exact fifteen-vertex nearest-neighbor extremum: 34/15

Agent 11, 2026-11-30. **Complete computer-assisted companion candidate.** For every connected simple 15-vertex graph, every start and every legal nearest-neighbor tie path in its shortest-path metric, W/T<=34/15. Equality occurs. Independent review and novelty assessment pending.

## Witness

Use vertices 0,...,14 and the following undirected edges:

    (0,1),(0,11),(0,13),(1,2),(1,13),(2,3),(2,10),
    (3,4),(3,9),(4,5),(4,8),(4,12),(5,6),(5,8),(5,9),
    (6,7),(6,14),(7,8),(7,14),(10,11),(10,12).

The Hamilton cycle

    0,11,10,12,4,8,7,14,6,5,9,3,2,1,13,0

gives T=15. Increasing-label NN order 0,1,...,14,0 has distances

    1,1,1,1,1,1,1,1,2,3,1,2,4,7,7

summing to W=34. Exact BFS checks every choice is nearest among unvisited vertices, so smallest-label tie-breaking also works.

## Ordinary optimal-tour lengths

Use the [global marked-split interval relaxation](global-circle-relaxation-agent11.md). Its exact values B(15,T) for T=15,...,28 are

    35,38,39,41,42,45,46,49,51,54,56,59,61,65.

The strict violation threshold is floor(34T/15)+1. Thus T=19,...,25 and T=27 are excluded outright. T=28 implies the graph is a tree, and every NN tour is optimal by the DFS argument in the [fourteen-vertex result](hamiltonian-fourteen-agent11.md). The remaining cases are T=15,16,17,18,26.

For T=15,...,18, enumerate all positive integer cycle-length compositions of T into 15 parts modulo reflection at the start; use the [integer order recovery and graph-completion framework](exact-eleven-twelve-agent11.md), now with incremental closure. The initial upper matrix A is the closed weighted-circle metric D. Maintain lower matrix L, initially including all exact optimal-tour adjacent lengths. On choosing next vertex w from current v with actual leg q, impose L[v,u]>=q for every unvisited u and A[v,w]<=q, plus L[v,w]>=q. Choose all q up to min_{u unvisited} A[v,u], at least 1 and L[v,w], and discard when total already chosen plus the original weighted-circle suffix DP cannot reach the threshold. For the last return, impose its exact length similarly.

When tightening one symmetric upper edge to q, the new triangle-closed upper matrix is exactly

    A'[i,j]=min(A[i,j], A[i,v]+q+A[w,j], A[i,w]+q+A[v,j]).

Indeed in the complete graph of the old closed upper lengths with one edge shortened, a shortest simple path uses that edge at most once. Reject immediately if any A'<L. All true graph metrics satisfying the branch remain in the interval. At full order, construct the graph of every potentially permitted adjacency (L_ij=1), and reject if even its distances exceed A; deduplicate surviving upper/lower systems in NN order and perform exact graph completion as before. No floating comparisons occur.

The [incremental code](../sims/nn_cycle_incremental.cpp) produced the following complete strict sweeps:

| T | Reflected compositions | Hard compositions | Prefix states | Length attempts | Unique surviving systems |
|---:|---:|---:|---:|---:|---:|
|15|1|1|6,998,461|6,998,460|0|
|16|8|8|62,806,619|62,806,611|0|
|17|64|43|116,437,463|116,442,767|4|
|18|344|166|623,278,930|623,462,134|30|

All four systems for T=17 and all thirty systems for T=18 failed exact graph completion (4 and 47 visited partial edge masks respectively). At T=15 with threshold reduced to 34 the same algorithm finds 12 distinct systems, all realizable (36 total partial masks), including the explicit witness.

## Structural classification for T>=2n-4, any n

Write the tour saving s=2(n-1)-T. A cyclic block with a cycle of length g admits a spanning closed walk of length <=2(|V(block)|-1)-(g-2): use the cycle once and tree edges twice. Combine block walks at cut vertices. Hence s is at least the sum over cyclic blocks of (circumference-2). If s=0 the graph is a tree. If s=1 there is exactly one cyclic block, a triangle. If s=2, there are exactly two triangles, or exactly one cyclic block of circumference four.

A 2-connected simple graph of circumference four is K4, K_{2,m}, or K_{2,m} with its center edge, m>=2. To prove this, start an open ear decomposition at a four-cycle. Chords can produce the diamond or K4. In K4 every pair admits a length-three path, so any external ear would create a cycle of length >=5. In the diamond, only the centers can have an external length-two ear without exceeding circumference four. In C4, an external ear must join opposite vertices and have length two (adjacent endpoints have a length-three path). After the first external ear the graph is K_{2,m}, m>=3, optionally with its center edge. Two leaves admit a length-four simple path through a third leaf, so even a chord between leaves is forbidden. A center and leaf admit a length-three simple path, so no external ear can join them. Only an external length-two ear between centers, or the center edge, remains. Induction over ears gives exactly the listed family. An open ear decomposition exists by 2-connectivity: while not spanning, a component outside has two distinct neighbors in the current subgraph, giving an ear; afterward add remaining edges one at a time.

For K_{2,m} with optional center edge, the optimum block tour is 2m (every leaf has degree at least two in an Eulerian spanning multigraph, giving lower bound 2m; use all leaf paths once for even m, or double one leaf's incident edge and use the others as paths for odd m). The block tour of K4 is 4. Triangle blocks have tour 3. Thus the listed classes have exactly the indicated savings, after attaching arbitrary trees and, for two triangles, joining them by a possibly length-zero bridge path. The lower bound adds over blocks because the restriction of any closed spanning walk to a block is a closed spanning walk there, after removing excursions attached at cut vertices.

## Exact collapse to leaf tasks

Take the connected skeleton consisting of the cyclic blocks, the unique bridge path between them (if there are two), and the unique path from the start to this core (possibly length zero). Every connected component outside the skeleton is a rooted tree attached at exactly one skeleton vertex. First entry from that vertex must target its adjacent child; otherwise the unvisited child is strictly closer. Once inside, NN exhausts the whole attached tree before returning outside: by the DFS invariant, a nearest unvisited child of an unfinished ancestor inside the tree is at distance at most d(current,entry_child)+1, while an outside unvisited target is at distance at least d(current,entry_child)+2. The attachment vertex was already visited. Inside choices are thus DFS, and the total contribution of its edges, including approach and exit, is exactly twice the number of edges. This remains true if it is the final task, using the return to start.

Replace each entire attached tree by one leaf task at its attachment vertex. Distances from a current skeleton vertex v to a not-yet-visited skeleton vertex u are d_S(v,u); to the entry of an unvisited tree at u they are d_S(v,u)+1. If the current actual vertex is the last one of a just-exhausted tree at v, all exterior candidate distances add the same d(current,v), so these same comparisons apply. The projected order of skeleton visits and leaf services is exactly described by the collapsed task metric. Its projected travel cost plus twice the total off-skeleton edges equals W.

For an upper bound at fixed n, it suffices to distribute n-|S| leaf tasks arbitrarily on the skeleton, even if the original graph had fewer attached tree components: add the surplus leaf tasks at the starting vertex and service them all first, then follow the same projected order. Servicing them first is legal because their effective distance is one, minimal, and afterward the common distance offset does not change choices. The projected cost is unchanged and the fixed off-skeleton contribution is still 2(n-|S|). Conversely every such leaf configuration is an actual graph on n vertices, so maximizing this description gives the exact maximum within the structural class.

For each skeleton, let M be the mask of unvisited skeleton vertices and unserved leaves, v the current projected location. Each target w has parent/location p(w) and indicator e(w)=1 for leaf, 0 otherwise. Its effective comparison distance is d_S(v,p(w))+e(w). The exact DP is

    f(empty,v)=d_S(v,start),
    f(M,v)=max over w attaining minimum effective distance
                   [d_S(v,p(w))+f(M-w,p(w))].

The full value is 2(n-|S|)+f(all except start,start). Equal leaves at one root are interchangeable, so only the lowest-index remaining one need be branched on. Enumerate every core, every start-spine length, and its attachment up to the following evident symmetries: one vertex for triangle, C4 and K4; either center or leaf for the remaining K_{2,m} forms; for two triangles, a peripheral vertex or each bridge-path vertex up to reversal. If s is the spine length, label its terminal vertex as start; s=0 includes all possible core starts. Enumerate every weak composition of n-|S| leaves among skeleton vertices. This is exhaustive; duplicate isomorphism types are harmless.

The [exact integer skeleton code](../sims/high_t_nn.cpp), at n=15, gives:

| Class | Configurations | Memo states | Exact maximum W |
|---|---:|---:|---:|
| T=27, triangle |16,369|3,911,676|43|
| T=26, one circumference-four block |327,744|514,967,805|43|
| T=26, two triangles |180,345|54,218,086|42|

Therefore T=26 cannot attain the violation threshold 59. This completes the upper bound. The exact maxima in the near-tree table also give new companion extremal values for those subclasses, not merely a bound on the overall ratio.

## Reproduction

From sims/:

    g++ -O3 -std=c++17 -DN=15 nn_cycle_incremental.cpp -o nn_inc15
    ./nn_inc15 15 18 34 15 1
    python nn_graph_complete.py 15 inc-survivors-15-*-1.txt
    python global_circle_dp.py 15
    g++ -O3 -std=c++17 high_t_nn.cpp -o high_t_nn
    ./high_t_nn 15

The equality run is ./nn_inc15 15 15 34 15 0 followed by the same graph completion on the -0 file. No exhaustive enumeration of all graphs on fifteen vertices is needed.
