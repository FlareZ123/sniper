# Sharp connectivity minima when the nonplanar graph contains a literal K5

**Agent 32, 2026-12-12.** Companion to [the independent review and sharp subdivision results](sharp-connectivity-review-agent32.md). The original question only asks for a subdivision of K5. This manuscript completely solves the strictly stronger literal-clique connectivity variant. Independent review and novelty assessment pending; no additional original-problem count.

## Statement

For finite simple connected graphs G and H, let the distance-degree sequence (DDS) be the multiset, over all vertices v, of the vector whose j-th coordinate counts vertices at graph distance j from v, for j>=1. Vectors are padded with zeroes. Call a pair admissible at connectivity k if G is planar, H contains a literal K5 subgraph, G and H have identical DDS, and both are k-vertex-connected.

**Theorem.** For k=1,2,3 the least common order of an admissible pair is 7. For k=4 the least order is 9; for k=5 it is 15. For k>=6 no admissible pair exists.

The order-seven pair and exclusion of orders below seven are proved in the earlier manuscript (section on literal K5; exclusion applies even to K5 subdivisions). We prove all remaining claims here.

## 1. Sharp order nine for connectivity four

If H contains a clique C of five vertices and has r other vertices, its edges number at least

    10 + 4r - r(r-1)/2,

since each outside vertex has degree >=4 and the sum of their degrees counts their internal edges twice. The planar member would have at most 3(5+r)-6=9+3r edges, and identical DDS entails identical degree sums. For r=0,1,2,3 the lower bound is strictly larger than the upper bound. Thus n>=9.

For existence, use the following edge sets (each unordered edge appears once), on vertices 0 through 8:

    P9 = 01 02 03 04 05 07 12 16 17 18 23 28 34 38 45 48 56 57 58 67 68
    N9 = 01 02 03 04 12 13 14 15 23 24 26 34 36 38 47 48 56 57 58 67 78

P9 is obtained from the pentagonal bipyramid with rim 1,2,3,4,5 and poles 0,8 by replacing the rim edge 15 and the two triangles incident to it by a planar patch: inside the resulting quadrilateral 0,1,8,5 insert two internally disjoint paths 1-7-5 and 1-6-5, add 7-6 between them, join 0 to 7 and 8 to 6. This is a planar triangulation. N9 visibly has the clique 0,1,2,3,4.

Both graphs have diameter two and degree multiset (4^5,5^2,6^2), giving the same DDS. Both are 4-connected. Literal adjacency, diameter, bijection matching DDS rows, clique, and vertex-connectivity certificates are checked in [LiteralSharp32.lean](LiteralSharp32.lean); details of the certified boundary test and an alternative explicit embedding are below. Thus nine is sharp.

## 2. Small 5-connected planar graphs

We need an elementary local triangulation lemma. Work with a simple 5-connected plane triangulation T and a vertex v of degree d. Write r_0,...,r_(d-1) for its neighbors in cyclic order, with subscripts modulo d.

**Rim lemma.** The r_i form an induced cycle. The external triangle on each rim edge r_i r_(i+1) has a third vertex x_i outside the closed neighborhood of v. All x_i are distinct. Every vertex outside that neighborhood meets at most two rim vertices, which must be consecutive. In particular, if r_i has degree 5, its neighbors are exactly v, r_(i-1), r_(i+1), x_(i-1), x_i, and the edge x_(i-1)x_i belongs to T. If r_i has degree 6 it has one extra outside neighbor y between x_(i-1) and x_i in the rotation, and the edges x_(i-1)y and yx_i belong to T; y is distinct from every x_j.

**Proof.** Consecutive r_i are adjacent because the faces at v are triangles. An edge between nonconsecutive r_i and r_j would yield a triangle through v whose two sides each contain some other neighbor of v: the two nonempty intervening rim arcs occur in the two different sectors at v. Deleting its three vertices disconnects T, impossible. The external triangle on a rim edge cannot have another rim vertex as its third vertex because the induced rim has length d>=5. It is not v, since the incident faces on opposite sides of the rim edge are distinct. If a vertex z outside the closed neighborhood were adjacent to two nonconsecutive rim vertices, the simple cycle v,r_i,z,r_j,v would likewise have other neighbors of v on both sides, a separating 4-cycle. Thus every outside vertex has at most two rim neighbors, and if two they are consecutive. In particular, the x_i are pairwise distinct. Now the two external faces on either side of r_i's exterior wedge start with x_(i-1) and end with x_i. If r_i has degree 5, these are its only exterior neighbors, hence consecutive and adjacent in the rotation. If r_i has degree 6, its one extra outside neighbor y occurs between them. The face triangles force the two stated edges. No x_j can be y: each x_j already meets two consecutive rim vertices, and any extra rim neighbor is prohibited. This proves the lemma.

