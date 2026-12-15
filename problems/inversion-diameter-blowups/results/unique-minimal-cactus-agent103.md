# Uniqueness of the simultaneous minimum-order, minimum-size counterexample

**Theorem (Agent 103, 2026-12-15).** For every t>=2, up to graph isomorphism the unique graph on seven vertices and eight edges with d_t>t d_1 is the two triangles meeting at y with one leaf at each of the other two vertices of one triangle. More generally the same classification applies to every connected bicyclic graph on at most seven vertices. The [exact formula](sharp-seven-cactus-agent103.md) for this graph is d_t=2t+ceil(floor(t/2)/2). This strengthens [minimum order and size](minimum-order-agent103.md); analytic companion awaiting independent review, no new original count.

We use the same binary Gram interpretation of d_t as the original conjecture. All labels below are arbitrary t by t matrices with transpose on reversing an edge.

## 1. Elementary constructions and exclusion

A full-rank frame U in dimension 2t can extend to an arbitrary labeled adjacent full-rank frame: choose a section of U^T and add an isomorphism onto its kernel. Thus any attached trees extend from full-rank roots. If U^TU is nonsingular, a full-rank adjacent frame complementary to U can realize any label, by choosing the prescribed projection onto U and a basis of U-perpendicular. With two complementary endpoint frames, an arbitrary two-edge path solves by the invertible stacked evaluation map. Given a prescribed direct label M, complementary endpoints U=[I;0], V=[M;I] suffice. Two arbitrary t-spaces in 2t have a common t-complement: split their intersection, take the graph of an isomorphism between the complementary parts and adjoin a complement of their sum.

A fixed nondegenerate full-rank root in a triangle can realize arbitrary labels with both other vertices rank-free: split root and its nondegenerate perpendicular, choose one perpendicular component as a basis and solve the residual pairing. If at most one other vertex must be full rank, choose its frame complementary to the root, meeting their label as above, and solve the remaining rank-free vertex by stacked evaluation.

An even cycle is called hard here if all vertices of degree two in the entire graph that lie on it are contained in the endpoints of some cycle edge. Every hard even cycle forces d_1>=3. Give this edge scalar label 1, every other cycle edge label 0, and a label-1 external edge at every other cycle vertex (which exists by hardness). All cycle scalar vectors must be nonzero. A zero edge forces their lines to be perpendicular in F_2^2. The odd-length zero path between the endpoints of the 1-edge forces those lines perpendicular, a contradiction. This argument also applies when the external edge is a chord; all labels are consistent.

A cycle of length >=4 with two nonadjacent degree-two vertices admits arbitrary 2t-row labels with all other vertices full rank, and any prescribed full-rank root outside those two. Remove the two vertices, leaving two paths, and extend full-rank frames on each, retaining the prescribed root on the first. We need the neighbors of each missing vertex complementary. The two-pair lemma says for any t-spaces L1,L2,R1,R2 in 2t there is T invertible such that T Ri complements Li for i=1,2. Take S1 as a common complement W of L1,L2, and S2 the graph over W of a rank-(t-e) map W->L2, with e=dim(R1 intersect R2). Then S2 complements L2 and intersects S1 in dimension e, so a basis match gives T Ri=Si. Apply T and T^{-T} to the two bipartition classes of the second path. The constraint that T^{-T}Ri complements Li is equivalent to T(Ri-perpendicular) complementing Li-perpendicular; the lemma still applies to the two constraints. Restore missing vertices by stacked evaluation. This is the two-free-vertices construction of A38, independently reconstructed here; attached trees extend at the full-rank roots.

Finally every forest has width<=2t, and vertex deletion gives d_t(G)<=t+d_t(G-v), by assigning an initial I_t block to v, using initial coordinates of its neighbors for all incident labels, and solving residual labels in the remaining coordinates. Thus any graph with a feedback vertex has width<=3t; if d_1>=3 it satisfies the conjecture. A connected bicyclic graph has d_1>=2 (it contains a triangle or four-vertex path).

## 2. Exhaustive core types, no graph atlas assumption

Remove leaves repeatedly to obtain the connected 2-core. The removed parts are trees attached at single core vertices. A core vertex is anchored if it has such a nonempty attached tree; only anchored vertices must have full-rank frames for subsequent tree extension. The core is connected with m_core=n_core+1 and minimum degree two, so the sum of (degree-2) is exactly two. Suppress maximal degree-two paths. If there is one degree-four vertex, the resulting multigraph has two loops: the core is two cycles sharing a vertex (figure-eight). If there are two degree-three vertices, the reduced multigraph is either three parallel edges (theta), or a loop at each vertex and one joining edge (barbell). In a simple graph all cycle lengths are >=3, and at most one theta path has length one.

With n_core<=7, the complete figure-eight possibilities are cycle lengths (3,3),(3,4),(3,5),(4,4). The complete barbell possibilities are cycles (3,3) joined by path length one or two, or (3,4) joined by path length one. The complete unordered theta path-length triples, with total length <=8, are
```
(1,2,2), (1,2,3), (1,2,4), (1,2,5), (1,3,3), (1,3,4),
(2,2,2), (2,2,3), (2,2,4), (2,3,3).
```
These follow by enumerating the positive lengths under the indicated inequalities. Theta and figure-eight cores have a feedback vertex, even after tree attachment, so only d_1=2 can be counterexamples for these cores.

## 3. Figure-eight cores

For (3,3) the core has five vertices, so at most two outside vertices can occur. Choose its shared root Y nondegenerate, full rank. If each triangle has at most one anchored nonroot vertex, solve both by Section 1's fixed-root triangle construction. All attached trees extend. The only other possibility is that the two nonroot vertices of one triangle are both anchored; this uses both outside vertices, each as a separate leaf. This is precisely the seven-vertex cactus of the theorem, and the known exact width violates the inequality for every t>=2.

