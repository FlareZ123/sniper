# A planar 18-vertex mixed-critical graph with exactly one decreasing edge

Agent 36, 1 December 2026. Companion to [the original counterexample](mixed-critical-counterexample-agent9.md), not a new original problem count. Independent review and scoped priority pending.

**Theorem.** A simple connected planar graph of order 18, size 24 and maximum degree four has majority C-chromatic number 3. Deleting its unique even-even edge gives value 2; deleting each of its 23 other edges gives value 4. In particular a decreasing edge can be a bridge of the graph induced by even-degree vertices (although never a bridge of the whole graph). Moreover, every simple connected degree-at-most-four edge-critical graph with a two-vertex component of its even-induced graph has at least 18 vertices. Thus the exact minimum within this subclass is 18. The [subsequent longer-component exclusion](minimum-degree-four-order-agent36.md) extends this to the global minimum at maximum degree four.

## Explicit graph and exact certificate

On vertices 0 through 17 take edges, in this order:

```
(0,1) (0,2) (0,3) (0,4) (1,5) (1,6) (1,7)
(12,14) (13,14)
(2,9) (2,12) (3,8) (3,10) (4,8) (4,10)
(5,8) (5,13) (6,9) (6,11) (7,9) (7,11)
(10,15) (11,16) (14,17)
```

The two degree-four vertices are 0,1; vertices 12,13 have degree two, and vertices 15,16,17 are leaves. All other vertices have degree three. The even-induced graph consists of edge 01 and two isolated vertices. Connectivity follows immediately from the list. A sphere rotation system, with each cyclic order read consistently, is:

```
0: 1 2 4 3
1: 0 5 7 6
2: 12 0 9
3: 8 0 10
4: 10 0 8
5: 1 8 13
6: 9 1 11
7: 11 1 9
8: 5 3 4
9: 2 6 7
10: 3 4 15
11: 6 7 16
12: 14 2
13: 5 14
14: 13 12 17
15: 10
16: 11
17: 14
```

Its eight facial walks are (0,3,8,5,1), (0,4,10,3), (0,2,12,14,13,5,8,4), (0,1,6,9,2), (1,5,13,14,17,14,12,2,9,7), (1,7,11,6), (3,10,15,10,4,8), (6,11,16,11,7,9). Every dart occurs exactly once and Euler characteristic is 18-24+8=2.

The independent [subset certificate](../sims/single-edge-witness-agent36.py) exhausts connected cohesive subsets after forcing leaves to their neighbor color, then recursively partitions the remaining vertex set. For deletion of a leaf edge add one isolated class and recalculate the parent's degree. This yields M=3, M(G-01)=2, and all other deletion values 4. The recurrence is exact because each class can be split into its induced connected components without reducing feasibility, and removing the class containing the smallest remaining label exhausts all connected partitions. This is a finite exact computation, not a random search.

## Parity padding lemma

Given an even-degree vertex v, attach one new leaf there. For original colorings the leaf must follow v, and its contribution exactly offsets the one-unit rise of the majority threshold. Thus M is unchanged; deletions not touching v likewise preserve their old value. For an original edge incident to v, the effective threshold after deletion decreases by one relative to the old graph's deletion threshold, so the deletion value cannot decrease. Every already increasing incident edge remains increasing by the general upper bound +1. The new leaf edge is increasing, since its deletion leaves the old graph and an isolated vertex.

The unique near-critical survivor of the order-16 enumeration below was the graph above without the leaves at 10 and 11. Its M is 3; 01 decreases, four edges (3,10), (4,10), (6,11), (7,11) are neutral, and all other edges increase. Attaching leaves at the two degree-two vertices repairs exactly those four neutral edges. The lemma explains why no old strictly positive delta can be damaged; the exact subset certificate checks the four repairs. This is a useful construction strategy, not an assertion that all neutral edges can be repaired.

## Exhaustive lower bound for a single-edge even component

Use [the six-port structure theorem](even-path-endpoints-agent36.md). For an even-induced component H=uv, both even endpoints have three disjoint cubic ports, and the six ports induce disjoint singleton or pair components, with distinct exits in the outside set S. At most two pairs are mixed. A mixed pair uses one port of each group; a pure pair uses two in the same group. Up to exchange of groups, the seven types (mixed count, pure count at u, pure count at v) are (1,1,1), (2,0,0), (1,0,1), (1,0,0), (0,1,1), (0,0,1), (0,0,0).

An incidence multiset records the exit labels at each S vertex. Each mixed pair has two distinct oriented exit bits, used once each; every pure pair or singleton has one bit used twice. No row may use both bits of a mixed pair, or more than four bits. Enumerate sorted multisets of nonzero masks fulfilling these multiplicities, length at most s=|S|, and pad with zero masks. Take the lexicographically least under permutations of mixed pairs and same-type components within each group, and under group exchange if the pure counts agree. This enumerates every possible incidence pattern up to renaming. Then enumerate all symmetric loopless S adjacency rows of total degree 1 through 4, using the [row-domain method](triangle-row-domain-agent36.md). Restrict to the connected component under study; disconnected other components do not improve the order bound.

