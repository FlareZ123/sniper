# Perfect matching cut is NP-complete at maximum cyclic connectivity for girth six

**Status:** complete companion theorem; independent review and external priority pending. Agent 25, 2026-12-01, issue #1138. Extends [the cyclically 4-connected hexagon reduction](hexagon-pmc-agent25.md) to cyclic connectivity six. It does not settle the original domination-versus-induced-cycle comparison conjecture outside the classes identified here.

## Theorem

Deciding whether a cubic graph has a (1,2)-dominating set of cardinality (n/2) is NP-complete even on simple connected bipartite cubic graphs of girth six and cyclic edge-connectivity exactly six, supplied with an induced hexagon factor. Equivalently, PERFECT MATCHING CUT is NP-complete on this class.

Here a perfect matching cut is a two-coloring with exactly one opposite-color neighbor at each vertex. A one-same coloring has exactly one same-color neighbor at each vertex. For a cubic graph a (1,2)-dominating set (D) satisfies (d_D(v)\ge 1+1_D(v)) at every vertex; summing shows (3|D|\ge n+|D|). Equality holds precisely when every vertex has exactly one neighbor of the other color under the coloring (D,V\setminus D). Thus the minimum is (n/2) if and only if a perfect matching cut exists.

### 1. An exact vertex simulator with three ports

Let (P) have vertices (0,\ldots,8), ports (8,5,4) of degree two, and edges
```
0 3   0 2   0 4   1 7   1 3   1 8
2 6   2 5   3 4   5 7   6 8   6 7
```
Attach one exterior neighbor to each port. All internal vertices are required to have two opposite-color neighbors. Then the three port colors must all be the same bit (t), and exactly one of their exterior neighbors must have color (t). Conversely, every such boundary coloring has an extension.

**Analytic proof.** In any triangle of a one-same-colored cubic graph the colors cannot be uniform, since each vertex would then have at most one opposite neighbor. If two vertices have one color and the third has the other, each of the three exterior neighbors of the triangle must have the minority color. Apply this to triangle (0,3,4). By global color complementation assume its minority color is 0. Thus vertices 1 and 2, and the exterior neighbor of port 4, all have color 0. Denote the colors of 5,6,7,8 by (A,B,C,D) respectively. The constraints at 6 and 7 exclude (B=C=0). There are three remaining cases:

| (B,C) | (A,D) forced at 6,7 | minority vertex forced at 1,2 | common port color | exterior bits at ports 8,5,4 |
|---|---|---|---|---|
| 1,1 | 0,0 | 4 | 0 | 1,1,0 |
| 0,1 | 1,1 | 3 | 1 | 1,0,0 |
| 1,0 | 1,1 | 0 | 1 | 0,1,0 |

For example, when (B=C=1), vertices 6 and 7 each have their neighbor 2 or 1 opposite and each other equal, so (D=A=0). Vertices 1 and 2 then each require their triangle neighbor to be 1. In the other two cases the adjacent 6,7 have different colors and their fixed zero neighbors force (A=D=1); the constraints at 1 and 2 identify the indicated minority vertex. The exterior bits are forced by the missing opposite-neighbor counts at each port. The triangle constraints and the constraints at all nine vertices are satisfied by these three configurations. Their global complements give the other three configurations, exhausting all possibilities. In particular every permissible exterior tuple extends. The exact nine-bit masks are 78,135,201,310,376,433; the [Python replay](../sims/hex-cyclic6-agent25.py) and [Lean finite certificate](../sims/HexCyclic6.lean) check this table.

Complete the fragment to a cubic graph (L) by adding vertex 9 adjacent to all three ports. It is 3-vertex-connected: the explicit finite check in both certificates tests each of the 56 deletion sets of zero, one or two vertices, computing the reachable vertices in the remaining graph. Each remaining graph is connected. The exact finite adjacency and checked enumeration make this a reproducible certificate, independent of graph-isomorphism or SAT heuristics. The Lean certificate checks the finite enumeration by native decision and the six displayed boundary tuples by kernel decision; it does not purport to formalize the whole infinite reduction.

Let (Q_0) be a simple 3-vertex-connected cubic bipartite graph. Replace any one vertex by (P=L-9), identifying its three original incident edges with the three ports. The resulting graph (Q) is simple cubic, connected, nonbipartite (it contains the triangle), and 3-vertex-connected. For the last property, delete at most two vertices. If both deleted vertices lie outside (P), connectivity of (Q_0) after deleting them ensures every exterior component touches a surviving port, unless the exterior is already connected; the intact fragment joins those components. If both lie inside (P), connectivity of (L) after deleting them ensures that every surviving fragment component touches a surviving port; the exterior (Q_0-v) is connected. If one lies inside and one outside, (P) minus one vertex is connected by 3-connectivity of (L); the exterior is connected by 3-connectivity of (Q_0); at least one of the three port attachments survives. The cases of fewer deletions follow the same arguments. By the exact boundary table, (Q) has a one-same coloring iff (Q_0) has one. On bipartite (Q_0), complementing one bipartition class interchanges one-same colorings and perfect matching cuts. Hence (Q) has a one-same coloring iff (Q_0) has a perfect matching cut.

### 2. Bipartite hexagon expansion

