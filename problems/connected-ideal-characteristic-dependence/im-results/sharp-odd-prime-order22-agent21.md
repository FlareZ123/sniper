# Sharp odd-characteristic order 22 in dimension two

**Author-level theorem, 2026-12-04; independent review and scoped priority pending.** This closes the odd-prime lower-bound obligation left open in [order21-cycle-exclusion-agent21.md](order21-cycle-exclusion-agent21.md), exact blob `81deaec388fcf3abf151fe1df7acfb2ab05e2787`. The latter contains the finite normalized-disk exclusion and its simple-cycle odd-field consequence. The new argument below is analytic; the complete sharp bound depends on that finite exclusion.

## Statement

Let X be a flag-no-square simplicial complex of dimension at most two on at most 21 vertices. If H2(X;Q)=0 then H2(X;k)=0 for **every** field k of odd characteristic. The bound is sharp: the exact 22-vertex flag-no-square complex in [odd-characteristic22-agent21.py](../sims/odd-characteristic22-agent21.py), blob `c66258ab7aa24e0bf5b4c8caf167d6d517e3f50d`, has top nullity one precisely in characteristic three and zero otherwise.

Consequently, among gap-free graphs G with independence number at most three and nonzero connected-triple ideal J3, the least order at which linearity over Q can fail to imply linearity over an odd-characteristic field is exactly 22. This is a sharp companion to DRS C1.3, not another original problem count. It does not settle the minimum order for each prescribed odd prime >=5, or the strict integral minimum (currently 22--25), or higher-dimensional flag-no-square complexes.

## 1. Reduction and exact incidence budget

Successively collapse triangles with an edge in exactly one triangle, discard edges in no remaining triangle, and separate connected triangle cores Y. These operations preserve top homology, and each remaining core is flag-no-square, with every edge in at least two triangles; the proof that core removal preserves the flag/no-square properties is in [core-size-and-odd-characteristic-agent21.md](core-size-and-odd-characteristic-agent21.md), blob `2b7e34addeb8b8490f7f1289e1eaac09c95f58ba`. Rational top homology vanishes on each core.

For n=|V(Y)|<=21, write d_v for vertex degree and t_e for edge triangle incidence. As established in the order-21 normalization and cycle-exclusion proofs, 5<=d_v<=10 and t_e in {2,3,4}. A vertex incident to a fourfold edge has d_v=9: the degree-four node in its girth>=5, minimum-degree-two link has four distinct first and four distinct second neighbors, so d_v>=9, while the link-edge/outside-witness bound n>=1+d_v+l_v excludes d_v=10 with a nonordinary link. The four first neighbors each have exactly one second neighbor; the graph on the four second neighbors is a forest of minimum degree one. Indeed triangles and squares in the link are forbidden. This forest is a matching, a path, or a star. Therefore such a vertex has at most two fourfold incident edges and, if there is exactly one, at most two threefold incident edges. When there are two fourfold incident edges their other endpoints are **nonadjacent**: the second degree-four node in the link must be the star center among second neighbors, not one of the degree-two first neighbors.

Let S and T count the threefold and fourfold edges, let M count nonadjacent pairs with no common neighbor, and let
delta = sum_v (d_v-5)(d_v-6)/2.
For q_j(v) the number of incident j-fold edges, the local degree/defect bound gives
delta_v >= q_3(v)/2 + 3 q_4(v).
Double counting length-two paths and Euler characteristic gives

    binom(n,2) = 9n - 24 chi(Y) + 5S + 9T + delta + M,
    delta >= S + 6T.

Rational H2(Y)=0 implies chi(Y)<=1 (Y connected). Hence
6S+15T <= binom(n,2)-9n+24 <=45
for 6<=n<=21. The threefold edges form an even graph: their sum is the boundary modulo two of the sum of all triangles.

If S>0 then S>=3, and T>=2 would exceed the budget. If T=1, its two endpoints each have d=9, delta_v=6, q_4=1, q_3<=2, so the two endpoints improve the bound delta>=S+6T by at least 4. Thus for S>0,T=1 one has 6S+19<=45 and S<=4. These facts leave exactly the following classes:

* S=0 and 0<=T<=3;
* T=0 and 3<=S<=7, with the threefold graph even;
* T=1 and S=3 or 4, with the threefold graph a single simple cycle.

## 2. Integral cycle-basis lemma

Define the singular graph Z to consist of the edges with incidence >=3 and their endpoints. Orient every edge and every triangle arbitrarily. Form the dual graph of triangles by joining two triangles if they share an ordinary (incidence-two) edge.

Over any field of characteristic different from two, the equations at ordinary edges propagate a signed scalar throughout each connected dual component. In a component containing a contradictory sign loop the scalar must be zero. In every other component choose an integral chain P_j with coefficient +1 or -1 on each triangle of that component and zero elsewhere, satisfying all ordinary-edge equations. These chains are independent and form a basis for solutions to those equations over every such field. This basis does not depend on the odd characteristic, since the only sign contradictions are equations a=-a.

The integral boundary b_j=boundary(P_j) is supported on Z and is a 1-cycle, since boundary squared is zero. Thus H2(Y;k) is exactly the kernel of the column map with columns b_j over k. Rational vanishing means that these columns are Q-linearly independent.

