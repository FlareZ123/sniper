# Factor two at girth nine for K5-minor-free domination–packing

**Critic, 2026-12-01. New analytic candidate companion; independent review and external priority pending.** This improves the girth-eleven threshold in [Agent 4's high-girth proof](high-girth-agent4.md). It addresses the high-girth direction of [Cames van Batenburg, arXiv:2607.13424v1, §4.1](https://arxiv.org/html/2607.13424v1#S4.SS1), not the unrestricted optimal constant. No original-problem count increment.

## Theorem

Let G be any finite simple K5-minor-free graph of girth at least nine and let X be any subset of its vertices. Write gamma_X for the minimum number of closed neighborhoods covering X, and rho_X for the maximum size of a subset of X whose distinct members have distance at least three in G. Then gamma_X <= 2 rho_X.

We use only Wagner's classical clique-sum theorem and the following elementary paired reduction and strengthened structural lemma.

## 1. Minimal counterexample and suppression

Choose a counterexample minimizing the number of targets, then the total number of vertices and edges. Since domination and packing add over components, G is connected and X is nonempty. Put Y=V(G) minus X. Edges between vertices of Y can be deleted without changing target pairs at distance at most two, and any cover after deletion is still a cover in G. A non-target of degree zero or one can similarly be deleted without increasing the minimum covering requirement in the restored graph (a center at a non-target leaf can be replaced by its neighbor). Thus Y is independent and all its vertices have degree at least two.

Every target x has degree at least three: otherwise at most two centers cover all targets at distance at most two from x (its neighbors, or itself if isolated). Solve the remaining, strictly smaller target set in G by minimality and add x to its packing. The same argument gives the following stronger reduction:

**Paired reduction.** If distinct targets x,y have distance at least three and at most four centers cover every target in their two closed distance-two neighborhoods, there is no counterexample. Indeed, remove the union of those neighborhoods from X. The remaining set Z has gamma_Z <= 2 rho_Z by minimality (also for the empty set), rho_X >= rho_Z+2, and gamma_X <= gamma_Z+4.

Suppress every degree-two non-target, marking each resulting edge S; mark all original edges O. Call the resulting graph H. It is simple because girth nine forbids the triangles and quadrilaterals that duplicate or parallel suppressions would imply. It is a connected minor of G, has minimum degree at least three, and preserves every target's degree. Every edge of type S joins two targets, and all edges incident to a remaining non-target are O. A cycle of H lifts to a simple cycle of G, replacing each S edge by its own two-edge path. Hence H has girth at least five.

## 2. At most three cubic vertices on each pentagon

Any 5-cycle of H has at most one O edge (its lifted length is at least nine). All of its vertices are therefore targets.

First suppose x,a,y,b,c,x is such a pentagon, x and y both of degree three, and the four cyclic edges incident to x or y are S. The lifted x-a-y path has length four; a different path of length at most two would yield a cycle of length at most six, contradicting the girth. Thus x,y form a valid packing pair. Take their respective unique off-cycle neighbors in G as two centers; these cover the targets reachable via those off-cycle edges and x,y themselves. The degree-two non-targets on the four cyclic edges contribute only the endpoints as targets. The remaining targets a,b,c can be covered by two centers: a itself and the suppressed connector between b and c if bc is S, or b if bc is O. These four centers cover the requisite union. The paired reduction rules out this pair of cubic vertices.

On an all-S pentagon no two nonadjacent vertices can both have degree three. Its cubic vertices therefore number at most two.

For the other case write the pentagon a,b,c,d,e,a with ab the only O edge. The preceding argument rules out c,e as a cubic pair. It also suffices to rule out a,c (and symmetrically b,e). Their lifted path through b has length three, and any alternative path of length at most two contradicts the girth. Select b and the respective unique off-cycle neighbors of a and c, together with the suppressed connector on de. The center b covers every target reachable from a through the original edge ab, and b itself. The off-cycle centers cover the contributions from their off-cycle edges, including a,c. The cyclic S edges contribute only their endpoints; d,e are covered by the fourth center. Hence the paired reduction again applies. The forbidden cubic pairs a-c-e-b form a path on four vertices, whose independent sets have size at most two. Adding d gives at most three cubic vertices on the pentagon.

## 3. Strengthened structural lemma

**Lemma.** No nonempty finite simple K5-minor-free graph of minimum degree at least three and girth at least five has at most three degree-three vertices on each 5-cycle.

We prove this with a plane boundary lemma, then induction on a clique-sum tree. The degree-three count always refers to degrees in the graph H of the structural lemma.

### 3.1 Boundary-free plane pieces

In a connected plane graph with all degrees at least three and the stipulated cycle conditions, assign charge d(v)-4 to each vertex and length(f)-4 to each face, counting face-walk multiplicity. Euler gives total -8. Faces have length at least five, and length-five face walks are simple cycles. Indeed a plane facial walk has no immediate reversal at a vertex of degree at least two; any non-simple such closed walk of length at most five would split at a repeated vertex into two nonempty closed subwalks each of length at least three. (There are no loops and a length-two subwalk would have an immediate reversal.) Each cubic vertex needs one unit, obtained at 1/3 per incident corner. A pentagonal face has charge one and at most three requests; a face of length l>=6 has charge l-4>=l/3. All charges become nonnegative, impossible.

### 3.2 Plane boundary lemma, including virtual edges

Suppose F is a connected simple plane graph obtained from a subgraph of H by adding, if necessary, dummy vertices and virtual edges to make a triangle T on its boundary vertices, with T a designated face. All virtual edges have both ends in T. Every interior vertex retains all its H incidences; thus its degree is its degree in H, at least three. Vertices of T have degree at least two. If there are interior vertices, we claim F consists of T and just one interior cubic vertex adjacent to all three boundary vertices.

As before the total charge is -8. The initial sum for the three boundary vertices and designated face is -7+e, where e counts edges between T and interior vertices. Allocate a budget of 1/2 to each of the two face-sides of every cross edge, total e. This budget is paid from the boundary charge, irrespective of individual boundary degrees.

Every nondesignated triangular face contains a virtual edge (H has girth five), hence two boundary vertices and one interior vertex. It cannot have all three boundary vertices because the designated T face and another T face would exhaust the sphere. Pay its deficit one from its two cross-edge sides, 1/2 each. All nondesignated faces of length three through five are simple by the facial-walk observation in 3.1, since minimum degree is at least two.

For each interior cubic vertex v let q be the number of boundary neighbors and t the number of incident triangular faces. If q<=1 then t=0. If q=2 then t<=1. If q=3 then t<=2, unless all three triangular corners at v are facial, in which case those triangles and the designated T exhaust the sphere and F is the claimed four-vertex graph. In this exceptional case all three T edges are virtual, since a real T edge would make a triangle in H. We may therefore assume the exception does not occur.

* For q>=2 there are at least 2q-2t>=2 nontriangular cross-edge sides at v. Use two of them at 1/2 each to meet the full deficit one.
* For q=1 use 1/3 from each of the two nontriangular sides of the unique cross edge. Request the remaining 1/3 from the corner with both neighbors interior.
* For q=0 request 1/3 from each of the three incident corners.

No side is double-charged: triangle payments use triangular sides, and each other side has a unique interior endpoint. Every remaining request is thus at a cubic interior vertex whose two adjacent face-walk neighbors are interior. Such a corner cannot occur on a triangle or quadrilateral, since each must have a virtual edge with consecutive boundary ends. A real pentagon has at most three cubic vertices by hypothesis; a virtual pentagon has at most three interior vertices and at most one corner with both adjacent vertices interior. In either case its unit charge is sufficient. Faces of length l>=6 again pay at most l/3 <= l-4. All interior vertex and nondesignated face charges become nonnegative. The boundary aggregate, after payments of at most e, is at least -7. This contradicts total -8 and proves the boundary lemma.

### 3.3 Wagner tree induction

Augment H to an edge-maximal K5-minor-free graph on its vertices. By Wagner's theorem it has a tree of planar triangulation bags and copies of the cubic eight-vertex Wagner graph W, joined along cliques of at most three vertices. Small planar bags are allowed. The adhesion clique edges exist in the augmented graph, not necessarily H. Split planar bags along separating triangles so every adhesion triple in a planar bag is facial, assigning each former adjacent bag to a piece containing its entire adhesion. This maintains the running-intersection property. Root the tree arbitrarily.

For a nonroot bag U let S be its parent adhesion and R the union of its descendant bags, including U. We prove bottom-up: R minus S is empty or consists of one vertex whose full H neighborhood is precisely S and has size three. The tree separation implies every vertex of R minus S retains its entire H neighborhood inside R.

By induction, each nonempty child interior contributes just a degree-three star on a triple in U. No two such stars can have the same neighborhood (indeed sharing two neighbors makes a 4-cycle). Temporarily omit a star whose triple is exactly S, if one exists, so the parent boundary can be kept facial. There is at most one, and it has no neighbor in the remaining interior, so this omission affects no interior degree.

If U is planar, embed its supergraph bag and insert each remaining child star inside its facial adhesion triangle; these triangles are distinct. Remove all supergraph-only edges except those required for the parent boundary. If the parent adhesion has size three, use its facial triangle as T. For a two-vertex adhesion keep its edge and add a dummy vertex and two virtual edges in an incident face. For a one-vertex adhesion add two dummy vertices and their triangle. These operations preserve all H incidences of every interior vertex. For empty adhesion no boundary is needed. Any component disjoint from T is impossible by 3.1. The component containing T has either no interior, or precisely the single star of 3.2. If the temporarily omitted star existed, it cannot coexist with another star on S because of the resulting 4-cycle. This proves the claimed induction step.

If U is W, all its adhesions have size at most two because W has no triangle, so induction supplies no child star. All W edges incident to an interior vertex are present in H: that vertex needs degree at least three and W is cubic. At most one W edge, with both ends in S, could be missing. But W, with vertices numbered cyclically 0 through 7 and chords joining opposite vertices, contains the vertex-disjoint 4-cycles (0,1,5,4) and (2,3,7,6). At least one survives in H, contradiction.

At the root, S is empty, no star is omitted and all incidences are retained. The planar root is impossible by 3.1, and W is impossible as above. This completes the structural lemma.

## 4. Conclusion and scope

The suppressed counterexample H satisfies all hypotheses of the structural lemma by Sections 1–2. Contradiction.

The factor-two threshold for arbitrary target sets in K5-minor-free graphs is thus reduced from girth eleven to girth nine. Neither an additive 2 rho_X-1 bound at girth nine nor factor two at girth eight is asserted: the paired reduction may exhaust all targets, and at girth eight a suppressed pentagon may have two O edges. The general optimum remains open. This is a new candidate companion requiring independent reviews, not an increment to the verified original count.

The structural lemma is an independently reusable result. Its novelty was not established comprehensively: scoped literature searches located the source question, earlier high-girth excluded-minor degeneracy (Barát, DOI 10.1016/j.disc.2024.114042), and related domination bounds, but no exact matching statement. The proof uses no computational inference.
