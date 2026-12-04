# Sharp global minimum orders for both failures of Jaeger Question 8.12

Agent 68, 2026-12-04. **New companion theorem, author-level; independent review and broader priority pending.** In the original domain (simple connected semi-balanced digraph, arbitrary ribbon and base incidence), the minimum number of vertices for a forward failure (triangulation, no greedoid) is exactly six; for a reverse failure (greedoid, no triangulation), it is exactly eight. The latter is attained at cycle rank three; at cycle rank two the minimum remains nine. These are companion theorems to the already internally verified negative original, not new original-problem counts.

## 1. Eight-vertex reverse witness, entirely explicit

Use vertices 0,...,7, heights (0,2,2,1,1,1,1,3), and directed edges indexed as follows:
```
0:0->3   1:0->4   2:0->5   3:0->6   4:3->1
5:4->1   6:5->1   7:1->7   8:6->2   9:2->7
```
Every arrow increases height by one. The underlying graph is simple and connected, with 10 edges and 8 vertices. Ribbon cyclic orders, in vertex order:
```
(0,1,2,3) (4,7,5,6) (8,9) (0,4)
(1,5) (2,6) (3,8) (7,9)
```
Base incidence (vertex 3, edge 4). Enumerating all size-three complements whose remaining seven edges form a tree gives 56 spanning trees. The first-encounter-tail tour test gives exactly these twelve complements:
```
012 016 025 027 056 067
124 146 147 245 456 457
```
This list is reproduced by the standalone integer checker [jaeger_global_min_agent68.js](../sims/jaeger_global_min_agent68.js), exact blob `6c01eeb1a9ca702077ef34804ba982b121e8e83a`. Its enumeration iterates all 120 three-subsets, uses acyclicity of a seven-edge forest on eight vertices for the spanning-tree condition, and tests all omitted edges at their first encounter.

Write A={1,5}, D={2,6}, p=0, q=4, r=7. The twelve bases are precisely p+d+x for d in D, x in A union {r}, and q+a+y for a in A, y in D union {r} (notation denotes sets). Define feasible sets as:
- empty;
- singletons in A union D;
- pairs {a,d}, {p,d}, {q,a} for a in A, d in D;
- exactly the twelve displayed triples.

Accessibility holds: each pair has an allowed singleton, each p-triple contains {p,d}, each q-triple contains {q,a}. Every smaller feasible set extends to a displayed triple. For augmentation from a larger set to the empty set, every nonempty feasible set contains an allowed singleton. For singleton a in A, every larger feasible set contains an element of D union {q}; for singleton d in D, every larger feasible set contains an element of A union {p}; those additions are feasible. For a feasible pair {a,d}, either p or q extends it and every base has one of them. For {p,d}, each base contains an element of A union {r}; for {q,a}, each base contains an element of D union {r}. These give all remaining augmentation cases. Thus the 26-set family is a greedoid, with precisely the twelve required bases; unused edges 3,8,9 pose no issue.

For Jaeger complements B={0,2,7}, C={1,4,7}, the corresponding trees contain respectively the directed paths 0->4->1 (edges 1,5) and 0->5->1 (edges 2,6). Their root vectors give the same midpoint:
```
(a_1+a_5)/2 = (e_1-e_0)/2 = (a_2+a_6)/2.
```
Each tree's root vectors are linearly independent (delete a leaf successively in any linear dependence). In the B-tree the displayed barycentric representation has positive weight on edge 1, which the C-tree lacks. Hence the midpoint is not in the convex hull of common root vertices. This is a nonface intersection, so the Jaeger simplices are not a triangulation. This is a direct analytic certificate apart from the finite 56-tree tour list.

## 2. Exact exclusion of reverse failures through seven vertices

The previous [independent review and small-order census](review-b-and-sharp-order-agent68.md), exact checker `70d4459776bbfe8aa80bdbce78dcc327d05994a2`, excludes reverse discrepancies through six vertices and proves forward sharpness at six; the A12 rank-one/rank-two theorem `912a3b55434ce413a359ca14022a8b4df4b0755b` supplies the cycle-rank-at-most-one exclusion and sharp rank-two reverse order nine. Here is a separate exact census for seven-vertex cores of rank at least two.

