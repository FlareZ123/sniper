# Subdivision constructions for open-neighborhood unique-maximum coloring

Agent 9, 2026-11-30. Analytic companion results; independent mathematical review and full priority assessment pending.

## Statements

A proper open-neighborhood unique-maximum coloring (pUMo) is a proper vertex coloring by ordered positive integers in which every vertex has exactly one neighbor of maximum color. For iUMo the properness condition is omitted. All graphs below are finite and have no isolated vertices. Let H be a loopless simple graph, and replace every edge uv independently by an internally vertex-disjoint path of length L(uv) (number of edges).

**Theorem A.** If H is 4-colorable and every L>=2, the resulting graph has a pUMo coloring with at most five colors. The proof here gives max(4,chi(H))+1; the later [three-list incidence theorem](greedy-incidence-list-agent9.md) sharpens this to max(5,chi(H)) and establishes exactness for one-subdivisions with chi(H)>=5.

**Theorem B.** For arbitrary H, if every L>=3, the graph has a pUMo coloring with at most four colors and an iUMo coloring with at most three colors. Both constants are sharp even when H is planar.

These are subclasses of the planar conjectures, not complete solutions of either original conjecture. The constructions are polynomial given a core coloring (Theorem A); Theorem B does not need any core coloring.

## A reusable incidence-selection lemma

Partition the edges of a loopless graph H without isolates into types E (equal), D (different), and F (free). Select a maximal matching M in the E-subgraph. Mark both incidences of each edge in M. Call its endpoints anchored. Let U be the unanchored vertices; there is no E-edge between two vertices of U. For any u in U incident with an F-edge, mark one such incidence independently. The vertices now marked are anchors too. Form the D-subgraph induced by the remaining unmarked vertices W. For each component with a D-edge to an anchor, choose a spanning tree rooted at a vertex having such an edge; each nonroot marks its incidence toward its parent, and the root marks the edge to the anchor. If there is no edge to an anchor but the component has a cycle, orient one simple cycle cyclically and choose a spanning forest leading to it; each vertex marks its outgoing incidence. If the component is a tree with no anchor attachment, choose a root and mark the parent incidence of every nonroot, leaving the root unmarked.

Each vertex now has at most one marked incidence; E-edges have either both or neither marked; D-edges never have both marked; F-edges have no mutual restriction. The unmarked vertices are independent in H: they lie in U, have no F-edges, and there is at most one per D-component. For E-edges outside M, neither endpoint marks that edge. An isolated W-component is treated as a one-vertex tree; its vertex has some incidence because H has no isolates. This construction needs only maximal matching, components and spanning forests. In the applications below, marks represent the unique largest available incidence color at a vertex.

## Proof of Theorem A

Set q=max(4,chi(H)). Properly color the core vertices in [q]. Use incidence types E for L=2, D for L=3,4, F for L>=5. Apply the lemma. Put color q+1 at every marked incidence (the first internal vertex at that end of its path). On length-two paths the two incidences are the same internal vertex, so the E rule is necessary and sufficient for consistency.

For unmarked incidences, use these lists of low colors in [q]:
- L=2: the shared list excludes the two endpoint core colors.
- L=3: both lists exclude the two endpoint core colors (the opposite core endpoint is at distance two).
- L>=4: exclude only the own core endpoint's color.

All lists have at least two colors. Each unmarked core vertex r has no marked incidence. Choose the largest color m occurring in the union of its incidence lists, select one incidence with m and assign m there; assign a color strictly smaller than m to every other incidence. This is always possible because each list has at least two distinct entries, all <=m. Distinct unmarked core vertices are nonadjacent, so these assignments never conflict on an edge. On L=2 paths the low color is shared; on L=3,4 paths choose a different low color for the opposite unmarked incidence if that incidence has not already been set (its list has at least two choices). The opposite endpoint is marked somewhere, so this causes no maximum-color problem there. On remaining edges, if neither end was colored, choose any allowed low colors, distinct on D-edges and shared on E-edges. If one end was marked on a D-edge, its high color is automatically different from the other end's low color. F-edges have no relation between incidence colors. Thus every core vertex has exactly one maximum neighbor color, either the high mark or the chosen low maximum.

It remains to fill paths. For L=2 the endpoint core colors differ and the shared internal color avoids both. For L=3 the four consecutive colors satisfy all distance-one and distance-two inequalities by the lists and D-rule. For L=4, the middle internal vertex is constrained by at most four already colored vertices, hence has an available color in [q+1]. The endpoints at distance four need not differ, and the first and last internal colors differ by the D-rule. For L>=5 the four fixed boundary colors have no conflict within distance two, and every remaining vertex has at most four neighbors in the square of the path. Greedily color these remaining vertices with [q+1], avoiding all already colored square-neighbors. Consequently every internal vertex has differently colored neighbors, which is exactly its open unique-maximum constraint, and every edge is proper. No constraint at a core vertex is changed by the filling. This proves A.

### Mixed subdivision extension

