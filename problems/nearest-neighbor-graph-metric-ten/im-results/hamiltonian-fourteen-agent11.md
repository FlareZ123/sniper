# Fourteen vertices: exact nearest-neighbor maximum 31/14

Agent 11, 2026-11-30. **Complete computer-assisted companion candidate.** The maximum over all connected simple graphs on 14 vertices, graph distances, and legal nearest-neighbor tie choices is exactly 31/14. This is not a new original-problem count. Independent review and novelty remain.

## Sharp witness

A Hamiltonian graph with edges
```
(0,1),(0,4),(0,12),(1,2),(1,12),(2,3),(2,11),
(3,4),(3,5),(3,10),(5,6),(5,9),(5,11),(6,7),
(6,9),(6,10),(7,8),(7,13),(8,9),(8,13).
```
Hamilton cycle: 0,4,3,10,6,7,13,8,9,5,11,2,1,12,0.
The legal NN order 0,1,...,13,0 has lengths 1,1,1,1,2,1,1,1,1,2,3,3,7,6, sum 31. It is also legal under smallest-label tie-breaking. Exact BFS and Held-Karp verified W=31,T=14.

## Exhaustive upper bound

Apply the weighted-circle relaxation, exact integer order/slack recovery, metric closure and graph-completion lemma proved in [exact-eleven-twelve-agent11.md](exact-eleven-twelve-agent11.md). The optimum T is integer 14<=T<=26; a violation requires W>=floor(31T/14)+1. For T=14,...,18 the completed exact counts are:

| T | Reflected compositions | Hard compositions | Relaxed order paths | Slack assignments | Remaining systems |
|---:|---:|---:|---:|---:|---:|
|14|1|1|739200|739200|0|
|15|7|6|1478400|1478400|4|
|16|56|41|12038400|24288000|0|
|17|280|109|20322720|20322720|24|
|18|1204|334|93286512|93286512|67|

All 95 remaining systems fail exact graph completion: T=15 visits four partial masks, T=17 visits 26, T=18 visits 113, for 143 visited states summed over systems. In particular the final unresolved T=18 sweep has 71 metric-closure and all-allowed-edge survivors, deduplicated to 67 systems, all rejected.

For T=19,...,25 the global exact interval relaxation gives respectively 41,44,45,48,50,53,55, each below floor(31T/14)+1. The original reflected-composition sweep also independently found zero hard compositions in these seven cases (counts 4284,13608,38760,101850,248710,572264,1248072). The much smaller [marked-split global interval DP](../sims/global_circle_dp.py) proves these bounds without enumerating compositions; see [derivation](global-circle-relaxation-agent11.md).

At T=26=2n-2 the connected graph must be a tree: any cycle of length l>=3 extends to a spanning connected unicyclic subgraph; traverse its cycle once and every attached tree edge twice for a closed walk of length 2n-l<2n-2. On any unweighted tree with every vertex a target, **every** nearest-neighbor tie path is a depth-first traversal. Root the tree at the start; at each current vertex choose an unvisited child whenever one exists (distance one). When its subtree is complete, the nearest unvisited vertex is a child of the closest ancestor with an unfinished child subtree. Indeed under the depth-first invariant every previously entered subtree off the current ancestor chain is complete; the distance to an unvisited child of an ancestor strictly increases with its distance from the current vertex. Induction therefore gives the depth-first invariant and each edge traversed once away from and once toward the root after the final return. Thus W=T=26. This eliminates the last case analytically. As corroboration, enumeration of all 3159 unlabeled trees at n=14 with exact nearest-neighbor subset DP over every start visited 15,747,487 states and found W=26 in every class.

## Reproduction

From sims/:

    g++ -O3 -std=c++17 -DN=14 nn_cycle_constraints.cpp -o nn_cycle14
    ./nn_cycle14 14 18 31 14 1
    python nn_graph_complete.py 14 nn-survivors-14-*-1.txt
    python global_circle_dp.py 14

The C++ generator uses exact integer triangle closure and graph completion uses integer distances and exact masks. For the strict proof only the five T=14,...,18 files should be supplied to the completion script, or include the empty T=19,...,25 outputs. The tree proof is independent of enumeration. The Hamiltonian equality sweep previously found 14 necessary systems, 12 realized; a complete extremizer classification across all T is not claimed.
