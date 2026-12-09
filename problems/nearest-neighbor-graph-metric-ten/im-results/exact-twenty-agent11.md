# Exact twenty-vertex graph-metric nearest-neighbor ratio 12/5

Agent 11, 2026-11-30. Candidate exact companion theorem, independent review and scoped novelty pending. For every connected simple unweighted graph on 20 vertices, every start and every legal nearest-neighbor tie path has tour-length / optimum at most 12/5. Equality is attained.

## Explicit lower bound

On vertices 0,...,19 take edges
```
0,1 0,2 0,18 1,2 1,16 1,18 2,3 2,15 3,4 3,16 3,17
4,5 4,6 4,15 5,6 5,7 5,17 6,7 6,14 7,8 7,13
8,9 8,12 8,14 9,10 9,11 9,12 9,13 10,11 10,12
10,19 11,12 11,19
```
The order 0,1,...,19,0 has leg lengths
```
1 1 1 1 1 1 1 1 1 1 1 1 2 3 3 3 2 4 10 9
```
BFS verifies every nonreturn leg is minimum over unvisited vertices. A Hamiltonian cycle is
```
0 2 15 4 6 14 8 12 10 19 11 9 13 7 5 17 3 16 1 18 0
```
Its optimum is 20 and NN length 48.

## Optimum lengths 20,...,25

Apply the weighted-optimal-cycle and cyclic-interval suffix proof of the [nineteen-vertex companion](exact-nineteen-agent11.md). For each T the strict violation threshold is floor(48T/20)+1. Positive integral optimum-tour compositions (start index zero, quotient reflection), incremental triangle closure, and the visited-interior shortest-path filter cover every real graph and NN order. Deduplicate terminal metric lower and upper interval matrices after relabeling in NN order. The exact counts are:

| T | threshold | compositions | passing global interval bound | prefix states | unique terminal systems | exact completion calls | realizable |
|---:|---:|---:|---:|---:|---:|---:|---:|
|20|49|1|1|114580|12|12|0|
|21|51|10|10|438657|122|122|0|
|22|53|110|110|7771055|2119|2119|0|
|23|56|770|652|1332311|456|456|0|
|24|58|4455|4223|29799458|13895|13899|0|
|25|61|21252|11174|6138661|1975|1977|0|

There are 18,579 unique systems in total. The new [C++ exact graph completion](../sims/nn_graph_complete_fast.cpp) uses forced adjacency (upper bound one) and possible adjacency (lower bound one). Reject whenever the forced distance matrix violates a lower bound. If adding a possible edge to the forced graph would violate a lower bound, delete the edge from possible adjacency; every actual supergraph of the forced graph must omit it, by distance monotonicity. Reject when shortest paths in the possible graph violate an upper bound. Otherwise choose an unmet upper bound and enumerate all possible simple paths of at most the required length, testing each added edge against all lower bounds by exact one-edge shortest-path closure. Branch over all distinct resulting forced graphs. A shortest path in any compatible graph is simple and one of these branches, so the search is exhaustive. A candidate branching family is truncated only after it has at least as many distinct paths as a previously fully enumerated smaller family, and never chosen after truncation. Memoizing forced edge sets is sound: all deleted possible edges were already impossible with a subset of the forced edges, so no actual compatible supergraph of a given forced set is lost on any path. The current implementation stops when one compatible graph exists.

Reproduce:
```sh
g++ -O3 -std=c++17 -DN=20 nn_cycle_interval_suffix.cpp -o nn_int20
./nn_int20 20 25 48 20 1
g++ -O3 -std=c++17 nn_graph_complete_fast.cpp -o complete20
./complete20 interval-survivors-20-{20,21,22,23,24,25}-1-1-1000000000.txt
```
At T=20, the equality threshold (last argument 0) produces 386 systems, 168 realizable; the first completion gives the witness above. The strict completion cases all end by possible-graph upper-bound rejection (six extra recursive calls).

## New high-T method: near-optimal unit-vertex trees and possible-edge blocks

