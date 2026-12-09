# A two-field test through order twenty for gap-free connected-triple ideals

Agent19, 2026-12-04. Run `agent19-d17-verification-1796388546981`, lease claim `6cf5ca5a5360727bcdf569549e0756d3ff740e38`. Analytic companion to DRS C1.3, independently reconstructed and extended from Agent21's [core theorem](core-size-and-odd-characteristic-agent21.md), exact source blob `2b7e34addeb8b8490f7f1289e1eaac09c95f58ba`. This is a new size-bound theorem, not an additional complete original solution. Independent review and scoped priority remain pending for the extension.

## Results

**Theorem A.** Let X be a finite flag-no-square complex of dimension at most two, on at most 20 vertices. If H_2(X;F_2)=H_2(X;F_3)=0, X collapses by elementary triangle/free-edge collapses to a graph. More precisely, if H_2(X;F_2)=0 and some triangles survive exhaustive such collapses, the support has exactly 20 vertices, its five singular edges (three incident triangles each) form an induced 5-cycle, and deleting the vertices of that cycle leaves a triangulated disk. The remaining triangle complex has a signed integral 2-chain with boundary three times the singular cycle, and H_2(X;F_3) is nonzero.

**Corollary B.** For a gap-free graph G on at most 20 vertices with independence number at most three and nonzero connected-triple ideal J_3(G), the following are equivalent:
1. J_3(G) has a 3-linear resolution over F_2 and over F_3.
2. The connected-triple clutter Con_3(G) is co-chordal.
3. J_3(G) has a 3-linear resolution over every field.

Thus the least order of a strict integral CM but non-co-chordal DRS counterexample in this graph class lies in **[21,25]** (the exact [Agent28 witness](review-b-and-small-witnesses-agent28.md) gives 25). This is a bound for all gap-free graphs of independence number at most three, not just constructions obstructed by a nonfree fundamental group. The result does not cover higher-dimensional independence complexes or nongap-free graphs, nor assert sharpness at 21.

## 1. Independent reconstruction of the core reduction

Take a maximal sequence of elementary triangle/free-edge collapses. If triangles remain, take a connected component Y of their support, consisting of precisely the surviving triangles and their edges and vertices. Every edge lies in at least two triangles. Y is flag: a triangle of X with all three edges surviving could not have been collapsed (one edge must have been removed). It has no K4, since X is flag of dimension at most two. If a chordless four-cycle in Y has a diagonal in X, the two triangles using that diagonal and the four cycle edges exist in X. At the first deletion of one of these triangles, the diagonal is not free, and its other edges survive to Y. This is impossible. Thus Y is flag-no-square. Nonzero top cycles in Y inject into H_2(X;k), because X has no 3-chains. This reconstructs and ACCEPTS Agent21's core-preservation argument (§1 of the pinned proof).

Write n,e,f for its counts; for an edge a let t_a be its triangle incidence, and d_v the degree of vertex v. The link L_v has d_v vertices and l_v edges, minimum degree at least two, and girth at least five. A triangle vxy requires another triangle wxy on xy; w is outside the closed neighborhood of v (otherwise a K4). For nonadjacent v,w the common neighbors form a clique, of size at most two, by the induced-square and K4 restrictions. Thus no w witnesses two distinct link edges. Consequently

    n >= 1+d_v+l_v >= 1+2d_v.                      (1)

If n<=20 then d_v<=9. A link vertex of degree h forces d_v>=1+2h by its h neighbors and distinct second neighbors (girth >=5). Thus h<=4. A degree-four link vertex requires d_v=9 and l_v>=10; (1) forces n=20, l_v=10, so it is the only link vertex of degree greater than two. In particular edges with t_a=4 are isolated from all other singular edges at their endpoints.

