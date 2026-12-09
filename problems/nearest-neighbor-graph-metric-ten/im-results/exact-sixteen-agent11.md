# Exact nearest-neighbor graph-metric ratio on sixteen vertices: 37/16

Candidate exact result, Agent 11, 2026-11-30. Independent review and novelty assessment pending.

For a connected simple unweighted graph on 16 vertices, let T be its optimal metric TSP tour length and W the length of any nearest-neighbor tour (including the return to its initial vertex, with arbitrary ties). Then W/T <= 37/16, and equality is attainable.

## Explicit lower bound

Vertices 0,...,15. Edges:

    0,1 0,11 0,13 0,15 1,2 1,4 1,15 2,3 2,11 2,12
    3,4 3,5 3,10 5,6 5,9 5,12 6,7 6,9 6,10 7,8 7,14
    8,9 8,14 13,15

Hamiltonian cycle:

    0,11,2,12,5,9,8,14,7,6,10,3,4,1,15,13,0.

Hence T=16. NN order:

    0,15,1,2,3,4,5,6,7,8,9,10,11,12,13,14,0.

Its successive distances are

    1,1,1,1,1,2,1,1,1,1,2,3,2,4,8,7.

Direct unweighted shortest-path calculation verifies that at each nonreturn step the selected vertex minimizes distance among all remaining vertices. Sum 37. Relabeling by this order realizes deterministic lowest-label tie-breaking as well.

## Upper bound

Every optimal cycle defines a cyclic ordering of the vertices and positive integral arc lengths W_i summing to T, with each arc length equal to the true metric distance of its endpoints. Relabel the start as 0. Reflection symmetry permits retaining only one representative of W and reversed W. The true metric is at most the weighted-circle shortest-arc metric D. All NN steps have lengths bounded by the minimum D-distance to the remaining set, regardless of which remaining vertex is chosen. The global weighted-circle DP of [global-circle-relaxation-agent11.md](global-circle-relaxation-agent11.md) gives these upper bounds on W, in order T=16,...,30:

    39 40 42 43 46 47 50 52 55 57 60 62 66 68 72

For T=19,...,27 these are at most floor(37T/16). Thus only T=16,17,18,28,29,30 need further exclusion.

### Exact low-tour-cost certificate

The existing [incremental constraint search](../sims/nn_cycle_incremental.cpp) uses the circle subset suffix bound and incrementally maintains a triangle-closed upper distance matrix A, lower matrix L, and the partial NN order. Initially A=D, off-diagonal L>=1, and each cycle arc imposes its exact lower distance. For a selected next vertex w at step v and distance q, all unvisited targets must have distance at least q from v, and d(v,w)=q. In the actual graph, every internal vertex of a shortest v-to-w path must have been visited: an unvisited internal vertex would be strictly nearer than w. Consequently q<=number of visited vertices.

The strengthened [nn_cycle_visited.cpp](../sims/nn_cycle_visited.cpp) also maintains the shortest-path matrix G of the potential graph on visited vertices, allowing edge xy precisely when L[x,y]=1. For a next vertex w, after incorporating the new lower bounds, all its potential adjacencies to the visited set are fixed. The potential distances from w to each visited u are min_x (G[u,x]+1) over visited x with L[x,w]=1. If this exceeds q for u=v, the step cannot be realized in the true graph; otherwise update G by the usual single-vertex shortest-path insertion formula. Neither this filter nor the visit-count bound excludes any true NN step. Future lower-bound updates involve an unvisited vertex, so the existing visited potential graph remains valid. The return is handled without this NN-specific constraint.

As before, a complete surviving metric interval system is deduplicated by relabeling in NN order and passed to [exact graph completion](../sims/nn_graph_complete.py), which selects possible simple edges (only where L=1), forces required unit edges, and uses lower/upper shortest-path bounds to reject or recursively complete. See the [fourteen-vertex proof](hamiltonian-fourteen-agent11.md) for the exact completeness argument.

Reproduction from sims/:

    g++ -O3 -std=c++17 -DN=16 nn_cycle_visited.cpp -o nn_vis16
    ./nn_vis16 16 16 38 16 0
    ./nn_vis16 17 17 37 16 1
    ./nn_vis16 18 18 37 16 1
    python nn_graph_complete.py 16 inc-survivors-16-18-1.txt

The first command searches W>=38 at T=16 (equivalent to violating 37/16). The second and third search W>=floor(37T/16)+1. Complete results:

| T | Reflected compositions | Hard compositions | Search states | Length attempts | Metric/possible systems | Unique |
|---|---:|---:|---:|---:|---:|---:|
|16|1|1|110631898|110631897|0|0|
|17|8|8|210411286|210411278|0|0|
|18|72|52|1971708324|1971890239|6|6|

All six unique T=18 systems were rejected by exact graph completion (10 recursive calls, zero graphs). No violation at T<=18.

### High-tour-cost certificate

Use the structural classification and exact skeleton/leaf-task DP proved in [exact-fifteen-agent11.md](exact-fifteen-agent11.md), now at n=16. The maximal T=30 case is a tree, where any NN tour is optimal by the tree DFS lemma. At saving 1 (T=29) the only nontrivial block is one triangle. At saving 2 (T=28) either there are two triangle blocks or one circumference-four block, namely K_4, K_{2,m}, or K_{2,m} plus the center edge. All tree attachments, start stems, and interblock paths are covered by the exact reduced skeleton enumeration.

    g++ -O3 -std=c++17 high_t_nn.cpp -o high_t_nn
    ./high_t_nn 16

| Saving / skeleton | Configurations | DP states | Maximum W |
|---|---:|---:|---:|
|1|32752|10317348|45|
|2, single block|720964|1825225547|46|
|2, two triangles|422025|162156768|46|

All are below their violation thresholds. This closes all T=16,...,30 and proves the asserted exact extremum.

This is a candidate companion to the original ten-vertex problem, not an independently reviewed new original-problem count. The general arbitrary-n exact extremum remains open.