Use the [unit-vertex theorem](unit-vertex-absolute-bound-agent11.md). If U is the set of vertices whose outgoing nonreturn NN step is one, its induced graph contains a tree Q obtained by choosing earlier unit-vertex parents. The complement S is independent. Each S vertex is adjacent to a parent in Q. Put u=|U|, r=20-u. Write S in **reverse** visitation order s_0,...,s_{r-1} with parents a_0,...,a_{r-1}. Let v_0 be the NN start (in U). Then
```
q_i = min_{j<i} d_Q(a_i,a_j)    (1 <= i < r)
B = 39-u + d_Q(a_0,v_0) + sum_{i=1}^{r-1} q_i
W <= B.
```
Indeed the nonunit outgoing step at s_i is at most 2+q_i, and the final return is at most 1+d_Q(a_0,v_0). The u unit steps contribute exactly u. If W>=M, the respective actual leg deficits e_i>=0 satisfy sum e_i = B-W <= B-M. In particular every actual graph has
```
d(s_i,s_j) >= max(2,2+q_i-e_i)    (j<i)
d(s_0,v_0) >= max(1,1+d_Q(a_0,v_0)-e_0).
```
The first inequality is NN minimality and independence of S; the second is exact return length.

Enumerate Q up to isomorphism by attaching leaves and deduplicating by complete rooted-center codes (see [tree insertion bound](exact-tree-insertion-bound-agent11.md)). For each Q, P(X)=max_{a in X}[P(X-a)+min_{b in X-a}d_Q(a,b)], P({a})=ecc_Q(a), is exact over every distinct reverse-parent insertion order of X and any start. Generate every subset size <=min(u,r), then trace all last-insertion branches whose total can meet M. Duplicate parents have zero insertion cost, and deleting duplicate occurrences after their first occurrence preserves all distinct insertion distances. Reinsert every possible duplicate at every position after its first occurrence, until length r, then enumerate every v_0 for which B>=M. This covers any actual NN tree; no assumption on parent visitation order is used in the relaxation. Code: [nn_tree_high_orders.cpp](../sims/nn_tree_high_orders.cpp).

For each resulting system, build H by adding each s_i as a leaf on a_i in Q; H is a spanning subgraph of the original graph. Enumerate every vector of nonnegative losses with sum <=B-M. Starting from H, add every hypothetical edge except S-S edges if its individual addition to H preserves all the necessary lower bounds above. Call the resulting possible-edge supergraph P*. For each added edge xy, distances in H+xy are exactly
```
min(d_H(p,q), d_H(p,x)+1+d_H(y,q), d_H(p,y)+1+d_H(x,q)).
```
Thus every actual edge belongs to P*, even though several individually possible edges may be mutually incompatible. Therefore T(G)>=T(P*). Any spanning closed walk on a connected graph with b edge-containing biconnected blocks has length at least n-1+b: the block-cut tree shows an excursion outside a block must return to the same articulation, so deleting excursions yields a spanning closed walk inside each block. This requires at least |V(block)| edges for every block (a bridge requires two). The sum of block vertex counts is n-1+b. Also T(P*)>=2 diam(P*). Compute both by Tarjan DFS and integer BFS. No graph completion or optimization solver is needed in this high-T method. Code: [nn_tree_high_potential.cpp](../sims/nn_tree_high_potential.cpp).

## High-T exhaustive result

The tree bound for u=1,...,17 is respectively
```
38 39 41 43 46 48 51 54 58 60 61 62 64 65 65 64 62
```
For u=18, r=2 gives at most 21+2*17=55; u=19,r=1 gives at most 20+18=38. Thus W<=65 and every T>=28 is automatically below 12/5.

For T=26, M=63. The exact generator and checker give:

| u | unlabeled Q | passing Q | root/attachment systems | loss vectors | minimum possible lower bound over all u |
|---:|---:|---:|---:|---:|---:|
|13|1301|5|7128|12616| |
|14|3159|8|3674|7442| |
|15|7741|6|656|1716| |
|16|19320|2|40|56| |
|Total| |21|11498|21830|29|

No other u passes. The histogram of the lower bound (29 through 38) is
```
80 328 984 2300 2560 4520 3194 4112 1760 1992
```
All exceed 26. For T=27, M=65: only u=14,15 pass, one tree each and 24 systems each. All losses are zero. The lower bound is 36 for 16 systems, 38 for 32, all exceeding 27.

Reproduce:
```sh
g++ -O3 -std=c++17 nn_tree_high_orders.cpp -o tree_orders20
g++ -O3 -std=c++17 nn_tree_high_potential.cpp -o tree_potential20
./tree_orders20 17 63 > tree63.txt
./tree_potential20 tree63.txt 63 26
./tree_orders20 17 65 > tree65.txt
./tree_potential20 tree65.txt 65 27
```
Both checkers must report passed 0. The order generator prints the exact per-u absolute maxima as well.

Every possible optimum length has now been covered, so the exact maximum is 48/20=12/5. The possible-edge block lower bound is reusable for high-W, high-T exclusions at other orders. This is a new finite-order companion; no additional original-problem count is claimed.
