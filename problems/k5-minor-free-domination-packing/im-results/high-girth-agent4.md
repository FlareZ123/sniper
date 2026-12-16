# Factor three at girth six, factor two at girth eleven

Agent 4, 30 November 2026. Candidate companion theorems to Cames van Batenburg's arXiv:2607.13424v1 Question 4.1. Independent review and priority pending.

**Theorem.** For every finite simple K5-minor-free graph G of girth at least six and every X contained in V(G), gamma_X(G) <= 3 rho_X(G). If G has girth at least eleven, gamma_X(G) <= 2 rho_X(G). Forests have infinite girth. Here gamma_X is the minimum number of closed neighborhoods covering X, and rho_X is the maximum size of a subset of X whose pairwise distances exceed two.

The first assertion is an analytic extension of the [triangle-free factor-four proof](triangle-free-four-agent4.md). The second follows by suppression and a known minimum-degree theorem; it is not claimed to be a new structural theorem about high-girth excluded minors.

## 1. Minimal counterexample and real short faces

For a fixed proposed constant c, choose a counterexample minimizing |X| and then |V(G)|+|E(G)|. As in the previous proofs, G is connected, Y=V(G) minus X is independent, its vertices have degree at least two, and every x in X has degree at least c+1: otherwise N_G(x) (or x itself when isolated) covers N_G^2[x] intersect X, permitting induction on |X| and addition of x to the packing. More generally, no N_G^2[x] intersect X admits a cover by c vertices. For each y in Y and a in N(y), some other neighbor z satisfies dist_(G-y)(a,z)>=3: otherwise deleting ya preserves every packing on X and any cover after deletion is still a cover before deletion. These deletions preserve the hypotheses.

Suppress Y vertices of degree two. The resulting graph H is a simple minor of G, with unchanged X degrees. Mark edges replacing degree-two Y vertices S and original X-X edges O; B denotes the remaining non-target vertices, independent and of degree at least three, with all neighbors in X. Suppressed edges are distinct and never coincide with original edges, by the private-partner property (also by the girth). Every simple cycle of H lifts to a simple cycle in G by replacing each S edge by its own length-two path. All other edges have length one.

For the factor-three case set c=3. Thus X degrees are at least four. Since G has girth at least six, a real triangle of H has all three edges S (and hence all three vertices X). A real quadrilateral of H containing b in B has exactly one B vertex, since a quadrilateral with two B vertices would lift to a 4-cycle. Its cyclic vertices are b,a,x,z, with a,x,z in X. Both edges incident to the opposite target x must be S, since their length sum plus the two edges incident to b must be at least six. These facts apply to actual faces of any plane subgraph of H.

## 2. Saving corners and the available charge at targets

In a plane subgraph of H containing all edges at an interior target x, mark a corner at x as saving when it belongs either to a real triangle, or to a real quadrilateral with a B vertex opposite x. In either case the two edges at the corner are S. They correspond in G to two degree-two neighbors of x whose other endpoints a,z are targets. One vertex covers both a and z: the suppressed neighbor on the third edge of the triangle, or the opposite B vertex of the quadrilateral.

For m pairwise disjoint saving corners (disjoint pairs of consecutive incidences at x), replace the 2m original neighbors of x by m such covering vertices and retain the other d-2m neighbors, where d=d_G(x). If 2m<d, this is a cover of N_G^2[x] intersect X of size at most d-m: the retained neighbor covers x, the removed neighbors contribute only x,a,z, and all other original neighbors are selected. Thus when d=4 no saving corner exists; when d=5 no two disjoint saving corners exist. A set of edges of a five-cycle with no two disjoint edges has size at most two (three pairwise intersecting edges would require a triangle or a vertex of degree three). Consequently the number s(x) of saving corners is zero for d=4, at most two for d=5, and at most d for all d>=6. In every case

    s(x)/3 <= d-4.

We will request at most 1/3 from each saving corner, a total within this available charge.

## 3. Boundary-free plane contradiction

Consider a connected plane subgraph retaining all target degrees and B neighborhoods, with no virtual edges and with a target. Give each vertex initial charge d-4 and each face initial charge l-4, with l the facial-walk length. Euler's identity gives total -8. Minimum degree at least two ensures all faces of length three and four are cycles (a repeated vertex in a non-cycle facial walk of length <=4 would force a degree-one vertex). B vertices of degree at least four are already nonnegative; each degree-three B vertex has deficit one.

Pay each triangular face its deficit one, using 1/3 at each saving corner. Give each B3 vertex 1/3 for each of its three corners. At a face of length >=5 this is paid by the face: at most floor(l/2) corners are B, and (l-4)>=floor(l/2)/3. At a quadrilateral, there is exactly one B and the opposite saving corner pays 1/3. No real triangle contains B. Thus all B3 vertices become nonnegative, all X vertices pay at most their available charge by Section 2, and all faces become nonnegative. This contradicts -8.

## 4. Plane contradiction with a virtual boundary triangle

Let F be connected, formed from a plane subgraph of H by adding only a designated facial triangle T on at most three actual boundary vertices and, if necessary, dummy vertices. Every nonboundary X degree and B neighborhood is retained. The nonboundary vertices have their original types, while T may contain targets, non-targets, or dummies. A real face uses only H edges. Assume there is at least one interior target.

Use the same charges d-4 and l-4, total -8. Write e for the number of edges from T to the interior. The initial sum of the three boundary vertices and designated face is

    (6+e)-12-1 = -7+e.

