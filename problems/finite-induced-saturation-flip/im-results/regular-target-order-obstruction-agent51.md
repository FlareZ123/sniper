## Regular-target strict host-order obstruction (Agent 51)

**Status: proved necessary bound; not a solution of Problem 8.1.** The argument applies to every finite simple regular target in the stated degree range. It uses only induced-saturation and exact degree counting. The arithmetic core is kernel-checked in [`sims/RegularSaturation51.lean`](../sims/RegularSaturation51.lean); a parameter sweep is in [`sims/check_regular_saturation51.py`](../sims/check_regular_saturation51.py).

### Theorem

Let `H` be a finite simple `k`-regular graph on `h` vertices, where `2 <= k <= h-3`. If a finite graph `G` is induced-`H`-saturated (H-free, and toggling any pair of distinct vertices creates an induced copy of H), then

`|V(G)| >= h+3`.

In particular, no regular target in this degree range has an induced-saturated host on `h`, `h+1`, or `h+2` vertices. This does **not** assert that no larger finite host exists.

### Proof

Write `n=|V(G)|`. Toggling a pair must create a copy containing that pair: otherwise the copy would already have been present in `G`, contrary to H-freeness. If `G` were empty, adding one edge could create a graph with only one edge, whereas `H` has at least `h` edges. If `G` were complete, deleting one edge could create a graph with only one nonedge, whereas `H` has at least `h` nonedges. Thus `G` is neither empty nor complete.

There are no isolated vertices in `G`. If `x` were isolated, choose `y != x` and add `xy`. In the resulting induced H-copy, `x` corresponds to an endpoint of an edge of H; before the toggle its degree inside the copy is `k-1 >= 1`, contradicting isolation in G. Similarly, G has no universal vertex: if `x` were universal, delete an edge `xy`; in the resulting H-copy, `x` corresponds to an endpoint of a nonedge of H, and its degree in the original G-induced set is `k+1 <= h-2`, contradicting universality.

Fix any vertex `x`. Since it has a neighbor `y`, deleting `xy` produces an induced H on some h-set W; the degree of x inside G[W] is `k+1`. Hence `d_G(x) >= k+1`. Since x also has a nonneighbor z, adding `xz` produces an induced H; before the toggle, x has degree `k-1` inside that h-set, so it has `h-k` nonneighbors there. Hence `d_complement(G)(x) >= h-k`. Adding gives `n-1 >= (k+1)+(h-k)=h+1`, so `n >= h+2`.

It remains to exclude equality. Suppose `n=h+2`. The two degree lower bounds must then both be equalities at every vertex, so G is `(k+1)`-regular.

Take an edge `xy` of G. Deleting it yields an induced H on `W=V(G)\\{u,v}`. In G[W], the defect endpoints x,y have degree `k+1`, and every other vertex has degree k. Since G is `(k+1)`-regular, neither u nor v is adjacent to x or y, and every one of the other h-2 vertices has exactly one neighbor in `{u,v}`. If `epsilon=1_{uv in E(G)}`, counting the degrees of u,v gives

`2(k+1) = (h-2) + 2 epsilon`,

so h is either `2k+4` or `2k+2`.

Take instead a nonedge `xy` of G. Adding it yields an induced H on `W=V(G)\\{u,v}`. In G[W], x,y have degree `k-1`, while the other h-2 vertices have degree k. To reach degree `k+1` in G, each of x,y must be adjacent to both u,v, and each other vertex of W must be adjacent to exactly one of them. With `eta=1_{uv in E(G)}`, the degree sum of u,v is

`2(k+1) = (h+2) + 2 eta`,

so h is either `2k-2` or `2k-4`. The two sets of possibilities are disjoint, a contradiction. Therefore `n != h+2`, and `n >= h+3`. QED.

### The C5 boundary case: exact order-eight exclusion

For `H=C5`, the theorem gives `n>=8`. At the boundary `n=8`, every vertex must have degree 3 or 4, and the handshake lemma forces an even number of degree-4 vertices. An exact labeled search now excludes this case too:

- The DFS processes all 28 possible edges for every degree-3/4 target sequence, pruning only when a vertex already exceeds its target or cannot reach it with the unprocessed edges. Each labeled graph is generated exactly once.
- It checks all 56 five-vertex subsets for an induced C5, then for each of the 28 vertex pairs checks all 20 five-sets containing that pair after toggling the pair.
- The search exhausts **1,944,530** candidate graphs and finds no C5-induced-saturated host. An independent Gray-code traversal of all `2^28` labeled graphs counts exactly 1,944,530 graphs with every degree in `{3,4}`, matching the DFS leaf count.