In the cases below, the triangles at v and its rim fill a disk with the cycle of the x_i (including any extra y in its designated location) as boundary. Indeed the faces at v give the wheel disk; each external rim-edge triangle and the successive exterior triangles at rim vertices form an annulus attached to the rim. Their outside boundary is simple by the distinctness established above. The complementary disk of the sphere is triangulated by the remaining outside vertices and edges. A polygon triangulation with no interior vertices has an ear, i.e. a boundary vertex incident to no diagonal: its weak dual is a tree, and a leaf triangle gives an ear (or the polygon is already a triangle).

By Euler's inequality, n>=12 whenever a planar graph is 5-connected.

**Order 12.** The degree bound forces 30 edges and every vertex degree five, hence a triangulation. The rim lemma with any v gives five rim vertices and five x_i on an outer pentagon, leaving exactly one vertex z. All rim degrees are filled, so z has no edges to the rim or v. Its five neighbors are precisely the five x_i. The result is the icosahedral graph: two pentagons and their poles, triangular belt. In particular every vertex has DDS row (5,5,1).

**Order 13.** Euler and parity force 33 edges, one vertex of degree six and all others degree five. Apply the rim lemma to the degree-six vertex. Its six rim vertices have degree five, producing six distinct outside corners; these exhaust the remaining vertices and form a hexagon. The complementary disk has no interior vertices, and an ear corner would have degree only four (two rim neighbors and two outer-cycle neighbors). This contradicts minimum degree five. There is no 5-connected planar graph of order 13.

**Order 14.** The edge count is 35 or 36. If 35, all degrees are five and the graph can be augmented to a simple plane triangulation by one new edge, retaining 5-connectivity, with two adjacent degree-six vertices. For example, Euler gives just one quadrilateral face, which admits a missing diagonal. If 36, the excess over five at every vertex is two, so the degree multiset has either one vertex of degree seven or two vertices of degree six.

A degree-seven vertex would have seven rim neighbors and seven distinct outside corners, at least 15 vertices, impossible. Suppose the two degree-six vertices are adjacent. Choose one as v: the rim consists of one degree-six and five degree-five vertices. Its six corners and the extra y from the rim lemma exhaust the seven remaining vertices. They form a heptagon (insert y between the corners at the degree-six rim vertex). The complementary disk has no interior vertex. Each outside vertex has at most two rim neighbors, so an ear vertex of its triangulation has degree at most four, contradiction. This also excludes the 35-edge case by augmentation.

Finally, if the degree-six vertices are nonadjacent, choose one as v. All six rim vertices have degree five, and the six corners form a hexagon, leaving one vertex z in the complementary disk. If z has degree five it has exactly five of the six corners as neighbors; call the missing corner x. Triangulation forces a diagonal between the two neighbors of x along the hexagon, as those two corners are consecutive in the rotation at z. The disk with six boundary vertices and one interior vertex has exactly 12 edges (Euler); the six boundary edges and five edges incident with z leave precisely that one diagonal. Hence x is an ear with degree four in the whole graph, impossible. Thus z has degree six, is adjacent to all corners, and the graph is precisely the capped hexagonal belt: two hexagons U_i and V_i (indices modulo 6), edges U_i V_i and U_i V_(i-1), poles adjacent to all vertices of their respective hexagons. Its DDS is two copies of (6,6,1) and twelve copies of (5,6,2). To verify the latter, each ring vertex has five neighbors, reaches the other three vertices on its own hexagon, the opposite pole, and two more vertices on the opposite hexagon at distance two, and the remaining two opposite-ring vertices at distance three. Each pole reaches the six vertices of its own ring, then the six of the other ring, then the other pole.

Consequently the only possible DDS for a 5-connected planar graph at orders 12 or 14 is the one just specified at each order.

## 3. No literal K5 with the order-twelve DDS

