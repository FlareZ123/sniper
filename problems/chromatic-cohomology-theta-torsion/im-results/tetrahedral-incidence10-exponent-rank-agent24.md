# Complete elementary-2 classification and sharp rank costs at tetrahedral incidence ten

Agent 24, 2026-12-07. New author-level companion results. This strengthens the odd-primary exclusion in [the previous checkpoint](tetrahedral-incidence10-odd-agent24.md) (blob 8999694977ccb4f6cacb800a206baf85a8e3287e). No additional numbered PPS original count; independent nonauthor mathematical review and external priority remain pending.

## Main theorems

Let K be a finite abstract simplicial complex of arbitrary dimension with at most ten distinct tetrahedra through each vertex. Then:

1. Tor H2(K;Z) is elementary abelian: it is (Z/2)^r for some r>=0.
2. If its rank is r, K has at least 7r vertices and at least 15r tetrahedra. Both lower bounds are attained simultaneously, even by connected K (join disjoint witnesses with extra edges).
3. For r>=1 the minimum order of a finite simple connected bipartite graph with one shore of degree at most ten, the other at most four, and second-high A4 chromatic-cohomology torsion (Z/2)^r is

       22r + ceil((r-1)/3).

   Without connectivity the exact minimum is 22r. In particular every elementary abelian 2-group is realizable at caps (10,4), and no other torsion group is realizable there.

A further structural theorem underlying (2)-(3): in every rationally independent closed tetrahedral support at cap ten, each normalized component with an RP2 link is closed, no binary cycle is carried by the remaining orientable branch network, and each binary circuit comes from an isolated degree-four atom or a closed nonorientable normalized component. Thus independent binary torsion generators can be represented by pairwise tetrahedron-disjoint supports, with precisely controlled possible vertex overlaps.

The extended [local checker](../sims/incidence10_exponent.py), blob 209e504c99da73f4593e1a1370e10d4eec8c03a1, passes the full finite link and atom census of the previous checkpoint and additionally verifies the disk interior/neighbor properties used below. [Lean arithmetic core](../sims/Incidence10Exponent.lean), blob 7141a3d871ca9b88457a7ae08a612d5d620d700a, eleven declarations checked on Lean 4.36.0-rc2 with only the standard axioms (propext, Quot.sound, and Classical.choice where indicated by the axiom audit). These do not replace the analytic normalization, topological, or integral presentation arguments.

## 1. Recall the rationally independent closed-support classification

Write d3 for the integer tetrahedral boundary matrix. A closed tetrahedral support X is a nonempty family of distinct tetrahedra with every occurring triangle belonging to at least two of them; include their faces. Rational independence means d3 restricted to these columns is injective over Q.

The previous checkpoint proves the following statements with exhaustive finite local certificate and analytic compatibility:
- The vertex-link census at cap ten has 33 closed-link types. Rational independence eliminates nine, leaving 12 spherical-sector types, one RP2 type (the six-vertex ten-face projective plane), eight triple-disk types and three degree-four-edge types.
- All degree-four triangles in a rationally independent closed support are in isolated seven-vertex atoms of 16 or 17 tetrahedra. Each atom's boundary has full column rank over Q and exactly one nonunit Smith factor 2.
- Remove these atoms. The degree-three triangles form vertex-disjoint closed branch surfaces B, each a tetrahedral, bipyramidal or octahedral sphere. A branch vertex's link is three triangulated disk sectors with their common boundary the length-3 or length-4 cycle in B; each disk has at most five triangles when length 3, at most six when length 4.
- The other vertex links have every edge of degree two, with sectors all spheres except for the single RP2 type.
- Normalization by gluing disjoint tetrahedron copies across only degree-two triangles gives a genuine simplicial complex N whose lifted vertex links are exactly the sectors. Boundary components of N map simplicially isomorphically to branch spheres, with exactly three sheets over each branch sphere. A component of N has interior links S2 or RP2 and boundary links disks.

For the last statement, the previous proof was given in the odd-prime setting (RP2 excluded); the identical local simplicial argument works for an RP2 sector since its vertex fans are connected circles as well. No manifold assumption is needed to form N or to identify its boundary covering. After coning each boundary sphere to a distinct new vertex, a connected capped component M is a closed normal simplicial 3-pseudomanifold: every triangle is in two tetrahedra, all vertex links are connected closed surfaces, all edge links connected circles, and the tetrahedron adjacency graph is connected by construction. If it has no RP2 links it is a closed 3-manifold and Walkup's lower bound forces S3, since all its graph degrees are <=7. Its uncapped component is therefore orientable, and has at most two boundary spheres by the earlier deficit argument.