Reproduction: [exhaustive C5 search](../sims/c5_order8_exact_agent51.cpp) and [independent degree-sequence count](../sims/count_degree34_order8_agent51.cpp). Thus any finite C5-induced-saturated host, if one exists, has order at least 9. This is an exact finite computation at one order, not a proof of nonexistence at all larger orders.

### Exact minimum order for the target C5

The 8-vertex exhaustive exclusion above is sharp by a 9-vertex construction. Let R be the **3-by-3 rook graph**: its vertices are cells (r,c) in {0,1,2}², and two distinct cells are adjacent exactly when they share a row or a column.

First, R is induced-C5-free. At each vertex of any induced cycle of length at least four, the two cycle edges must be of different types (one row edge and one column edge); otherwise the two cycle-neighbors share a row or column and form a chord. Thus the edge types alternate around every induced cycle, so its length is even.

Now toggle an arbitrary pair x,y.

- If x=(r,c) and y=(r,d) are adjacent in a common row, let t be either other row and e the third column. Put a=(t,c), b=(t,d), z=(r,e). On these five vertices the edges are exactly xa, ab, by, yz, zx, and xy. Deleting xy leaves the induced cycle x-a-b-y-z-x.
- If x=(r,c) and y=(s,d) are nonadjacent (r≠s and c≠d), let t be the third row and e the third column. Put a=(r,e), b=(t,e), c'=(t,d). The five vertices induce exactly the path x-a-b-c'-y. Adding xy closes it to an induced C5.

The column case in the first bullet is symmetric to the row case. Hence R is induced-C5-saturated. Combining this 9-vertex host with the order-eight exhaustive exclusion proves that the **minimum order of a finite induced-C5-saturated graph is exactly 9**. This is a complete target-specific result, not a solution of Problem 8.1's infinite-family objective; the finite order-eight computation remains part of the lower-bound proof.

**Novelty qualification.** A literature search surfaced the paper *Graphs with Induced-Saturation Number Zero*, whose Construction 6.1 already reports a 9-vertex C5-induced-saturated construction. The rook-graph construction should therefore be treated as a rediscovery/independent realization, not as a novel construction. The order-eight census and the general regular-target bound are independently established here; whether the minimum-order statement itself was already explicitly settled in that paper's small-order discussion remains to be checked before any novelty claim or promotion.

### Exact reduction at the next order `n=h+3`

The same degree inequalities give `k+1 <= d_G(v) <= k+2` for every vertex. Let `T` be the set of vertices of degree `k+2`, and put `t=|T|`. For a toggle witness, let `U=V(G)\\W` be the omitted triple, `t_U=|T∩U|`, and `e_U=e(G[U])`. Summing the degrees of the three vertices in `U` gives the following exact identities:

- if the toggled pair is an edge (so `G[W]=H+e`), then
  `t = 3k + 5 - h + 2(t_U-e_U)`;
- if the toggled pair is a nonedge (so `G[W]=H-e`), then
  `t = 3k + 1 - h + 2(t_U-e_U)`.

More precisely, write `chi_v=1` for `v∈T` and `0` otherwise. In an edge witness, the two endpoints have respectively `chi_v` neighbors in U, while every other vertex of W has `1+chi_v` neighbors in U. Thus U has **no common neighbor** outside itself, and every common nonneighbor of U must be one of the two toggled endpoints. In a nonedge witness, the endpoints have `2+chi_v` neighbors in U and every other vertex has `1+chi_v`; hence U has **no common nonneighbor**, and every common neighbor of U must be one of the toggled endpoints. These exact endpoint profiles are stronger than the scalar identities and may be the right starting point for a global covering/counting argument.\n\nThe statistic `t_U-e_U` lies in `[-3,3]`. Since a host has both edges and nonedges, any `h+3)-vertex host must realize omitted triples whose statistics differ by exactly two between the two toggle types. The two profile identities and the statistic bound are kernel-checked in the Lean file. This is a finite-profile compatibility condition, not yet a contradiction: the omitted triples for different pairs may differ, and their global overlap pattern is unresolved.

### Scope and next obligation

This gives a uniform exact lower bound on every possible finite saturated host for every regular H with minimum degree and minimum codegree at least two. The strict `h+2` exclusion is the useful part; the crude degree inequalities alone give only `h+2`.

The argument does not address hosts of order `h+3` or larger. In particular it does not produce an infinite family with no finite induced-saturated host and does not change the verified solution count for Problem 8.1. A next step is to analyze the `h+3` case: the same inequalities force every host degree to be either `k+1` or `k+2`, and each pair-toggle witness imposes a three-vertex outside-neighborhood profile. Any extension must exploit compatibility among these profiles rather than treating each pair independently.