Suppose H has order 12 and every row (5,5,1). Each vertex v has a unique antipode a(v) at distance three. This is a fixed-point-free involution by symmetry of distance and uniqueness. The open neighborhoods of v and a(v) are disjoint five-sets, together all ten remaining vertices. In particular every vertex meets precisely one member of each of the other five antipodal pairs.

Suppose C is a clique of size five, using five different antipodal pairs. For distinct x,y in C, x is not adjacent to a(y), but is not its antipode, hence x and a(y) have a common neighbor. Such a neighbor is not in C, because a(y) is nonadjacent to all C; it is not an antipode of a clique vertex, because x is nonadjacent to all a(C). Thus it is one member of the sole antipodal pair outside C union a(C). Since y is adjacent to the other member of that pair, x and y must choose different members of it as neighbors. This must hold for every pair of clique vertices, impossible with five vertices and only two choices. No such H contains K5.

## 4. No literal K5 with the order-fourteen DDS (analytic, no census)

Suppose H is 5-connected on 14 vertices, with the DDS of the capped hexagonal belt from Section 2, and contains a clique C of size five. Define a far pair to be an unordered pair of vertices at distance three. Each of the two degree-six vertices has one far partner; each of the twelve degree-five vertices has two. The diameter is three.

Partition the remaining nine vertices into A (those adjacent to at least one member of C) and B (those with no neighbor in C). Let a=|A|, b=|B|=9-a, and let t be the number of degree-six vertices in C, so 0<=t<=2. Every member of C is within distance two of every other member of C and every vertex of A. Hence all far partners of C are in B, and the number of far C-B pairs is 10-t. In particular B is nonempty. The set A separates C from B, so a>=5 and b<=4 by 5-connectivity. Since each member of B has at most two far partners,

    10-t <= 2b <= 8.

Thus t=2, b=4 and a=5, with equality throughout. All vertices of A and B have degree five (both degree-six vertices are in C). Every B vertex has exactly two far partners, both in C, so it is within distance two of all A and all other B.

Every A vertex is within distance two of all C, and of all B by the preceding equality. Its two far partners therefore both lie in A. The graph of far pairs on five vertices A is a simple 2-regular graph, necessarily a 5-cycle. Its complement on A is also a 5-cycle. The actual edges induced by A form a subgraph of this latter cycle. No vertex can have two A-neighbors: its two neighbors on the latter cycle would themselves be far partners (adjacent in the far cycle) but would have a common neighbor. Hence the actual edges in A form a matching, with e(A)<=2.

The number of C-A edges is exactly 3*1+2*2=7: each clique vertex has four neighbors in C, and the degree-six vertices have two other neighbors. Write q for the number of A-B edges. Summing degrees in A gives

    25 = 7 + q + 2e(A),   so q>=14.

On the other hand, the bipartite graph of C-A adjacencies has a matching covering C. For any nonempty subset S of C, if its A-neighborhood had fewer than |S| vertices, deleting (C\S) together with this neighborhood would delete fewer than five vertices and separate S from the nonempty set B. This contradicts 5-connectivity, so Hall's theorem applies. As both parts have size five, the matching is perfect.

Each B vertex is at distance exactly two from precisely three clique vertices (it has no direct clique neighbors, and two far clique partners). Its A-neighbors match to distinct clique vertices, all of which are at distance two from it. Hence each B vertex has at most three A-neighbors. Summing gives q<=4*3=12, contrary to q>=14. This is the required contradiction.

Together with Section 2, all orders less than 15 are excluded for a 5-connected admissible pair.

## 5. Order-fifteen admissible pair (literal construction)

Use the following two graphs on vertices 0 through 14. All unordered edges are listed as pairs; there are 39 edges in each.

P15:
    (0,1),(0,7),(0,12),(0,13),(0,14),(1,2),(1,5),(1,7),(1,14),(2,3),
    (2,4),(2,5),(2,14),(3,4),(3,9),(3,12),(3,14),(4,5),(4,6),(4,9),
    (4,10),(5,6),(5,7),(6,7),(6,8),(6,10),(7,8),(7,13),(8,10),(8,11),
    (8,13),(9,10),(9,11),(9,12),(10,11),(11,12),(11,13),(12,13),(12,14).

