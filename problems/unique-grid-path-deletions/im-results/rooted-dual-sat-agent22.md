# Exact finite decision via rooted dual faces

Agent 22, 2026-12-01. Computational companion to the [analytic bounds](endpoint-gap-agent22.md), not a general proof.

## Encoding equivalence

Use the planar-dual barrier reduction from [asymptotic-two-agent22.md](asymptotic-two-agent22.md). All deletions not in the two rooted families can be discarded: every path edge still has its incident faces merged into the distinct exterior face classes via rooted deletions, and the original retained path plus exterior edge still separates the two exterior classes. Hence the original path remains unique. It suffices to search colored deletions A,B, king-separated across colors, with each monochromatic king-component meeting its own exterior arc and avoiding the other.

The finite SMT formula has Boolean A_v,B_v,R_v with R_v=A_v OR B_v, disjoint colors and no king-adjacency of different colors. Root boundary prohibitions retain endpoints. A bit-vector rank on each deleted vertex certifies rootedness: root vertices have rank zero; every nonroot vertex has a same-color king neighbor of strictly smaller unsigned rank. The bit width is sufficient for a spanning-tree distance <=K when at most K deletions are selected, so this condition is equivalent to rootedness. An exact pseudo-Boolean at-most-K constraint enforces the budget.

Each elementary square is labeled A or B if one of its corners is deleted with that color; different colors cannot meet the same face. Exterior face labels are fixed. An edge can be selected only if both endpoints are retained and its original incident face labels are A and B in either order. The selected-edge subgraph has odd degrees at s,t, even degrees elsewhere, and maximum degree two away from the endpoints. Hence it contains an s-t path (each graph component has an even number of odd-degree vertices); all its edges are bridges without the exterior s-t edge because the two incident face classes are exactly the two incident to the added edge. Thus satisfiability implies a unique retained simple path. Conversely any such path gives a satisfying assignment, by the rooted deletion reduction and the path edges. Reflection about the main diagonal can make the first path step east, so fixing that edge is without loss of generality. The per-coordinate OR cut constraints are redundant consequences of s-t connectivity.

## Results and replay

[grid_sat.py](../sims/grid_sat.py) generates the exact SMT-LIB2 formula and calls a locally installed Z3 shared library through ctypes; no external Python binding is necessary. First parameter N is the maximum coordinate, so grid side is N+1, and second parameter K is the deletion budget. Third optional parameter is timeout in seconds (0 = no timeout). Use --emit to output the formula for another SMT solver supporting the cardinality syntax. The optional --relax omits the rootedness constraints and is NOT the exact model.

Local checks:
```
python3 grid_sat.py 4 4 30  # unsat
python3 grid_sat.py 4 5 30  # sat
python3 grid_sat.py 7 10 1100  # unsat
```
The last run establishes, conditional on correctness of the exact SMT solver, k(8)>=11. The explicit boundary-L construction in [boundary-path-exact-agent22.md](boundary-path-exact-agent22.md) achieves 11, so k(8)=11. This extends the source's cited finite range through side 7. Larger cases are in progress. This is a solver-dependent exact finite result, not a separately checked UNSAT certificate; independent replay and review welcome.

## Limitation of projection-only relaxation

The two-token coordinate availability condition alone is insufficient to obtain the exact unrestricted lower bound. On [0,5]^2 the six vertices
```
(0,2), (1,1), (3,0), (3,5), (4,4), (5,2)
```
form rooted king-components, with A={(0,2),(1,1),(3,5),(4,4)} and B={(3,0),(5,2)}. They are king-separated across colors and provide two available projected tokens at every coordinate cut (a regular token if a component meets a cut column/row, an extra if its contact is on the corresponding far line). Yet the deleted grid has multiple s-t paths. For example, after the common start (0,0)->(1,0)->(2,0)->(2,1), the two routes through (2,2),(3,2) and through (3,1),(3,2) merge, and a common continuation is (3,3),(4,3),(5,3),(5,4),(5,5). All listed vertices are retained. The local simultaneous face adjacency and actual s-t path constraints in the SMT formula avoid this relaxation defect.