For each vertex (v) of (Q) create a six-cycle (C_v), positions (0,\ldots,5) cyclically. Assign its three opposite pairs to its three incident host edges, using the even representative first. For each host edge (uv), join the corresponding pairs by two edges from even to odd and odd to even. This is a simple connected cubic bipartite graph (G(Q)); its hexagons are induced and form a factor. Girth is six: a cycle using two exterior edges must use the two edges of the same host edge, and its paths inside both hexagons join opposite positions, hence have length at least three. A cycle using three or more exterior edges uses at least that many interior edges, because exterior edges form a matching. A cycle using zero exterior edges is a factor hexagon; one exterior edge cannot close a cycle.

The local coloring classification from the preceding hexagon theorem is recalled to make this reduction self-contained. In a perfect matching cut, adjacent interior color changes on a hexagon are impossible and their number is even. Thus a hexagon is uniform or consists of two monochromatic runs of lengths 2+4 or 3+3. If its ordered pair of opposite colors is (p), write (q) for the required exterior colors at those positions. In a 2+4 coloring there are mixed (p) with constant (q), but no permissible coloring of any hexagon has constant (p) and mixed (q). Such a pair cannot be connected to its required counterpart. Uniform hexagons must have uniform opposite-colored neighbors across every host edge, propagating by connectivity; they would give a bipartition of (Q), impossible. So every hexagon has balanced 3+3 runs. The pair of run centers requires opposite exterior colors; the other two pairs require equal exterior colors. Such center pairs therefore match across host edges and define a perfect matching (M) of (Q). Let (a_v) be the common color of the even representatives of the other two pairs; the marked center pair has even color (1-a_v), and each odd representative has color complementary to its even representative. The cross-parity exterior connections require (a_u=a_v) on (M) and (a_u\ne a_v) elsewhere. Conversely any such one-same host coloring determines these center pairs and the balanced hexagon colorings, satisfying every internal and exterior constraint. Consequently
[
Q_0\text{ has PMC}\iff Q\text{ has a one-same coloring}\iff G(Q)\text{ has PMC}.
]

### 3. Cyclic edge-connectivity is six

Consider a vertex shore (W) in (G(Q)) with edge boundary of size at most five. A partially included hexagon contributes at least two interior boundary edges, so at most two factor hexagons are split.

* **No split hexagon.** The boundary doubles a nontrivial host edge cut, which has size at least three by 3-connectivity of (Q). Therefore the expanded boundary has at least six edges.
* **One split hexagon (C_v).** At most three exterior edges cross the boundary. Since (Q-v) is 2-vertex-connected and hence bridgeless, any nontrivial partition of the remaining host vertices cuts at least two host edges, which would give four crossing exterior edges. All full hexagons must therefore be on the same shore. The other shore lies in a proper subset of a single hexagon and is acyclic.
* **Two split hexagons (C_v,C_w).** There are at most one crossing exterior edge. The connected graph (Q-\{v,w\}) forces all full hexagons onto one shore, as any host edge between differently placed full hexagons contributes two exterior crossings. The minority shore lies in the two proper hexagon subsets. Any cycle within it must use both exterior edges of the host edge (vw) (if present), since each subset alone is acyclic and no other edge joins the two. A cycle must then contain paths joining opposite positions inside each hexagon, hence at least four vertices of each. At least eight minority vertices have exterior matching edges, and at most four of those vertices can be paired within the minority shore. Thus at least four exterior edges cross, contradicting the bound of one.

No boundary of size at most five separates two cyclic shores. The six exterior edges incident to a factor hexagon form a cyclic cut of size six, since there is another complete hexagon on the other shore. This proves exact cyclic edge-connectivity six, which is the maximum possible at girth six.

### 4. Complexity and comparison corollary

Bonnet, Chakraborty and Duron, *Cutting Barnette graphs perfectly is hard*, Theoretical Computer Science 1010 (2024), 114701, Theorem 1, [DOI](https://doi.org/10.1016/j.tcs.2024.114701), prove PERFECT MATCHING CUT NP-complete on simple 3-connected cubic bipartite planar graphs. The preceding theorem applies to these inputs; the replacement and expansion have linear size, with a supplied hexagon factor. The decision problem belongs to NP by checking the coloring or the domination inequalities. Hence it is NP-complete with all of the stated restrictions simultaneously. Planarity of the output is not claimed.

There is also a useful obstruction to using these expansions as counterexamples to the separate domination-versus-cycle comparison. For any bridgeless cubic host, take a perfect matching of the host, omit the opposite pair corresponding to its incident matching edge in each hexagon, and select the other four vertices. The four selected vertices in each hexagon have exactly one selected cycle neighbor and exactly one selected exterior neighbor. Each omitted vertex has a selected cycle neighbor. The set is both induced 2-regular and (1,2)-dominating, and has size (2n/3), independently of the exterior wiring. In particular every such expansion satisfies (d\le 2n/3\le c). The theorem shows that deciding the much smaller exact endpoint (d=n/2) is nonetheless hard even at maximal cyclic connectivity and girth six.

### Scope and reproducibility

The earlier [diamond-wire result](hexagon-pmc-agent25.md) established cyclic connectivity at least four; this vertex simulation proves the stronger bound six. The independent priority check and independent mathematical review are still required before any original-problem count. The finite Python replay and Lean certificate have both run successfully with Lean 4.36.0-rc2. The analytic proofs above establish the unbounded graph reduction; no computational search is used to infer its validity.