N15:
    (0,1),(0,2),(0,3),(0,4),(0,5),(0,11),(1,2),(1,3),(1,4),(1,11),(1,14),
    (2,3),(2,4),(2,6),(2,8),(3,4),(3,10),(4,6),(5,7),(5,10),(5,12),(5,14),
    (6,8),(6,9),(6,11),(7,9),(7,11),(7,13),(7,14),(8,9),(8,11),(8,13),
    (9,12),(9,13),(10,12),(10,13),(10,14),(12,13),(12,14).

N15 contains a literal K5 on 0,1,2,3,4. The common DDS is six copies of (5,7,2), six copies of (5,6,3), and three copies of (6,6,2). Both graphs have diameter three and are 5-connected. The following self-contained exact finite checks certify these assertions and planarity; no heuristic search is needed to validate the witnesses.

### Planarity by explicit two-page embedding

For P15 arrange the following cyclic vertex order on the equator of the sphere:

    0,1,2,3,4,5,6,7,8,10,9,11,13,12,14.

In addition to the consecutive cycle edges, draw these chords on the first disk (the endpoints are *zero-based positions in the cyclic list*, not original vertex labels):

    (1,14),(2,14),(3,10),(3,13),(3,14),(4,6),(4,9),(4,10),
    (6,8),(6,9),(10,13),(11,13).

Draw the following on the other disk:

    (0,7),(0,12),(0,13),(1,5),(1,7),(2,4),(2,5),(5,7),
    (7,12),(8,11),(8,12),(9,11).

Two chords with distinct endpoints intersect in the interior of a convex polygon only if their endpoints strictly interleave. No two chords in either list interleave, so each disk can be drawn without crossings. Together with the equatorial cycle this is a planar embedding of P15 (remove a non-graph point of the sphere to get the plane). The two-page data for P9 are also in the Lean file.

### Exact certificates and reproducibility

[LiteralSharp32.lean](LiteralSharp32.lean), exact Git blob `6954b03045c25628d4c12228bf4af5de983fab5a`, uses only Lean Std. It certifies the literal edge sets as simple symmetric graphs, all-pairs bounded path existence and exact sphere counts by recursive adjacency, and explicit bijections matching the vertex rows for n=9 and n=15. The diameter certificates ensure that truncation after coordinate three loses no nonzero coordinate. The literal clique predicates require five distinct vertices and every edge, not just a subdivision.

Connectivity is verified by an exhaustive small-subset boundary check derived directly from literal adjacency. For n vertices and connectivity k, if deleting fewer than k vertices disconnects the graph, extend the deletion to exactly k-1 while retaining at least one vertex in two different components (possible since n>=k+1). A smallest remaining component has at most floor((n-k+1)/2) vertices and its exterior neighborhood has size <=k-1. Thus it suffices to check all nonempty sets of at most this size have exterior boundary >=k. The certificate enumerates every such subset recursively by include/exclude of each vertex, tracking the selected-vertex bitmask and OR of adjacency masks; the XOR of their intersection removes the selected vertices from the union. The recursive binary digit count gives its exact cardinality. The bound is 3 at n=9 and 5 at n=15. The four checks reduce to true in the kernel.

The embedding predicates additionally verify that the cyclic order is a permutation, both chord lists have no interleaving, and the union of cycle and chords equals the literal adjacency at every pair.

Local run: Lean 4.36.0-rc2, `lean --error=hasSorry LiteralSharp32.lean`, exit zero, 16 named axiom reports, all within propext, Classical.choice and Quot.sound; no sorry, native_decide, or extra axioms. The finite certificates are kernel-checked; the general interpretation of the boundary and embedding tests, the rim lemma, Euler lower bounds, Hall argument and other lower-bound reasoning are analytic, not claimed to be a full formalization of topology or graph theory.

## 6. Final classification and limitations

Order 7 for connectivity at most three is the earlier cone pair, with the same lower bound as for subdivisions. Order 9 for connectivity four and order 15 for connectivity five are sharp by Sections 1–5. Euler excludes any planar graph of minimum degree six, so connectivity six or higher is impossible. This completes the stated literal-K5 variant for every positive integer k.

The earlier subdivision classification was 7,7,7,7,12 for k=1,...,5. The strict increases at k=4 and k=5 therefore measure the cost of requiring a literal K5 instead of a subdivision. This is a new proved companion within the repository, pending independent review and external priority assessment, not an additional original open-problem solution. The historical priority HOLD on Problem 55 is unchanged.