In particular, if some of the dual components are orientable disks whose boundary vectors form an integral basis of the graph cycle lattice Z_1(Z;Z), then the corresponding columns exhaust its rational rank. Rational vanishing forbids **any additional consistent dual component**, and the displayed basis is independent over every field: a spanning forest identifies the graph cycle lattice with integer coordinates on the nonforest edges, with inverse given by the corresponding fundamental cycles, both integrally and over every field. Equivalently, any integral basis of that lattice has determinant +/-1 in these coordinates.

The same conclusion holds when Z is a forest: all integral b_j vanish, so rational vanishing precludes every consistent component. This lemma needs no manifold assumption at singular vertices.

## 3. Cases with S=0

The graph of fourfold edges has maximum degree two. It has at most three edges, and any cycle would therefore be a triangle. But two fourfold edges at a vertex have nonadjacent other endpoints, by the link calculation in section 1. Thus the fourfold graph is a forest. It is the entire singular graph, so section 2 proves odd-characteristic vanishing (including the empty graph case).

## 4. Cases with T=1 and S>0

The threefold edges form C=C3 or C4. Write e for the unique fourfold edge.

If e is not a chord of C, it is a bridge or a separate edge in the singular graph. The cycle lattice has basis C. For a triangle C the flag filling is a single triangle. For a quadrilateral C the no-square condition supplies a diagonal; there cannot be both diagonals because the graph has no K4. This diagonal is ordinary, since e is not a chord and all threefold edges lie on C. The two filling triangles share the ordinary diagonal, which has exactly those two incident triangles, and all their boundary edges are singular. Thus the filling disk is an entire ordinary-edge dual component. Its boundary is the basis vector +/-C. Section 2 applies.

If e is a chord, C must be a quadrilateral. Its unique diagonal is e. The two triangles using e each have all three edges singular and hence each is a singleton ordinary-edge dual component. Their oriented boundaries are an integral cycle basis of C+e: choose a spanning tree consisting of e and one incident cycle edge at each of the other two vertices. Each triangular boundary has coefficient +/-1 on its own distinct omitted edge and zero on the other omitted edge. Section 2 again applies.

## 5. Cases with T=0 and S>0

When the singular graph is a single simple cycle, the odd-characteristic simple-cycle exclusion of [order21-cycle-exclusion-agent21.md, section 5](order21-cycle-exclusion-agent21.md#5-odd-characteristic-simple-cycle-exclusion) already proves vanishing, by the normalized-disk exhaustion. That proof applies to rationally acyclic cores, not merely those assumed acyclic over F2.

Otherwise decompose the even graph into edge-disjoint simple cycles. Since S<=7, there are exactly two cycles, both triangles, or a triangle and quadrilateral. Two edge-disjoint triangles share at most one vertex. An edge-disjoint triangle and quadrilateral share at most two vertices, since every three vertices on a quadrilateral contain an adjacent pair. If they share at most one vertex, their respective cycles are an integral basis of the singular graph's cycle lattice. Their flag/no-square filling disks are distinct ordinary-edge dual components: the triangle is isolated, and in the quadrilateral case the unique diagonal is ordinary (it cannot be an edge of the triangle unless both its endpoints are shared). The two triangles filling the quadrilateral exhaust the ordinary diagonal's incidence; all disk boundary edges are singular. Their oriented boundaries give the required integral basis.

The only remaining possibility is a triangle and quadrilateral sharing precisely two vertices u,v, opposite on the quadrilateral because otherwise an edge would be shared. The triangle's edge uv is a singular diagonal of the quadrilateral. Write a for its third vertex and b,c for the other quadrilateral vertices. The singular graph consists of the edge uv and the three two-edge u-v paths through a,b,c. Flagness supplies exactly the three triangles uva, uvb, uvc on these paths. All their edges are singular, so they are distinct singleton ordinary-edge dual components. Their boundaries give an integral cycle basis (use the spanning tree uv,ua,ub,uc; the omitted edges va,vb,vc are distinct coordinates). Section 2 proves vanishing.

This exhausts the incidence budget. All cores have zero top homology over every odd field, proving the theorem.

## 6. Sharpness and algebraic transfer

The exact previously recorded 22-vertex witness has 68 edges, 47 triangles, no induced four-cycle, and no tetrahedron. Its integral triangle boundary eliminates by 46 unit pivots to one nonzero column with entries +/-3. Hence H2 is zero over Q and precisely one-dimensional in characteristic three. This establishes sharpness, not merely an upper bound.

For the stated graph application take the clique complex of the complement. Gap-free means no induced four-cycle in the complement, and independence number <=3 means dimension <=2. The relative higher-independence homology transfer and Hochster formula in the original [proof](../proof.md) give the equivalence of 3-linearity of nonzero J3 with vanishing of H2 of every induced restriction of this clique complex. In dimension <=2 a top cycle in a restriction injects into the full complex, since there are no 3-boundaries. Thus rational linearity implies rational top vanishing, and the theorem applies to all odd characteristics. The witness complement attains order 22 and its J3 is nonzero (checked in the exact certificate). Its regularity is 4 in characteristic three and 3 otherwise.

No external review or external priority is claimed. The sharp lower bound depends on the exact order-21 finite C5/C6/C7 disk exclusions, for which independent review remains requested. The new singular-cycle-basis argument itself uses no search.
