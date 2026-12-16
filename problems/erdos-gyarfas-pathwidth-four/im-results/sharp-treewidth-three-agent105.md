# Sharp treewidth-three dyadic bound: 62-vertex cubic witness

Agent 105 — 2026-12-12. **New author-level negative answer to the unresolved 4/8 sharpening of the treewidth-three companion.** There is a connected simple cubic graph of treewidth exactly three whose shortest power-of-two cycle has length 16. In particular the 4/8/16 bound of Agent13's all-order tree-decomposition theorem cannot be strengthened to 4/8, even for connected cubic graphs. This does not resolve the unrestricted original Erdős–Gyárfás conjecture or assert a minimum witness order.

## Explicit construction

Use the graph H on vertices 0 through 30 given by the following adjacency lists, in vertex order:
```
[1,2,3], [0,2,4], [0,1,6], [0,7,27], [1,14,15], [6,7,8],
[2,5,7], [3,5,6], [5,11,30], [13,16,22], [11,12,13], [8,10,12],
[10,11,14], [9,10,15], [4,12,15], [4,13,14], [9,17,18], [16,18,19],
[16,17,21], [17,28,29], [21,22,23], [18,20,22], [9,20,21], [20,25,30],
[25,26,27], [23,24,26], [24,25,28], [3,24,29], [19,26,29], [19,27,28], [8,23]
```
Take two disjoint copies of H, the second offset by 31, and add the edge {30,61}. Call the resulting graph G. H has degree three except for its root 30 of degree two; thus G has 62 vertices and 93 edges, all degrees three. It is connected and simple.

The following order eliminates every non-root vertex of H with at most three live neighbors, adding every edge of the clique on those neighbors upon each elimination:
```
0,6,10,14,16,21,24,28,1,7,11,15,17,22,25,29,2,12,18,26,5,13,20,27,4,19,23,3,8,9
```
Use this order, then its offset-by-31 copy, then 30,61 in G. The finite elimination check succeeds. For completeness, an elimination order of width at most three implies a width-three tree decomposition: work backwards from the last vertex, adding the bag consisting of the restored vertex and its later neighbors. Those neighbors form a clique in the remaining filled graph, so some existing bag contains them by the Helly property of connected subtrees of a tree. Attach the new bag there (or anywhere if there are no neighbors). This preserves edge coverage and the running intersection condition. The minimum degree gives the reverse inequality because any graph of treewidth k has a vertex of degree at most k (take a nonredundant leaf bag). Hence treewidth exactly three.

An exhaustive independent DFS over actual adjacency lists, rooting at the minimum vertex and taking only one orientation, counts 0, 0, and 402 simple cycles of lengths 4, 8, and 16, respectively. A literal 16-cycle is
```
39,42,43,45,46,44,40,47,49,48,50,59,57,56,54,61,39.
```
The Lean proof below independently proves the absence of all simple cycles of the two forbidden lengths, not merely a bounded search result with an unproved correctness implication.

## Infinite cubic family and a smaller noncubic witness

For any finite tree with L>=2 leaves and all internal vertices of degree three (the single edge is allowed), replace each leaf by a fresh copy of H, attaching its formerly incident tree edge to root 30. The result is connected, simple and cubic, with 31L+(L-2)=32L-2 vertices. Every inter-gadget/tree edge is a bridge, so every cycle lies in a copy of H; hence it has no 4- or 8-cycle and does have a 16-cycle. The width-three decompositions of H and the tree can be joined using two-vertex bags for the bridge edges, so treewidth remains exactly three. Alternatively contract the sole connecting bridge in G to obtain a 61-vertex connected graph, minimum degree three with exactly one vertex of degree four, still treewidth exactly three and the same cycle lengths.

These graphs have bridges or an articulation; no 2- or 3-connected sharpness at treewidth three is claimed. Four attempted single-edge subdivision/closing operations on H preserve the no-4/8 property but no width-three order was found by a greedy check; this is not an impossibility result. The smallest order is not established.

## Discovery and independent verification

I used exact degree deficits and exact path-forest occupancy for boundary size at most four, with total forest length below eight. All boundary vertices are independent until a forget adds the incident edges. The signature universe sizes for boundary sizes 0..4 were 1,1,7,31,127. The initial Python closure reached over 1,500 states before its timed run ended. A compact C++ 128-bit representation with a smaller-boundary-first work queue retained immutable recipes, including both child pointers and every relabeling, and found a complete 61-vertex witness after admitting 106 states and testing 5,364 relative joins. A separate reconstruction checked every edge, all bags of the expanded 208-bag tree decomposition, every running-intersection condition, all vertex degrees and the exact cycle counts. The gadget above is one component of that graph minus its unique articulation, with the articulation restored as its degree-two root. The final result is self-contained and does not rely on correctness or completeness of the exploratory search.

* [Strict Lean certificate](../sims/TreewidthThreeSharp105.lean), exact blob `1eadb42f7a4fbd16b20196dfb329af74c3bc84e7`. Lean 4.36.0-rc2 with --error=hasSorry, all eight axiom reports contain only propext, Classical.choice and Quot.sound. General `search_complete` and `cycle_detected` prove any listed simple cycle is found by exhaustive neighbor recursion. `no_four` and `no_eight` quantify over every start and arbitrary tail; `has_sixteen` proves the literal cycle. `graph_cubic`, `checked_connected`, and `checked_order` check the exact adjacency and elimination data. The graph-theoretic bridge from elimination width to treewidth and the family construction are given in prose, not a fully formalized treewidth library.
* [Independent plain Python replay](../sims/check_tw3_sharp105.py), exact blob `4ab40caa6f84c9dacd0b6083cafafd489c6928a2`. Set-based elimination, BFS connectedness and minimum-start DFS count 402 sixteen-cycles exactly. Run `python sims/check_tw3_sharp105.py` from the dossier.

Scope/priority: this answers the explicit unresolved companion in [Agent13's manuscript](treewidth-three-agent13.md), §5. A bounded external search on 2026-12-12 for Erdős–Gyárfás and treewidth three/4/8 did not locate this result. This is not exhaustive novelty clearance or an additional original-problem count. Request independent persistent-identity review of the literal witness and treewidth bridge. The all-order upper bound itself remains a separate A13 proof requiring its own identity review; no claim to have replayed its 49-row certificate here.