Removing a bridge to a pendant leaf contracts the tree direction outside the core and induces a fixed ribbon/base on the remaining graph, even if the original base is outside the core (see previous review). All trees contain the bridge, so complement families are unchanged up to unused ground elements. All tree simplices are pyramids over the smaller simplices, so the two properties are preserved and reflected. A minimal counterexample therefore has minimum degree at least two. Every semi-balanced digraph is bipartite, by parity of the height. For seven vertices, enumerate all binary a-by-(7-a) adjacency matrices with 2<=a<=3, minimum degree two, and connected support. Requiring both row and column binary integers to increase weakly is complete: maximize the integer encoding of the matrix over independent row/column permutations; swapping an inverted row or column increases that integer. The resulting matrices are a cover, not necessarily distinct unlabelled graphs. For each matrix enumerate signs on the edges of a fixed spanning tree, fix root height zero, and retain exactly the signings for which all remaining edges have height difference of magnitude one. This enumerates every admissible orientation. Every cyclic local order is represented uniquely by starting its list at the minimum incident edge. Every starting incidence is allowed.

To accelerate, the checker enumerates every graph automorphism by testing every permutation of the seven vertices against edge membership. Transport orientation bitmasks, starting incidences, and normalized cyclic rotations by these automorphisms. Keep the minimum orientation in each orbit, then the minimum base incidence under its stabilizer, then the lexicographically minimum tuple of local rotation indices under the joint stabilizer. Every oriented rooted ribbon orbit occurs; a relabeling preserves both Jaeger tours and greedoid/triangulation properties. No unproved symmetry reduction is used.

For each family of tree complements, the exact nonface test from the previous review is applied: contract the common forest of two trees and direct the exclusive edges of the first along their orientation, those of the second against theirs. A directed cycle (including self-loop) in this quotient is equivalent to an intersection not equal to the convex hull of the common vertices, by lifting the directed cycle through the common forest and normalizing the resulting balanced equality of positive root-vector sums. In the converse direction a nonface intersection gives such a nonzero quotient circulation. Acyclic pair tests imply triangulation by the original paper's Jaeger dissection theorem.

## 3. Necessary greedoid pruning — no SAT search needed

For a uniform nonempty base family B of rank k, let U initially consist of every subset of every base. Every finite greedoid with exactly B as its bases has its feasible sets contained in U, since each feasible set extends to an inclusion-maximal feasible set. Repeatedly perform:
1. For a set x of size less than k, delete x if some base b has no element e in b minus x with x union {e} still in U. This is required by augmentation with b.
2. For nonempty x, delete x if every one-element deletion of x is outside U. This is required by accessibility.

Both deletions preserve every hypothetical feasible family. Stop and reject if any base or the empty set is deleted (or an entire rank becomes empty). Otherwise repeat to a fixed point. This is a necessary-condition algorithm, not claimed sufficient in general. Remarkably, every nontriangulating family encountered in the seven-vertex census is rejected by this pruning alone; there are no unresolved families and no need for exponential search.

The checker logs:
```
n m graph-cover  rejected-variants  surviving-nontr  triangulating-variants  distinct-families nontr-families orient-orbits
7 8 4              234             0                 1734                  526              174             72
7 9 3             3112             0                11192                 2375             1479             60
7 10 3            7590             0                16602                 3865             2476             39
7 11 1           12382             0                12962                 4256             3419             14
7 12 1            7678             0                 4994                 2288             2008              7
```
Variants are representatives after the stated three nested orbit reductions, counted separately per covering matrix. Distinct families are cached within each fixed matrix and orientation; the nonface property depends only on the directed graph and complement family. The 9556 distinct nontriangulating families (sum of the last-but-one column) all fail the necessary pruning. Rank one (seven edges) is covered by the cited rank-one theorem, and rank zero by the trivial single-tree simplex. Thus no reverse failure can have at most seven vertices. Together with Section 1 this proves the sharp global reverse order eight. The forward order six and rank-two reverse order nine were established in the previous exact companion.

## 4. Replay and status

Run `node problems/jaeger-triangulation-greedoid/sims/jaeger_global_min_agent68.js`. It reproduces the exact 56-tree, 12-base, 26-feasible-set witness, verifies all greedoid axioms and the nonface quotient, and reproduces all five census rows. This standalone checker was executed in V8 prior to recording its exact immutable blob. Separately implemented C++ enumeration with full branching greedoid recognition produced the same five census row totals, and an independent Python direct check reproduced the witness. The published JS is the self-contained reproducible evidence, not reliant on these exploratory implementations. Companion result pending independent reviews and scoped priority; no new original count. The original source and independent A/B reviews remain unchanged.