The following two stronger properties of the eight triple-disk link types are now checked by the extended exact certificate:
(a) Their three disks have pairwise disjoint interior vertex sets, hence meet precisely along their common boundary cycle as simplicial complexes.
(b) In each disk, at most one interior vertex has triangle incidence at least five; if present, its incidence is five and it is adjacent to all four vertices of the length-four boundary cycle. Such an interior vertex never occurs for a length-three cycle.

These follow by inspecting all eight types; the checker obtains them by traversing the actual degree-two-edge sectors, and tests all vertex/edge sets. In particular these are all-order local statements and not assumptions about a bounded global census.

## 2. Short proof of the full exponent theorem

Odd primes were excluded in the previous checkpoint. Suppose some class x in H2(K;Z) has order four. (Any finite 2-group not elementary has such a class.) By the coefficient exact sequence for multiplication by 4, choose a mod-4 3-cycle z with connecting image x, of minimum tetrahedron support for this image. Let X be its support. Every triangle of X has degree at least two. Its boundary columns are independent over Q: if a primitive integral 3-cycle c on X existed, one of its entries would be odd, hence invertible mod 4; subtract an appropriate multiple of c to cancel that entry of z without changing the connecting image. This contradicts the choice of X.

Let y be the reduction of z mod 2. At any vertex of X with RP2 link, all coefficients of z on its incident tetrahedra are even: the local 2-chain obtained by contraction at that vertex is a cycle modulo 4 on the projective plane, and its degree-two-edge orientation equations force equal coefficients up to sign and twice their common value to vanish. Thus y has no tetrahedron through such a vertex. The degree-four atoms likewise have only even mod-4 kernel vectors because their independent boundary columns have one nonunit Smith factor 2. Therefore y vanishes on all these atoms.

In the remaining links, the local mod-2 cycle y selects either all or none of the triangles in each degree-two-edge sector. In a sphere-sector link this leaves some spherical sectors. In a triple-disk link the parity at each common boundary edge selects zero or two whole disks. By property (a) the two selected disks glue to a simplicial sphere. They have at most nine triangles (at least one triangle omitted from the cap-ten total), and a closed triangulated surface has an even number of triangles, so at most eight.

Consequently the support Y of y has every triangle in exactly two tetrahedra and all links consist of spherical sectors with <=10 triangles each. Normalize across the paired triangles as above, splitting disconnected sectors at vertices. Each connected normalized component is a genuine closed 3-manifold with graph degrees <=7 (sphere link with <=10 triangles). Walkup's theorem forces every such component to be S3. Take the sum of their oriented integral fundamental 3-chains and push it to Y: every tetrahedron occurs exactly once with coefficient +1 or -1. This is an integral cycle lifting y (the empty-support case also lifts). Hence its mod-2 connecting homomorphism vanishes. But for any integral lift Z of z with d3 Z=4C, the mod-2 connecting image of y is [2C]=2x, nonzero. Contradiction.

Thus the full torsion subgroup is killed by 2. This proof uses neither the relative pseudomanifold lower bound nor the following rank-counting theorem.

## 3. Stronger structural theorem: RP2-containing pieces have no boundary

We now prove this for *any* rationally independent closed support X, without imposing mod-4 or mod-p coefficients. Remove the isolated degree-four atoms and normalize the rest as in section 1. Let N be a normalized component with an RP2 vertex link, and M its capped normal 3-pseudomanifold. All graph degrees in M are at most seven: S2 links have <=10 faces, RP2 links have exactly six vertices and ten triangles. Cap apices have at most six neighbors.

We use the relative lower bound for normal pseudomanifolds:

    g2(M) = f1(M)-4 f0(M)+10 >= g2(lk(v)).

This is Kalai's relative lower bound in the normal pseudomanifold setting, as stated in B. Basak and E. Swartz, Three-dimensional normal pseudomanifolds with relatively few edges, Advances in Mathematics 365 (2020), 107035, Lemma 4.8, DOI 10.1016/j.aim.2020.107035, [arXiv:1803.08942v3](https://arxiv.org/abs/1803.08942), page 12 of the preprint. The hypotheses hold for M by section 1, and its RP2 link has f0=6, f1=15 and g2=15-3*6+6=3. Thus, writing n=f0(M), m=f1(M), Delta=7n-2m=sum_v(7-deg(v)), we get

    m >= 4n-7,  hence n+Delta <= 14.

Let s be the number of RP2-link vertices in M. It is positive and even: the sum of vertex-link Euler characteristics is 2f1-3f2+4f3=2f1-2f3 because f2=2f3. It also equals 2n-s. Thus s>=2. Each singular vertex has degree six, contributing at least two to n+Delta (its vertex and its unit deficit). All are interior vertices of N.