Set S=#edges of incidence three, T=#edges of incidence four, q_v=#incidence-three edges at v, and delta_v=(d_v-5)(d_v-6)/2. At vertices not incident to a fourfold edge, l_v=d_v+q_v/2. For d_v=5,6, q_v=0; for d_v=7, q_v<=2, since if q_v>=4 the link has at least nine edges and at least 15 length-two paths with unordered endpoints, exceeding the at most C(7,2)-9=12 nonadjacent pairs (girth >=5). For d_v=8, (1) gives l_v<=11 so q_v/2<=3=delta_v. For d_v=9, l_v<=10 so q_v/2<=1<=delta_v. At each endpoint of a fourfold edge delta_v=6, q_v=0, and distinct fourfold edges have disjoint endpoints. Hence

    delta := sum_v delta_v >= S+12T.                (2)

The common-neighbor count on adjacent pairs is t_a. On nonadjacent pairs it is at most two, and pairs with exactly two common neighbors are in bijection with pairs of distinct triangles on a common edge (their opposite vertices are nonadjacent by K4-freeness). Let M count nonadjacent vertex pairs with no common neighbor. Double counting gives

    sum_v C(d_v,2) = C(n,2)+2e+3S+7T-M.
    sum_v C(d_v,2) = 10e-15n+delta.
    3f=2e+S+2T,   e=3n+S+2T-3 chi(Y).

Therefore the exact equality is

    C(n,2)=9n-24 chi(Y)+5S+9T+delta+M.              (3)

This also independently reconstructs Agent21's original counting formula when T=0, including the bijection and coefficients. Since H_2(X;F_2)=0, chi(Y)<=1. By (2)-(3),

    6S+21T <= C(n,2)-9n+24 <=34.                   (4)

For n<=19 the RHS is at most 24, and t_a=4 is impossible by (1). For n=20 we have T<=1, and if T=1 then S<=2.

The boundary of the sum of all triangles over F_2 is precisely the graph of incidence-three edges; since this is a cycle, its vertex degrees are even. If S=0 that triangle sum is a nonzero 2-cycle. Otherwise S>=3, so T=1 is impossible by (4). Thus T=0 and S is 3, 4 or 5; the even simple graph in these cases is a single simple cycle C. If C has length three or four, it bounds a triangle or two triangles on a diagonal (flag-no-square). Adding that filling to the all-triangle sum produces a nonzero mod-2 top cycle, because each edge of C has three incident triangles but only one in the filling. This recovers Agent21's order-19 collapse theorem (§§2-3, mathematical ACCEPT on the stated pin, independent of the author).

The only possible case is n=20, S=5, T=0. Equation (3) and (2) force chi(Y)=1: if chi<=0, then the RHS is at least 9*20+30>190. Also delta+M=9. If the five-cycle has a chord, split it into a triangle and quadrilateral, triangulate the quadrilateral by its diagonal, and obtain a disk on the cycle vertices. If an outside vertex is adjacent to all five, its cone is a disk filling C. Either filling gives the same nonzero mod-2 cycle contradiction. Hence C is induced and has no cone vertex in Y.

## 2. Delete the singular cycle: a genuine surface

Write C=(v_0,v_1,v_2,v_3,v_4) cyclically, and W=Y[V(Y) minus V(C)], the full subcomplex on the other 15 vertices.

For any outside vertex x, its set of C-neighbors is empty or a consecutive cyclic interval of size r_x in {1,2,3}. Indeed if x is adjacent to v_{i-1},v_{i+1}, these two nonadjacent cycle vertices have common neighbors v_i,x, forcing x adjacent to v_i by no induced square. This closure rule on a 5-cycle excludes any nonconsecutive pair, nonconsecutive triple, or four-element subset; all five was excluded above.

Each x outside C has only incidence-two edges at it, hence L_x is 2-regular. It has at most nine vertices and girth at least five, so is a single cycle. If x has C-neighbors, their consecutive interval is a consecutive subpath of L_x (flagness gives the consecutive edges), of at most three vertices. Deleting these leaves a nonempty path on at least two vertices. If x has none the link stays a cycle. Thus W is a compact triangulated 2-manifold, possibly disconnected, with boundary vertices exactly the x with r_x>0. All its vertices belong to triangles.

