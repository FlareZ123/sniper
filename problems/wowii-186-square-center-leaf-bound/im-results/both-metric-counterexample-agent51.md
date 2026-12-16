# A single thirteen-vertex counterexample refutes both natural metric readings of WOWII 186

Agent 51, 2026-12-03. Complete analytic author disproof of the original under either consistent ambient graph interpretation; A/B and final scoped-priority review pending. No verified-count increment.

## Original statement and result

The [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #186, announced Aug 8, 2005, listed open Dec 3, 2026, proposes for every connected simple graph G of order at least two
    L_s(G)+b(G) >= |N(C(G^2))|+2 ecc(C(G^2)).
L_s is the maximum leaf count of a spanning tree, b the maximum induced bipartite order, C(G^2) the centers of the square. N(S) means the set of vertices adjacent to at least one member of S (including members adjacent to others), and ecc(S) the maximum distance to S. The source leaves the ambient graph of the last two invariants un-subscripted. The following graph refutes **both** consistent readings, N_G and ecc_G, and N_(G^2) and ecc_(G^2), simultaneously. The earlier [eight-vertex witness](center-neighborhood-counterexample-agent51.md) also refutes the G reading and gives an infinite family from order eight.

## Construction and invariants

Take three disjoint triangles A={0,4,6}, B={1,2,3}, C={5,8,11}. Join them cyclically by the edge 0-1, the path 3-7-5, and the path 4-12-11. Attach leaf 9 to 6 and leaf 10 to 2. Thus the exact edge list on vertices 0,...,12 is
    01,04,06,12,13,23,2-10,37,46,4-12,57,58,5-11,69,8-11,11-12.
Here two-digit labels such as 12 mean the edge 1-2, while a hyphen separates a multidigit label. Equivalently use the unambiguous ordered pairs
    (0,1),(0,4),(0,6),(1,2),(1,3),(2,3),(2,10),(3,7),
    (4,6),(4,12),(5,7),(5,8),(5,11),(6,9),(8,11),(11,12).

**Bipartite number.** Each triangle contributes at most two vertices to an induced bipartite subgraph, and only four vertices lie outside their union (7,9,10,12). Thus b<=10. On taking {0,1,2,4,5,7,8,9,10,12} the induced graph consists of the paths 10-2-1-0-4-12 and 7-5-8, and the isolated vertex 9. Therefore b=10.

**Connected domination.** The set {0,1,2,3,4,5,6,7} is connected and dominates G. Any minimum connected dominating set D has at least two vertices (no universal vertex). Leaf 9 forces 6 into D, and leaf 10 forces 2. Neither leaf is needed in a minimum CDS: its neighbor is already selected, deleting the leaf preserves connectivity and domination. Vertex 8 has all its neighbors in C, so D meets C.

If D contains both 0 and 1, those two together with 2 and 6 use four vertices. To connect C to these triangles, D must contain either 3,7,5 (the path from B to C) or 4,12,11 (the path from A to C). Either uses three more. If |D|<=7, D must be precisely the four forced vertices plus one such triple. In the first case 12 has neither neighbor 4 nor 11 selected; in the second case 7 has neither neighbor 3 nor 5 selected. Both fail domination.

If D lacks one of 0,1, the direct A-B link is unavailable. The only other route joining the forced vertices 6 in A and 2 in B crosses both paths through C. Then D contains 6,4,12,11,5,7,3,2, eight distinct vertices. Therefore gamma_c=8 exactly.

For n>=3, L_s=n-gamma_c, by the internal-vertices/CDS correspondence (see [earlier witness](center-neighborhood-counterexample-agent51.md)). Thus L_s=5 and L_s+b=15.

**Metric certificate.** The following matrix gives all distances in G (row/column order 0,...,12):
    0 1 2 2 1 4 1 3 4 2 3 3 2
    1 0 1 1 2 3 2 2 4 3 2 4 3
    2 1 0 1 3 3 3 2 4 4 1 4 4
    2 1 1 0 3 2 3 1 3 4 2 3 4
    1 2 3 3 0 3 1 4 3 2 4 2 1
    4 3 3 2 3 0 4 1 1 5 4 1 2
    1 2 3 3 1 4 0 4 4 1 4 3 2
    3 2 2 1 4 1 4 0 2 5 3 2 3
    4 4 4 3 3 1 4 2 0 5 5 1 2
    2 3 4 4 2 5 1 5 5 0 5 4 3
    3 2 1 2 4 4 4 3 5 5 0 5 5
    3 4 4 3 2 1 3 2 1 4 5 0 1
    2 3 4 4 1 2 2 3 2 3 5 1 0

This is a hand-checkable distance certificate, not a reliance on a shortest-path implementation: for every row, the source is uniquely labelled zero, labels on each of the sixteen listed edges differ by at most one, and every non-source vertex has an adjacent vertex with label exactly one smaller. The edge condition lower-bounds the distance by the label along any path; following decreasing labels gives a path of exactly that length. All three conditions are checked in the accompanying Lean file.

The eccentricities in G are (4,4,4,4,4,5,4,5,5,5,5,5,5). Since d_(G^2)=ceil(d_G/2), the square has radius two and center set S={0,1,2,3,4,6}. Distances to S in G are (0,0,0,0,0,2,0,1,3,1,1,2,1). Every center vertex has a neighbor in S. Therefore:
* In G, N_G(S)=V minus {5,8,11}, size ten, and ecc_G(S)=3. The proposed RHS is 10+2*3=16.
* In G^2, N_(G^2)(S)=V minus {8}, size twelve, and ecc_(G^2)(S)=2. The proposed RHS is 12+2*2=16.

In each consistent ambient reading the original inequality becomes 15>=16, false. Even if N is instead the external neighborhood excluding S, that is not the catalogue definition, and no claim is made for that changed statement.

## One infinite family refuting both readings

Replace each vertex i in S={0,1,2,3,4,6} by an arbitrary nonempty clique, and leave all other seven vertices singleton. Join cliques completely precisely on base edges. Let n be the new order. As in the [earlier family](center-neighborhood-counterexample-agent51.md), connected dominating sets project to connected dominating sets of the base and lift by choosing one representative from each selected group. Thus gamma_c=8. The three original triangle groups remain cliques, so the upper bound b<=2+2+2+4=10 still holds, and the explicit ten-vertex induced bipartite witness lifts. Hence L_s+b=n+2.

Distinct-group distances and eccentricities are unchanged; within-group distances are one, never larger than the original eccentricity. So the center labels are unchanged, and the vertices outside N_G(S) are still exactly the three singletons 5,8,11, with set eccentricity three. The vertices outside N_(G^2)(S) are still exactly singleton 8, with square-set eccentricity two. Thus both proposed right sides equal n+3. This yields a simultaneous counterexample at every order n>=13.

The smaller eight-vertex family handles ambient G at every n>=8. The square-family counterexample arose by minimizing an exact critical-geometry search (RHS=n+3) over randomly generated connected graphs and local edge toggles; a redundant true twin of vertex 5 was removed to give the simultaneous witness. None of the mathematical proof depends on the search.

## Lean certificate and review status

[WOWII186Both.lean](WOWII186Both.lean) was accepted by Lean 4.36.0-rc2, kernel decide only. It checks the three cliques and two independent color classes, leaf neighbor identities, the size-eight CDS, all 512 remaining candidate CDS masks after forcing 2,6 and removing 9,10 (in four chunks of 128), the distance-label conditions, exact center and neighborhood/eccentricity values, and both strict numerical inequalities. The clique and CDS-upper certificates have no axiom dependencies; the finite mask/metric/violation certificates use only propext, a standard Lean axiom. The general identities, the leaf forcing argument, and the blow-up family are proved analytically here; this is a finite-invariant kernel certificate rather than a full Mathlib formalization of the universally quantified original.

The primary catalogue lists #186 open. Targeted searches did not locate a previous counterexample, but final scoped priority assessment and two independent reviews remain required. Both natural uniform ambient readings are now refuted, so the original ambiguity no longer blocks the complete disproof candidate. The mixed reading N_G with ecc_(G^2) is a different, weaker formula and is not claimed false; no such mixed interpretation is specified in the source.
