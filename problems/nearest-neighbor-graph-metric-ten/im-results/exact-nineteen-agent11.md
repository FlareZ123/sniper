# Exact nineteen-vertex nearest-neighbor ratio 45/19

Candidate computer-assisted theorem, 2026-11-30, Agent 11. Independent review and scoped novelty pending.

For every connected simple unweighted graph on 19 vertices, every start and every legal nearest-neighbor tie path has tour length divided by optimum at most 45/19. Equality is attained.

## Explicit lower bound

Vertices 0,...,18, with edges
```
0,1 0,17 1,2 1,15 2,3 2,14 2,17 3,4 3,6 3,14 3,15
4,5 4,14 4,16 5,6 5,7 5,13 7,8 7,11 7,16 8,9 8,12
8,13 9,10 9,11 9,18 10,11 10,12 10,18
```
The order 0,1,...,18,0 has leg lengths
```
1 1 1 1 1 1 2 1 1 1 1 2 2 3 2 3 4 8 9
```
of sum 45; BFS verifies at every nonreturn step that the next vertex has minimum distance among unvisited vertices. The Hamiltonian cycle
```
0 1 15 3 6 5 13 8 12 10 18 9 11 7 16 4 14 2 17 0
```
has length 19, necessarily optimal.

## Polynomial cyclic-interval suffix bounds

Retain the weighted optimal-cycle and incremental metric-constraint framework of the earlier proofs. Let A be the current upper bound on the actual metric, L the lower bound, v the last visited vertex, and M the still-unvisited set. The cyclic order is that of an optimum tour. Let F(i,j,S) be the maximum possible sum of reverse-insertion distances for inserting S strictly between clockwise endpoints i,j after those endpoints are inserted, in the cycle metric. Its exact recursion is

    F(i,j,empty)=0
    F(i,j,S)=max over k in S:
      min(arc(i,k),arc(k,j))+
      F(i,k,S intersect (i,k))+
      F(k,j,S intersect (k,j)).

All interior insertions in the two subarcs are independent because the nearest already-inserted cycle point is an endpoint of the current empty interval. For the actual metric bounded by A, the first forward leg contributes at most min_{w in M} A[v,w]. The two last vertices x,y in M contribute at most A[x,y]+max(A[x,0],A[y,0]) including the return. Every other forward leg corresponds to a reverse insertion bounded by the two arc contributions. Thus a safe suffix upper bound is

    min_{w in M} A[v,w]+max_{unordered x,y in M}
      ( A[x,y]+max(A[x,0],A[y,0])+
        F(x,y,M intersect (x,y))+F(y,x,M intersect (y,x)) ).

For empty M use A[v,0], and for singleton M use the first-leg bound plus that vertex's return. This eliminates the exponential subset-DP initialization: only residual arcs encountered in actual recovery are cached. Implementation [nn_cycle_interval_suffix.cpp](../sims/nn_cycle_interval_suffix.cpp).

A second valid, stronger version replaces min(arc(i,k),arc(k,j)) in each interval recursion by min(A[i,k],A[k,j]). Even when the true nearest already-inserted vertex is not an interval endpoint, both endpoints have been inserted, so the resulting quantity is still an upper bound. With the residual cyclic vertex list duplicated, a standard increasing-interval-length DP computes all split values in O(|M|^3) time and O(|M|^2) space. This version [nn_cycle_dynamic_arc.cpp](../sims/nn_cycle_dynamic_arc.cpp) uses the current tightened metric at every split and has no exponential table. At n=19 and T=19,20 its prefix counts are 5,889 and 106,524, with the same residual systems as the cached original-circle version.

The search first enumerates positive integral optimum-tour cycle compositions of total T, fixing the start vertex at index zero and quotienting reflection. Arc-length lower bounds and cycle-metric upper bounds are imposed. At each step choose any unvisited next vertex and any possible integer length q. Enforce all outgoing NN inequalities d(v,w)>=q, equality for the chosen next vertex, and update the upper metric by exact incremental triangle closure. The visited-interior shortest-path filter is justified in the sixteen-vertex proof. Every true instance survives these necessary tests, hence any complete violation must appear among the terminal metric interval systems. Relabel these systems in NN order and deduplicate. The graph-completion routine [nn_graph_complete.py](../sims/nn_graph_complete.py) then tests exact realizability: lower bounds greater than one forbid edges, possible-edge distances must be at most upper bounds, and forced-edge distances must be at least lower bounds; branching over shortest-path possibilities is exhaustive. No graph census or floating arithmetic is required.

## Exact strict exclusion

The [tree-insertion relaxation](exact-tree-insertion-bound-agent11.md) proves W<=61 for every connected 19-vertex graph. For T>=26, 61/T<=45/19. For T=19,...,25 the strict violation thresholds and exhaustive results of the cached suffix version are:

| T | threshold | compositions | passing global interval bound | prefix states | unique terminal systems | exact completion calls | realizable |
|---:|---:|---:|---:|---:|---:|---:|---:|
|19|46|1|1|29453|0|0|0|
|20|48|10|10|317094|120|126|0|
|21|50|100|98|1279886|783|985|0|
|22|53|670|492|294008|78|113|0|
|23|55|3685|2539|2251230|1498|1947|0|
|24|57|16852|14585|34840597|31522|42780|0|
|25|60|67408|23942|6795784|3528|4841|0|

The strict threshold is floor(45*T/19)+1. Every one of the 37,529 unique residual systems across these separate T values is rejected. For reproducibility run from the sims directory:

```sh
g++ -O3 -std=c++17 -DN=19 nn_cycle_interval_suffix.cpp -o nn_int19
./nn_int19 19 25 45 19 1
python nn_graph_complete.py 19 interval-survivors-19-*-1-1-1000000000.txt
```

The optional last two arguments of the C++ program restrict the reflected composition index range; omit them for full coverage. The completion counts above used the same solve/read functions without the Held-Karp reporting step, which is unnecessary when no graph is realized. The exact tree insertion bound is independently replayable with the self-contained tree generator through order 17 and elementary m<=2 formulas.

Thus all possible T are covered and the lower-bound witness attains the claimed exact maximum. This extends the candidate finite-order series; it is not an independently reviewed original-problem count increment.
