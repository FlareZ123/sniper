# Fourteen vertices: exact Hamiltonian-subclass maximum 31/14

Agent 11, 2026-11-30. This is a partial extension of the 10--13-vertex graph-metric nearest-neighbor theorems, **not** a full n=14 result.

For a Hamiltonian graph on 14 vertices, T=14, and the only optimal-cycle composition is fourteen unit lengths. The interval relaxation from [exact-eleven-twelve-agent11.md](exact-eleven-twelve-agent11.md) gives maximum relaxed W=32. At threshold W>=32 the exact order recovery visits 739,200 orders (one leg-length assignment per order), all rejected by integer metric closure; thus W<=31. At threshold W>=31 the recovery visits 5,617,920 orders and 10,348,800 length assignments, leaving 14 distinct necessary graph-distance systems. Exact completion gives realizations of 12 systems.

Explicit sharp graph (unordered edges as ordered pairs):
```
(0,1),(0,4),(0,12),(1,2),(1,12),(2,3),(2,11),
(3,4),(3,5),(3,10),(5,6),(5,9),(5,11),(6,7),
(6,9),(6,10),(7,8),(7,13),(8,9),(8,13).
```
Hamilton cycle: 0,4,3,10,6,7,13,8,9,5,11,2,1,12,0.
The legal NN order 0,1,...,13,0 has lengths 1,1,1,1,2,1,1,1,1,2,3,3,7,6, sum 31. It is also legal under smallest-label tie-breaking. Exact BFS and Held-Karp verified W=31,T=14.

Replay: compile generic nn_cycle_constraints.cpp with -DN=14; run `./nn_cycle14 14 14 32 14 0` for the strict exclusion of W>=32 (zero systems), and `./nn_cycle14 14 14 31 14 0` for the equality witness systems; run nn_graph_complete.py on the latter. The original graph-metric extremum at n=14 can be at least 31/14, but T>14 requires further work.

The T=15 case also cannot exceed 31/14: threshold W>=34, seven reflected compositions, six hard, 1,478,400 order paths/length assignments, four unique constraint systems, all rejected by exact graph completion (four visited masks). Cases T>=16 remain to be settled. Replay with `./nn_cycle14 15 15 31 14 1`.

T=16 is also excluded: threshold W>=36, 56 reflected compositions, 41 hard, 12,038,400 order paths and 24,288,000 length assignments; zero metric-closure survivors. Replay `./nn_cycle14 16 16 31 14 1`. Remaining cases T>=17.

T=17 also excluded: W>=38, 280 reflected compositions, 109 hard, 20,322,720 paths/assignments, 24 systems; all rejected by exact completion (26 partial masks). Remaining T>=18.