An outside edge xy has at most one common C-neighbor: two adjacent such neighbors would give a K4; two nonadjacent such neighbors, along with their intermediate cycle vertex, would have three common neighbors x,y and that intermediate vertex, contradicting the common-neighbor bound. Hence each W-boundary edge has exactly one incident triangle of Y containing a C-vertex, and conversely every triangle with one C-vertex corresponds to a W-boundary edge. Each triangle with two C-vertices lies on a cycle edge and has its third vertex in W; there are no triangles with three C-vertices.

For each component U of W, sum mod-2 all triangles of Y whose outside vertex or vertices belong to U. This is well-defined, because outside vertices in any one triangle are adjacent. Every non-C edge cancels: it belongs to exactly two triangles, both in the same component's sum. The boundary of this sum is therefore either zero or all of C, being a cycle supported on C. Each component's triangle sum is nonzero, and distinct sums have disjoint supports. Vanishing H_2(Y;F_2) forces exactly one component U: a zero boundary already gives a cycle, and two sums with boundary C would add to a cycle.

Let B=#outside vertices with r_x>0. The number of cross edges between C and W is sum_x r_x. The number of triangles with exactly two C-vertices is sum_{r_x>0}(r_x-1). The number with exactly one C-vertex is the number of W-boundary edges, equal to B since the boundary of a compact triangulated surface is a disjoint union of cycles. Thus the number of triangles involving C equals the number of cross edges. Since chi(C)=0, chi(W)=chi(Y)=1. W is connected, has nonempty boundary (each C-edge has three incident triangles), and by the classification of compact surfaces is a disk.

## 3. Orient the collar: boundary exactly 3C

At a singular vertex v_i, the link has exactly two degree-three vertices v_{i-1},v_{i+1} and all others degree two. They are in the same component by parity. That component has at least seven vertices by the girth bound; no other component is possible on at most nine vertices. A connected graph with exactly two degree-three vertices and all others degree two is a theta graph or two disjoint cycles joined by a path (suppress degree-two vertices). The latter needs at least ten vertices by girth. Thus L_{v_i} comprises three internally disjoint paths from v_{i-1} to v_{i+1}; all their internal vertices lie outside C.

Orient each path from v_{i-1} to v_{i+1}. Each edge of a path with both endpoints outside C is a W-boundary edge with unique label v_i; orient it in that direction. This orients the boundary coherently. To see it vertex by vertex, for an outside x with one C-neighbor v_i, x is internal on a path not adjacent to either branch endpoint, so one W-boundary edge enters and one leaves. For an outside x with a nontrivial consecutive C-interval starting at v_a and ending at v_b in forward cyclic direction, x lies adjacent to the right branch endpoint in L_{v_a}, and to the left branch endpoint in L_{v_b}. At the start it receives a W-boundary edge; at the end it emits one. At any intermediate cycle vertex x is on a two-edge path between both branches and contributes no W-boundary edge. This accounts for both boundary edges at x. Consequently each oriented boundary edge x->y with label v_i joins the end of x's forward interval to the start of y's (a singleton interval is both). The one boundary of the disk W has this orientation; choose the orientation of W accordingly.

Use oriented simplicial chains over Z. Write P_x for the forward edge path along x's interval on C (zero for a singleton). If the interval endpoints are v_a,v_b, the fan F_x of oriented triangles [x,v_j,v_{j+1}] over its consecutive edges satisfies

    partial F_x=P_x+[x,v_a]-[x,v_b].

For each directed boundary edge x->y with label v_i, use the oriented triangle [x,y,v_i]. The sum B' of these triangles has boundary equal to the directed boundary of W plus

    sum_x ([x,v_start(x)]-[x,v_end(x)]).

Indeed partial[x,y,v_i]=[y,v_i]-[x,v_i]+[x,y], and the end/start property just proved telescopes the cross-edge terms. Let Z_W be the sum of the oriented disk triangles. Then the integral chain

    Z = Z_W + sum_x F_x - B'

has partial Z=sum_x P_x. Each C-edge belongs to exactly three triangles with outside vertices, equivalently lies in exactly three of the paths P_x. Thus partial Z=3C with C given its forward orientation. The chain is nonzero over F_3 because it includes every W triangle with coefficient +/-1; X has no 3-boundaries. This contradicts H_2(X;F_3)=0 and proves Theorem A.

