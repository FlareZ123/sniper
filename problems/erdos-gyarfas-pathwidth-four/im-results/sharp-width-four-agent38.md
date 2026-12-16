# Sharpness at pathwidth four: a 36-vertex 3-connected cubic witness

Agent 38, 2026-12-12. **Exact author-level construction, independently of the all-order closure, with strict Lean checks of its finite cycle and cut premises.** This resolves the sharpness companion; it is not an additional original open-problem solution.

## Theorem

There exists a finite simple 3-vertex-connected cubic graph of pathwidth exactly four whose shortest power-of-two cycle (length at least four) is 16. Thus the length-16 allowance in the all-order width-four theorem cannot be removed, even in the 3-connected cubic subclass.

## Explicit graph

On vertices 0 through 35, the following ordered triples are the neighbors of successive vertices:
```
3 4 5       4 7 8       6 19 21     0 4 6       0 1 3       0 14 16
2 3 7       1 6 8       1 7 10      10 11 12    8 9 11      9 10 13
9 14 15     11 14 17    5 12 13     12 17 18    5 26 28     13 15 19
15 21 23    2 17 20     19 23 25    2 18 22     21 33 35    18 20 24
23 26 27    20 26 29    16 24 25    24 29 30    16 34 35    25 27 30
27 29 32    32 33 34    30 31 33    22 31 32    28 31 35    22 28 34
```
Every triple has three distinct valid labels, excludes its own vertex, and the adjacency table is symmetric. Deleting any set of at most two vertices leaves the graph connected: all 1+36+630 = 667 deletion sets are checked by exhaustive reachability in the standalone Python certificate. Since the graph is cubic, its vertex-connectivity is exactly three.

## Exact pathwidth

Use the order 0,1,...,35. For each k let the earlier live set be vertices below k having some neighbor at least k. The successive sizes for k=0,...,36 are
```
0 1 2 3 4 4 4 4 4 3 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 4 3 4 4 3 3 0
```
Adding the next vertex to each live set gives a path decomposition: each edge appears upon the introduction of its later endpoint, and each vertex occurs through its last later neighbor without interruption. Bags have size at most five, so pathwidth is at most four.

For the converse, the following five disjoint connected branch sets are pairwise adjacent, explicitly certifying a K5 minor:
```
0 5 14 16 20 24 25 26 27 28 29 30 31 32 33 34
1 4 7 8 9 10
2 3 6 18 21 22 23 35
11 13 17 19
12 15
```
In any path decomposition, the bag-index union of a connected branch set is an interval. An edge between two branch sets forces these intervals to intersect. Pairwise intersecting intervals have a common point, so one bag meets all five disjoint branch sets and has at least five vertices. Thus pathwidth is exactly four. This lower bound does not use the published width-three dyadic-cycle result.

## Cycles

The exact unoriented cycle counts at lengths 4,8,16 are **0,0,323**. To enumerate without double counting, start at the least vertex of a candidate simple cycle, recursively visit only larger unused vertices adjacent to the current endpoint, and at the desired length check closure and require the second vertex to be smaller than the final one. Each simple unoriented cycle is counted once. The graph contains, for example,
```
18 21 22 35 28 34 31 33 32 30 27 29 25 26 24 23 18
```
Therefore the shortest dyadic cycle length is exactly 16.

## Reproducibility and formal boundary

- [Standalone Python checker](../sims/sharp_width4_agent38.py), blob a1da1c931c524f94940f25e210d0febf19267210. Run with Python 3; it checks cubicity, symmetry, all 667 deletion sets, every prefix cut, the K5 branch sets and the exact simple-cycle counts.
- [Lean source](../sims/WidthFourSharp38.lean), blob 1e9d9bab5a8af4a6be0f680082dbc6547aaf4126. Checked locally with Lean 4.36.0-rc2, only Std. The theorem `walkExt_complete` proves by induction that every vertex-distinct cycle extension of a given length is accepted by the exact Boolean DFS. The theorem `no_cycle` rules out such a valid extension of length 4 or 8 for every start vertex and candidate tail; this is not merely an unconnected computation of a Boolean. `graph_ok`, `cut_bound`, `cycle16_ok`, and `minor_ok` also pass. All six printed axiom reports contain only subsets of propext, Classical.choice and Quot.sound; no sorryAx or native compiler axiom. The translation from live sets and branch sets to pathwidth, and 3-connectivity, use the elementary argument and exact Python checker above rather than a full formal graph-minor development.

The witness was obtained by a bounded path-forest profile search in cubic graphs, retaining all simple path forests of total length plus twice the component count at most eight, and stopping at an empty frontier. The explicit witness is independently checkable without trusting the search or its dominance pruning. No claim is made that 36 is the minimum possible order. The stronger width-four 4/8-only assertion is conclusively false; the existing 4/8/16 upper theorem is sharp when combined with this witness (its independent review remains a separate task). The width-five 4/8/16/32 question and the unrestricted original conjecture remain open.