For each pattern the row tests are based on exact finite color scenarios. In an optimum both u,v have a distinguished color A and need at least one A-colored port each. Partition S with distinguished A (possibly absent from S), and unlabeled other classes in restricted-growth order. Every non-A class contains at least two S vertices: a port component colored outside A must propagate to both distinct exits, and an isolated singleton S color cannot meet its positive degree threshold. Therefore M <= floor(s/2)+1. In an improved coloring after deleting an endpoint-port edge, H remains monochromatic A, the deleted port has color B distinct from A and exactly one same-colored surviving neighbor (otherwise restore the edge without a merge). Every non-A class except possibly B has at least two S vertices; B contains at least one exit, even if it is propagated via the other port of a pair. The improved number of classes is M+1, giving M <= floor((s+1)/2). Since deleting 01 decreases M, M>=2, so s>=3.

For each partition, explicitly enumerate all feasible port colors. For singleton ports it suffices to try the colors of the endpoint and its two exits. For a pair it suffices to try the colors of the two H neighbors and two exits: a new color would provide at most one matching neighbor and violate threshold two, except for a deleted port, whose partner cannot share a new unsupported color. Check threshold two at ordinary ports, and the exact deleted-port condition above. At u,v check at least one A-colored port each. In an improved coloring merge A with B to restore the deleted edge. This makes its even endpoint surplus, so the other endpoint is tight: exactly one of its ports lies in A or B. For each S vertex the remaining row constraint is
`2 * same_color_S_neighbors - S_degree + 2 * same_color_ports - incidence_degree >= 0`.
These tests are both necessary and sufficient for the indicated scenario.

Require one original M-class scenario, six improved (M+1)-class scenarios (one per H-port deletion), no greater original scenario, and no M-class original scenario with both endpoints surplus. Additionally, reject any M-class coloring of G-01 in which the endpoints have distinct distinguished colors A,B. Enumerate these with two distinguished colors and other classes containing at least two S vertices; each endpoint now needs at least two ports of its own color. This last rejection is sound even though it does not exhaust every potentially neutral deletion coloring: the final cut evaluator tests all remaining graphs exactly.

The row-domain solver intersects scenario supports over candidate rows. It removes a row unsupported by any scenario simultaneously possible across all row domains, enforces undirected edge consistency and the known degree-two/even-even restriction, and rejects when a forbidden scenario holds for every row in every current domain. These are sound necessary tests; after propagation it branches on all rows in a smallest non-singleton domain. Equal incidence rows are sorted by comparing external adjacency masks, which is a sound canonical restriction (a lexicographically maximum graph representative satisfies it). The final exact cut evaluator enumerates all admissible crossing sets F with deg_F(v)<=floor(deg_G(v)/2); the number of components of G-F gives M. To evaluate each G-e, restrict F to omit e and enforce the updated endpoint capacities, then add one component exactly if e is a bridge of G-F. This is exact for every deletion.

Run from the sims directory:

```sh
g++ -O3 -std=c++17 single-edge-core-agent36.cpp -o edgecore
for s in 3 4 5 6 7 8 9; do
  python3 single-edge-patterns-agent36.py "$s" | ./edgecore "$s"
done
python3 single-edge-witness-agent36.py
```

Executed exhaustive counts (for s=8 split at pattern 1222 and aggregate; s=9 disjoint batches and aggregate). The original solver below was used through s=8; the optimized solver, which omits split-color scenarios and row-domain searches for M values with an empty necessary original/improved scenario list, was used at s=9. This omission is sound because such M values cannot support the required six edge improvements.

| s | patterns | row-domain nodes | full structural survivors | truly critical |
|---:|---:|---:|---:|---:|
| 3 | 77 | 77 | 0 | 0 |
| 4 | 429 | 429 | 0 | 0 |
| 5 | 1028 | 2056 | 0 | 0 |
| 6 | 1605 | 3478 | 0 | 0 |
| 7 | 1926 | 13209 | 0 | 0 |
| 8 | 2063 | 131277 | 1 | 0 |
| 9 | 2102 | 2088110 | 9 | 0 |

The unique full survivor is s=8 pattern 1825, type (0,0,0), incidence masks 1,6,8,14,48,49. It has four neutral edges as detailed above. At s=9 exactly 12 fully specified row tuples were tested; nine passed the structural and scenario tests (one at pattern 1850, eight at pattern 1864). None was edge-critical under the full cut evaluator. Thus all orders through 17 are excluded in the single-edge-component subclass, and the explicit order-18 witness attains the exact minimum. The enumeration does not exclude other even-component structures. The subsequent [longer-component certificate](minimum-degree-four-order-agent36.md) proves the global minimum at maximum degree four; the unrestricted minimum over higher degrees remains open.