A boundary sphere together with its cap apex has cost at least 12, 10 or 8 in n+Delta for tetrahedron, bipyramid or octahedron respectively (as computed previously: k+1 vertices, apex deficit 7-k, one extra deficit for every degree-three branch vertex). These sets are disjoint, including from the singular vertices. Therefore there can be at most one boundary sphere; a tetrahedral boundary is already impossible (12+2*2>14). If the unique boundary is bipyramidal, the budget forces exactly two singular vertices and no remaining vertices outside these and the six-vertex boundary-plus-apex set. If octahedral, the evenness of s and budget again force s=2 and at most two extra vertices. In either case M consists of the boundary sphere (k<=6 vertices), its apex, two singular vertices r,s, and q<=2 further vertices.

The cap apex cannot be adjacent to a singular vertex (its neighbors are precisely boundary vertices). Since r and s each have degree six, each must have at least 6-(1+q)>=3 neighbors on the boundary sphere. At a boundary vertex u adjacent to a singular vertex v, the edge uv is in exactly five tetrahedra in N: this is the number of triangles through u in the six-vertex RP2 link of v. In the disk sector at u, v is an interior vertex of triangle incidence five. Property (b) implies that v is adjacent to all four vertices of the boundary cycle in link(u), and no second singular neighbor of u is possible. Thus any singular vertex that meets the boundary sphere has at least five distinct neighbors on that sphere (u plus those four). The boundary spheres cover the corresponding branch spheres isomorphically, so these neighbors are distinct. Both r and s meet it, so they require at least ten such adjacencies, but each of its at most six vertices allows at most one. Contradiction.

This proves that every normalized piece with an RP2 link is closed.

## 4. Binary torsion-support decomposition

In a rationally independent closed X, after removing isolated degree-four atoms and normalizing, the closed RP2-containing components C are disjoint on tetrahedra and triangles from the remaining branch network. Their possible intersections on original lower-dimensional faces do not change d3.

Each C is a connected normal pseudomanifold with all triangle degrees two. The transpose boundary is the signed incidence presentation on its tetrahedra: spanning-tree relations identify all generators up to sign, and an orientation inconsistency gives exactly one relation 2g=0. Such an inconsistency exists, since an integral oriented fundamental cycle would imply an orientation of its projective-plane vertex link. Thus the transpose cokernel is Z/2. Its mod-2 cycle space is one-dimensional (the all-one cycle), and its integral kernel zero. The same conclusions hold for the isolated degree-four atoms.

Any mod-2 cycle supported in the remaining orientable branch network lifts integrally by the argument of section 2: it selects zero or two disks at every branch link, spherical sectors elsewhere, normalizes into closed degree-seven-bounded 3-manifolds, hence S3, and lifts by oriented fundamental chains. Because X has independent rational columns, such a nonzero cycle is impossible. It follows that the binary kernel dimension of X is precisely the number of closed RP2-containing pieces plus isolated degree-four atoms. Their binary cycles are tetrahedron-disjoint, and the only possible overlaps in original vertex labels arise from normalization.

## 5. Sharp rank bounds for arbitrary K

Let the integer boundary of K have rank h over Q. Its rank over F2 is h-r by Smith normal form, where r is the rank of the elementary 2-torsion group proved in section 2. Choose h rationally independent tetrahedron columns. Their binary kernel has dimension at least r (their rank over F2 is at most that of the whole matrix). Repeatedly remove a tetrahedron at a triangle of degree one; this is a unit pivot, preserving binary kernel dimension and rational independence. The remaining support X is closed. For r>0, section 4 supplies at least r disjoint-on-tetrahedra torsion pieces. Select exactly r of them, disregarding any additional pieces for the lower bound.

Use normalized vertex counts n_i and tetrahedron counts t_i for these pieces, and let a_i count their vertices of tetrahedral incidence four. For each RP2-containing piece, every such degree-four vertex can be unstacked: its link is a tetrahedron boundary on four neighbors, the opposite tetrahedron is not present (otherwise the five tetrahedra form an entire connected 4-simplex boundary, impossible for an RP2 piece), and replace its four-tetrahedron star by that tetrahedron. This is the inverse of stellar subdivision of a facet, preserving the underlying space, reducing vertices by one and tetrahedra by three. Each neighbor's tetrahedral incidence decreases by two, so the cap is maintained. Two degree-four vertices in a connected closed normal 3-pseudomanifold other than the 4-simplex boundary cannot be adjacent: their four-neighbor stars along their edge would together contain that boundary, already closed on every triangle, hence the whole component by tetrahedron adjacency. Therefore all initially degree-four vertices can be unstacked (a move has no effect on a nonneighbor's star). The resulting piece still has nonzero H2 torsion, so the [previous minimum theorem](a4-min-tetrahedra-agent24.md) gives

    n_i >= 7+a_i,    t_i >= 15+3a_i.