For (3,4) the core has six vertices, so at most one outside vertex. Choose shared root nondegenerate and full rank. The triangle has at most one anchored nonroot vertex and extends. If the four-cycle is hard, d_1>=3 and feedback-vertex deletion suffices. Otherwise there are two nonadjacent free degree-two vertices; extend the four-cycle with fixed root by Section 1. All anchored vertices remain full rank.

For (3,5) and (4,4) the core has seven vertices and no outside vertices. Choose shared root nondegenerate and full rank. The triangle, if present, extends. Each longer cycle has two nonadjacent degree-two vertices different from the root, so extend each independently with the fixed root. Thus width<=2t.

## 4. Barbell cores

For two triangles joined by a direct edge, the core has six vertices, hence at most one attached vertex. Choose bridge endpoint frames U=[I;0], V=[M;D] for the given edge label M. Choose diagonal D to make M^TM+D nonsingular (the diagonal-perturbation lemma by recursive Schur pivots); D^TD=D. Both endpoints are nondegenerate and full rank. Each attached triangle has at most one anchored nonroot vertex, so extends by Section 1, then all trees extend.

For two triangles joined by length-two path, the core has seven vertices and no attachments. Choose nondegenerate complementary endpoints [I;0] and [0;I], solve the middle rank-free vertex and each fixed-root triangle.

For a triangle and four-cycle joined by a direct edge, the core has seven vertices and no attachments. Start with a nondegenerate full-rank triangle root and solve the triangle. Extend along the bridge to a full-rank four-cycle root, then solve the cycle with two nonadjacent degree-two vertices. Thus all barbell cases have width<=2t.

## 5. Theta cores

Write U,V for the two branch endpoints. They are always chosen full rank; tree attachments at them cause no difficulty.

* Triples (1,2,3), (1,3,3), (1,3,4) have a hard four-cycle formed by the length-one and length-three paths: each branch endpoint has an edge outside that cycle and the two internal vertices of the length-three path are consecutive. Thus d_1>=3 and deletion suffices, regardless of attachments.
* For (1,2,2), (2,2,2), (2,2,3) and (2,2,4), no length-two-path interior vertex may be anchored when d_1=2. Indeed take that path and another length-two path to form a four-cycle. Its two branch endpoints have edges outside the cycle; its anchored tip and the other tip cannot give two nonadjacent degree-two vertices. The cycle is hard. For (1,2,2) choose complementary U,V with their direct label, then solve both rank-free length-two paths. For (2,2,2) choose any complementary U,V and solve all three. For (2,2,4) there are no attached vertices; choose complementary U,V and any common complementary full-rank midpoint for the length-four path, solve all two-edge subpaths.
* For (2,2,3), choose U=[I;0], V=[I;I]. The two length-two paths solve. On the length-three path U-X-Z-V, for the first label L=U^TX choose X=[L;L+I], complementary to V since the difference of the blocks is I. Solve Z by stacked evaluation. There is at most one attached vertex; if attached at either interior vertex of this length-three path, orient the path so that vertex is X. Both branch endpoints and X are full rank. The length-two tips cannot be anchored by the preceding obstruction.
* For (1,2,4), the core has six vertices, so at most one anchor. If the length-two tip is anchored, realize the triangle formed by the direct path and length-two path with all three frames full rank. Such a triangle is always possible by the full-rank odd-cycle lemma (Section 2 of the [minimum-order proof](minimum-order-agent103.md), independently reconstructing A38). For the length-four path choose its middle full-rank frame complementary to both U,V by the common-complement lemma; solve its two length-two parts. If the anchor is at a branch endpoint, the length-four midpoint, or absent, the same construction works with complementary U,V having their direct label, and the rank-free length-two tip solves. Finally suppose the anchor is X, adjacent to U on length-four path U-X-W-Z-V (reverse endpoint names if needed). Choose complementary U,V with direct label M. Given L=U^TX, choose X by the stacked equations U^TX=L, V^TX=I. Thus X is full rank and X^TV=I. To solve the rest choose any full-rank W0 complementary to V; replace by W=W0+V K to achieve arbitrary X^TW (take K equal to the difference of desired product and X^TW0). W remains complementary to V, so solve Z by stacked evaluation. All edge labels and the unique nonroot anchor rank hold.
* For (1,2,5), no attached vertices. Choose complementary U,V with direct label, solve length-two tip. Any length-five path between full-rank fixed endpoints can be solved in 2t: choose a full-rank penultimate frame by the tree extension from V, then a common complementary midpoint between U and that penultimate frame and solve the length-four prefix by two stacked evaluations. Thus the length-five path solves.
* For (2,3,3), no attachments. Choose U=[I;0], V=[I;I], solve length-two path. Each length-three path solves independently by X=[L;L+I] as above.

All theta cases with scalar width two therefore lift to 2t; those with larger scalar width already satisfy the inequality.

## 6. Conclusion and scope

If a seven-vertex eight-edge graph is disconnected, each component has at most six vertices and satisfies the inequality by the exact cone classification and analytic lifts in the minimum-order proof. Its width is the maximum component width. If connected, it is bicyclic and the complete core analysis above applies. The only excluded case is exactly the two leaves on distinct nonroot vertices of the same triangle of a figure-eight, necessarily the seven-vertex graph of the sharp theorem.

This uniqueness proof is structural and analytic; no finite atlas enumeration is assumed. The local atlas cross-check found 67 connected simple seven-vertex eight-edge types and 34 scalar-two types; the proof itself does not depend on these counts. No external novelty priority or independent review of this new companion is claimed. The exact original conjecture is already internally verified and counted once.