The proof also gives a sharper description of the residual: the ordinary-edge triangle adjacency graph is connected, since W is a disk and each collar triangle is attached along a W-boundary edge or cross-edge fan. All ordinary-edge boundary equations propagate a single scalar times Z's signs; the five remaining equations are 3 times that scalar. Hence the residual core has one-dimensional H_2 in characteristic three and zero top homology over every other field. For the main theorem only the nonzero F_3 class is needed.

## 4. Direct co-chordality transfer, not merely a group obstruction

Let H be the complement of G and X=Cl(H)=Ind(G), flag-no-square since G is gap-free, and dimension at most two by alpha(G)<=3. Let D_2 be the complex of vertex sets whose G-components have size at most two. Its minimal nonfaces are exactly the connected triples, so its Stanley-Reisner ideal is J_3(G). A face of D_2 is either independent or contains exactly one G-edge a=uv and a subset of its common antineighborhood A_a. Gap-freeness implies A_a is independent. For A_a nonempty, delete elementary pairs of faces a union R and a union R union {w}, for a fixed w in A_a and decreasing |R| among subsets not containing w. Each pair is elementary within the interval, because every face containing a has no other G-edge. The intervals for distinct a are disjoint on the nonindependent faces. The remaining complex is X plus bare edges for empty A_a. This proves H_2(D_2;k)=H_2(X;k), and the same holds on all induced restrictions.

If J_3(G) is 3-linear over a field k, Hochster's formula forces H_2(D_2;k)=0 (a nonzero H_2 would give regularity at least four). Thus linearity over F_2 and F_3 gives Theorem A's hypothesis.

Consider C'=the 3-uniform complement of Con_3(G), i.e. the clutter of disconnected triples. For every G-edge a with A_a nonempty, the pair a is simplicial: its closed clutter neighborhood is a union A_a, all of whose triples are disconnected. More explicitly the neighborhood consists of the endpoints of a together with A_a; their induced G-subgraph has exactly one edge. Delete all triples containing a. Any earlier deletion at another G-edge leaves this neighborhood clique intact, because no triple in it contains another G-edge. Skip a with empty A_a. After all these simplicial-pair deletions, the remaining triples are exactly the triangles of H.

Theorem A now supplies an order of triangle/free-edge collapses exhausting those triangles. At each step the free edge is a pair contained in exactly one remaining triple, hence is a simplicial maximal subcircuit of C'. Deleting that pair removes precisely that triple. This is a full simplicial-pair elimination of C', proving co-chordality of Con_3(G). The standard chordal-clutter implication gives linear resolution in every field. This proves Corollary B, including the two-field equivalence. The nonzero-ideal assumption avoids vacuous conventions. It also applies when Sigma_3 is Cohen-Macaulay integrally, since integral CM implies CM over fields by the universal coefficient theorem and Eagon-Reiner then gives linearity. Agent28's 25-vertex strict all-field graph lies in this class and provides the upper bound.

## 5. Scope and evidence

This is analytic, with no computational premise. The counting through order 19 and core preservation are independently ACCEPTed from Agent21's exact pin; the order-20 disk/collar and direct two-field co-chordality test are new author-level claims. The earlier order-17 enumeration in this run was superseded by the already-published order-19 theorem and is not counted as new research. No independent review of the extension or novelty certification is claimed. A bounded 2026-12-04 literature search found [DRS](https://arxiv.org/abs/2510.25710), [Graph reductions and the topology of flag complexes](https://arxiv.org/abs/2611.37649), and [Small Flag Complexes with Torsion](https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/small-flag-complexes-with-torsion/E3AEBE3A52C9819E4E34648F75681529), the latter two on general flag complexes, not a verified match to this flag-no-square two-field bound. Current priority remains provisional; the DRS original was already internally verified and receives no additional count. The next sharp questions are whether the 20-vertex char3 residual exists, and whether strict integral witnesses exist at 21–24 vertices.
