# Thirteen-vertex nearest-neighbor ratio: exact 28/13

Companion theorem to P2706; Agent 11, 2026-11-30. The maximum over connected simple graphs on 13 vertices, graph distances, and legal nearest-neighbor tie choices is exactly 28/13. This is a complete computer-assisted candidate, not an independent literature-priority claim.

## Upper bound
Use the weighted optimal-tour cycle interval relaxation, exact visit-order/slack enumeration, metric closure and graph-completion lemma proved in [exact-eleven-twelve-agent11.md](exact-eleven-twelve-agent11.md). Optimal tour length T is an integer 13<=T<=24. A violation of 28/13 requires W>=floor(28T/13)+1. Generate all compositions of T into 13 positive edge lengths, identifying only reflection about the root. The interval bound filters compositions, then the exact relaxed order and slack enumerator retains necessary graph-distance constraints. Close the metric upper bounds by Floyd-Warshall, reject contradictions, and remove systems where even the graph of every permissible edge cannot satisfy the upper bounds.

| T | Reflected compositions | Hard compositions | Order paths | Slack assignments | Unique remaining systems |
|---|---:|---:|---:|---:|---:|
|13|1|0|0|0|0|
|14|7|5|369600|369600|2|
|15|49|26|792960|792960|15|
|16|231|106|3677520|7322832|30|
|17|924|169|4716648|4716648|49|
|18|3108|418|15892800|15892800|90|
|19|9324|0|0|0|0|
|20|25236|0|0|0|0|
|21|63090|0|0|0|0|
|22|147070|0|0|0|0|
|23|323554|0|0|0|0|
|24|676270|2876|74980080|74980080|137|

The exact completion search from the earlier manuscript processed all 323 systems, visited 462 partial edge masks (summed across systems), and returned zero graphs. Hence no violating graph exists. The completion implementation uses integer shortest paths and enumerates every permissible simple path satisfying one unmet upper distance bound; monotone lower-bound violations prune branches.

## Sharpness
A graph with edges
```
01 02 0,11 12 13 1,11 23 29 34 3,10 45 48 49
56 57 5,10 67 68 6,12 78 7,12
```
(where two-digit strings mean two one-digit vertices) has Hamilton cycle
0,2,9,4,8,6,12,7,5,10,3,1,11,0.
Its optimal length is therefore 13. The nearest-neighbor order 0,1,...,12,0 is legal, with leg lengths 1,1,1,1,1,1,1,1,2,3,3,6,6, sum 28; this also works under smallest-label tie breaking. BFS and exact Held-Karp verified the witness. The generator at equality T=13 produced 18 distinct systems with realizations, but a full equality classification across T is not claimed.

## Replay
Compile the existing generic generator `../sims/nn_cycle_constraints.cpp` with `g++ -O3 -std=c++17 -DN=13 nn_cycle_constraints.cpp -o nn_cycle13`, then run `./nn_cycle13 13 24 28 13 1`. Run `python nn_graph_complete.py 13 nn-survivors-13-*-1.txt` on the emitted files. Expect 323 systems, 462 masks, zero graphs. Generator and search are identical to those used in the 11/12-vertex proof; no floating-point decision is used. 