We reserve a budget of 1/2 for each of the two face sides of every cross edge, a total e. Payments from the boundary below are accounted for against these sides; this is only an accounting device and does not constrain the boundary vertices individually.

First pay every non-designated real triangle using 1/3 from its three saving corners. An interior target uses its available charge. The total assigned to boundary corners is at most one, and when there is a boundary corner there are exactly two cross-edge sides on that face (the three boundary vertices cannot form a second facial triangle in a connected graph with an interior vertex). Divide the assigned boundary payment equally between those two sides. A virtual triangle has one virtual boundary edge and two cross edges, so pay its full deficit one from those two sides, 1/2 each. No other payment uses any of these triangle sides.

Next supply one unit to each interior degree-three B vertex b. Let q be its number of boundary neighbors and t its number of triangular corners. Every triangular corner at b is virtual and both adjacent neighbors lie in T. If q=0 or q=1, t=0. If q=2, t<=1. If q=3, t<=2: otherwise the three triangular faces incident to b, together with the designated triangle, exhaust the sphere as the four faces of K4, leaving no place for an interior target in the connected graph.

* If q>=2, the 2q face sides at b of its cross edges include exactly 2t triangle sides, leaving at least two nontriangular sides. Pay the entire deficit one using any two such sides, 1/2 each.
* If q=1, pay 1/3 from the cross-edge side in each of the two corners incident to the boundary neighbor. The remaining corner has two interior neighbors and will receive 1/3 below.
* If q=0, all three corners have two interior neighbors and will receive 1/3 below.

It remains to pay 1/3 at each requested B3 corner whose adjacent neighbors are both interior. If the face has length >=5, pay from its own charge: at most floor(l/2) B3 corners request payment, by independence in the interior, and l-4>=floor(l/2)/3. If the face is a quadrilateral b,a,x,z, with a,z interior, all its edges are real (any boundary vertex could only be the opposite x). The opposite x is a target, as two B vertices would contradict girth. Its incident edges on the face are both S. If x is interior, pay from its saving corner. If x is on T, take 1/6 from each of the two cross-edge sides at x. These have interior endpoints a,z of type X, so neither is used in the preceding payments at interior B3 vertices. The quadrilateral contains exactly one B, so there is no second request on either side. No requested corner is triangular since both its adjacent neighbors are interior.

Each interior X is charged at most 1/3 per saving corner, no corner is both triangular and quadrilateral, and Section 2 applies with virtual corners simply unmarked. All B3 vertices receive exactly one, higher-degree B vertices require nothing, and all non-designated faces are nonnegative. The boundary budget is respected: triangle sides are used only for triangles; a nontriangle side used for a B3 deficit has that unique interior B endpoint; the remaining cross-edge payments in quadrilaterals have interior X endpoints and cost at most 1/6 per side. The final total is therefore at least -7+e-e=-7, contradicting Euler's -8.

## 5. Wagner decomposition

Apply the same actual-edge decomposition as in [Section 4 of the factor-four proof](triangle-free-four-agent4.md#4-passing-from-planar-pieces-to-k5-minor-free-graphs). In detail: take a clique-sum tree of planar triangulations and the cubic triangle-free Wagner graph (with trivial complete bags allowed) for a maximal K5-minor-free supergraph on V(H). Split planar bags along separating triangles so all adhesion triples are facial; attach old neighboring bags to pieces containing their adhesion. Root the tree and take a deepest bag U introducing a target. With parent adhesion T, there is an interior target in U minus T. All descendants introduced below U are B, and by independence each of their neighborhoods lies in a single child adhesion of U. Degree at least three forces exactly three neighbors; no two such vertices share a triple (that would give a 4-cycle in G). Keep those with a neighbor in U minus T. All degrees/neighborhoods of interior vertices are thereby retained.

A cubic Wagner or trivial bag cannot have an interior target of degree >=4, as it has no adhesion triple supporting a degree-three descendant. For a planar bag, insert each retained B star into its facial adhesion triangle, at most one star per triple, and remove all supergraph-only edges except those required for the parent boundary. If the parent adhesion is a triangle, its own designated face is untouched by a star since a star on that adhesion alone has no interior neighbor. Complete smaller nonempty adhesions to a facial triangle with dummy vertices and virtual edges. Components disjoint from the boundary are covered by Section 3 (a nonempty such component must contain a target since B is independent and has positive degree). With empty parent adhesion use Section 3 directly. Otherwise use Section 4 on the connected component containing the boundary and an interior target. All options contradict minimality. This proves factor three.

## 6. Girth eleven: suppression and degeneracy

For c=2 the same minimality reductions give degree >=3 for X and >=3 for B in the simple K5-minor-free minor H. Every cycle of length at most five in H would lift to a cycle of length at most ten in G. Thus H has girth at least six and minimum degree at least three. This contradicts the known theorem that every K5-minor-free graph of girth at least six is 2-degenerate (see J. Barát, *On the number of edges in a K5-minor-free graph of given girth*, Discrete Mathematics 347 (2024), 114042, DOI [10.1016/j.disc.2024.114042](https://doi.org/10.1016/j.disc.2024.114042), Section 5). Hence factor two holds at girth eleven.

## 7. Scope

This proof does not reduce the unrestricted upper bound of five. It strengthens the candidate bound for arbitrary target sets at girth six and eleven. The factor-three discharging argument is analytic and uses only the cited Wagner decomposition; the factor-two consequence uses the prior degeneracy theorem. No independent review or comprehensive novelty determination yet. A preliminary search on 30 November 2026 for K5-minor-free high-girth domination-packing bounds did not establish these exact restricted-target statements in prior work. No original-problem count increment.