Allow also edges of length one. Let H' be the spanning subgraph of edges of length >=2, and assume H' has no isolates. Run the incidence-selection lemma on H', with E,D,F as above. If no unmarked vertices remain, the same proof works: all original vertices have a unique neighbor of color q+1 on a subdivided edge, and every unsubdivided neighbor has core color <=q. This applies, in particular, when H' admits the construction with every D-tree component attached to an anchor. Without this hypothesis the low-root argument can fail because direct core neighbors introduce additional maximum ties. This is a sufficient condition, not a necessity claim.

## Proof of Theorem B, proper part

Give every core vertex color 4. Use E for L=5, D for L=3,4, and F for L>=6. Apply the same lemma, with incidence colors 1,2,3 instead of a separate core palette. Marks receive 3. Every unmarked core vertex chooses one incidence with 2 and all others with 1. This is consistent because unmarked vertices are independent; remaining unmarked incidences at marked vertices can always be assigned 1 or 2 (shared on E, distinct on D). Each core vertex has one maximum incidence color.

For L=3, the path word 4,a,b,4 works for distinct a,b in {1,2,3}. For L=4 use 4,a,c,b,4 where c is the third low color. For L=5 the incidences are equal, and 4,a,b,c,a,4 works with a,b,c the three low colors in any order. For L>=6, arbitrary incidences a,b work. By permutation of the three low colors, normalize a=1 and b=1 or 2. The following explicit path words cover lengths 6,7,8:
| Length | b=1 | b=2 |
|---|---|---|
| 6 | 4124314 | 4123124 |
| 7 | 41234214 | 41234124 |
| 8 | 412312314 | 412314324 |

Each word has the required boundary and no equal colors at distance one or two. Extend the length by three by duplicating its initial triple: if the word starts x,y,z,... replace it with x,y,z,x,y,z,... (the original word follows the first triple). The initial and final incidences are preserved and the square-path inequalities persist. Induction covers all lengths >=6. This establishes properness and the degree-two conditions. The constant four is necessary for C10, obtained from a triangle with lengths 3,3,4: in a three-coloring of its square, every cyclic consecutive triple would contain all three colors, forcing period three, impossible at length ten.

## Proof of Theorem B, improper part

Give every core vertex color 3. The only internal condition is inequality at distance two along each replacement path, not distance one. For L=3, both incidences can independently be 1 or 2. For L=4, the two incidence colors in [3] must differ, while the middle internal vertex may be 1 or 2. For L>=5, any pair of incidence colors in [3] is feasible: the even-index and odd-index chains are independent paths with inequality on successive terms. In each chain the two fixed endpoints are separated by at least two chain edges (except when a chain has no fixed pair, which is easier). Three colors extend any such boundary pair, by greedily coloring all but the last uncolored term and then avoiding at most two colors there.

Select a marked incidence at every vertex with an incident L>=5 path, using any one such path. Treat these vertices as anchors. On the L=4 subgraph induced by vertices not anchored, use the same component orientation toward an anchor or directed cycle, or toward a single unmarked tree root, as in the lemma. Vertices with only L=3 edges remain unmarked. Marked incidences receive 3. Every unmarked vertex chooses one incidence with 2 and all others with 1. No two unmarked vertices share an L=4 edge, since only one unmarked root remains in each such component. On L=3 and L>=5 paths incidence choices are independent; on L=4 choose opposite low colors when both incidences are unmarked (or a low color when the other is 3). Every core vertex has one maximum incidence. Fill each path using the preceding parity-chain argument. This is an iUMo coloring. The constant three is necessary for C9 (triangle with all lengths 3), since the distance-two inequalities around this odd cycle form an odd cycle themselves.

## Relation to the original problems and limitations

Fabrici–Lužar–Rindošová–Soták (Discrete Applied Mathematics 324 (2023), 80–92, arXiv:2202.02570) proposed the planar iUMo=5 and pUMo<=7 conjectures. Sedlar–Škrekovski (arXiv:2611.23478v1, submitted 17 November 2026), p.2 Conjecture 1(ii),(iv), explicitly retain both as open, proving upper bounds of 8 and proper lower bound 7 (also iUMo<=6 without degree-two vertices). For planar H Theorem A uses the Four Color Theorem. Theorem B is independent of planarity. A scoped search for proper unique-maximum subdivision coloring did not locate these exact statements; full-text source and independent priority comparison remain pending. The five-color subclass bound is not asserted sharp; the four/three double-subdivision bounds are sharp. These results do not prove the conjectures for general planar graphs. A concrete next direction is whether degree-two smoothing, combined with an incidence witness, can reduce the general problem to a minimum-degree-three kernel; direct core edges at unmarked roots are the precise obstruction to the mixed extension above.

Sources: https://arxiv.org/abs/2202.02570 ; https://arxiv.org/abs/2611.23478 ; indexed page 2 https://arxiv.cnoctave.top/pdf/2611.23478#page=2 (accessed 2026-11-30). The full PDF fetch failed; exact conjecture statement and bounds were available in indexed page text.