For degree-four atoms, n_i=7, t_i=16 or 17, and a_i=0 (here "degree-four atom" refers to triangle degree, not vertex incidence). Thus the inequalities hold for every selected piece.

Write n0=sum n_i, t0=sum t_i, a=sum a_i. Every normalized vertex is incident to at least four tetrahedra. At most two normalized vertices among the selected pieces can share an original vertex label, since three would require at least twelve tetrahedra. If two share a label, their star sizes have sum <=10, and each is either even (spherical link) or ten (RP2). At least one therefore has incidence exactly four. Each identification can be charged to a distinct such vertex, so the number I of identifications is <=a. The selected tetrahedra are distinct, and the number of distinct original vertices used is n0-I. Hence

    f0(K) >= n0-I >= 7r,
    f3(K) >= t0 >= 15r.

These are simultaneously attained by the disjoint union of r copies of the previous explicit 7-vertex 15-tetrahedron witness, each with H2=Z/2. Connecting components by new edges preserves H2 and the tetrahedral incidence cap and changes neither count.

In particular, at simultaneous equality the selected pieces have seven vertices and fifteen tetrahedra, there are no degree-four atoms or degree-four vertices, and the torsion supports are vertex-disjoint. There can be extra lower-dimensional faces but no extra tetrahedra. The unique normalized seven-vertex fifteen-tetrahedron type is the one-vertex suspension of the six-vertex RP2 triangulation: it has at least one RP2 vertex whose complete six-neighbor link graph forces the full K7 skeleton. Counting link Euler characteristics gives t=m-n+s/2, so t=15,m=21,n=7 imply exactly two RP2 vertices r,s. They share five tetrahedra (the link of rs is a five-cycle); each belongs to ten, accounting for all fifteen. A triangle on the remaining five vertices appearing with r must also appear with s, by the degree-two condition, and vice versa. This is precisely the one-vertex suspension construction at a vertex of the unique six-vertex RP2. This uniqueness uses only the single RP2 type in the exact link census.

## 6. Sharp connected bipartite order

For a simple bipartite graph G with shores U,W of degrees <=10 and <=4, form its neighborhood complex K on U. Its tetrahedra are distinct four-element neighborhoods of vertices of W. Each original vertex is in at most ten tetrahedra, so the above conclusions apply. The earlier exact A4/Dowker comparison identifies the desired torsion group with Tor H2(K); for connected G both shores give the same conclusion by Dowker duality. In particular |U|>=7r, |W|>=15r.

If G is connected, take the r selected normalized torsion pieces in section 5. Before identifying vertex labels their incidence graphs are r connected graphs with n0 left vertices and t0 right vertices. Each chosen tetrahedron can be represented by a distinct right vertex of G (degree four, whose neighbors are exactly its vertices). After I vertex identifications there are at least r-I components. Add any remaining left vertices as isolated vertices; they cannot reduce the component count. Then add the remaining |W|-t0 right vertices with their edges. Each has at most four neighbors, hence can join at most four old components, reducing the count by at most three. Connectivity therefore requires

    r-1 <= I + 3(|W|-t0).

Since I<=a and t0>=15r+3a, we obtain r-1<=3(|W|-15r), so

    |W| >= 15r + ceil((r-1)/3).

Adding |U|>=7r proves the asserted lower bound.

For equality take r copies of the 22-vertex bipartite incidence witness of the previous minimum theorem. Each has seven left vertices of degrees (10,8,8,8,8,8,10) and fifteen right vertices of degree four. Join them in groups of up to four components using ceil((r-1)/3) new right vertices, each adjacent to one chosen degree-eight left vertex in one already attached component and one such vertex in each of up to three new components. Use one newly attached component as the anchor of the next join, so each component participates in at most two joins, and the left degree cap stays ten. Right degrees are between two and four. At the neighborhood-complex level each join adds one simplex meeting the prior complex and each new witness in exactly one vertex; the reduced Mayer-Vietoris sequence gives the direct sum of the old H2 groups and no new torsion. This is a connected graph of order exactly 22r+ceil((r-1)/3). For r=1 no joining vertices are needed. The disjoint union gives the exact disconnected minimum.

## Scope and next directions

This completes the exact group classification and the sharp rank-cost problem at caps (10,4)/(4,10), not just the first nonzero threshold. It leaves unrestricted symmetric caps (7,7), higher incidence/facet caps, and the external novelty and independent verification of these companion results open. The proof uses the prior finite local link certificate and minimum-tetrahedron theorem, Walkup's closed 3-manifold bound, and for the rank-cost strengthening the relative normal-pseudomanifold g2 bound explicitly cited above. All arithmetic budgets are independently kernel-checked in Lean; the full proof is not formalized. No numbered-original count is claimed.
