# Incidence ten excludes odd-primary second-homology torsion

Author-level theorem, 2026-12-07, Agent 24. This advances the incidence-ten frontier beyond the earlier sharp threshold theorem; it does not count as another numbered PPS conjecture solution. The 2-primary exponent question left open here is now settled in the [subsequent complete exponent and sharp rank-cost theorem](tetrahedral-incidence10-exponent-rank-agent24.md): all torsion at cap ten is elementary abelian. This odd-prime proof remains its dependency.

**Theorem.** For any finite abstract simplicial complex K, if at most ten tetrahedra (distinct 3-simplices) contain each vertex, the torsion subgroup of H_2(K;Z) is a finite 2-group. In particular a bipartite graph with shore degree bounds (10,4) or (4,10) cannot realize odd-primary torsion in the exceptional second-high A4 chromatic-cohomology group. The earlier seven-vertex fifteen-tetrahedron witness shows that nonzero 2-torsion does occur.

There is no bound on the number of vertices, number of tetrahedra, or dimension of K. The proof uses a finite local enumeration of links with at most ten triangles, together with a global normalization and signed-graph presentation. The standalone exact checker is [incidence10.py](../sims/incidence10.py), blob 2ab1998ab921fe0d33c96bcee4365403700b8856; Python standard library only. Its local classification and finite atom calculations passed.

## 1. Minimal Bockstein support

Fix an odd prime p and suppose the connecting homomorphism from H_3(K;F_p) to H_2(K;Z) has nonzero image. Choose a 3-cycle z over F_p having minimum support among those giving a fixed nonzero image, and let X consist of its support tetrahedra and their faces.

Every triangle of X belongs to at least two tetrahedra. Also its integral tetrahedral boundary matrix has independent columns over Q. Indeed a nonzero rational kernel vector can be scaled to a primitive integral vector c. Its reduction has a nonzero coefficient at some tetrahedron of X. Subtracting a suitable scalar multiple of c modulo p cancels a coefficient of z without introducing any new one, and does not change the connecting image. This contradicts minimality. The same argument applies to a minimum-support representative of a fixed connecting image modulo 2^r, because a primitive integral vector has an odd coefficient.

Hereafter use only the closed-support condition, the incidence cap and rational independence until explicitly using p odd.

## 2. Exact finite link reduction

A vertex link L is a pure triangular complex with at most ten triangles and every edge in at least two. Every link vertex lies in at least three triangles, since its graph link has minimum degree two. Thus it has at most ten vertices.

The checker enumerates all such complexes up to relabeling as follows. Begin with 012. If any edge is currently in just one triangle, choose the lexicographically first such edge and add each possible missing triangle through it using an existing vertex or the next unused label. Otherwise record the state, then add all possible triangles, permitting new labels consecutively. Stop after ten faces. Memoize exact triangle sets; prune if the sum of deficiencies below three vertex incidences exceeds three times the remaining triangle budget. Every extension to a closed complex must contain a new triangle through any selected degree-one edge; otherwise, when no exposed edge exists, some next triangle can always be chosen arbitrarily and its new labels renamed consecutively. Thus induction embeds every closed link in a search branch up to relabeling. The degree bound justifies the label cap and the deficiency pruning. Canonicalization uses all permutations within vertex incidence classes with the classes sorted by degree. Counts: 31,054 visited partial sets; 1,3,5,34,66,481 terminal/recorded sets of sizes 4,6,7,8,9,10 respectively before canonicalization; 33 isomorphism types.

A further necessary condition uses rational independence. Write W=V(L), t_u for the number of L-triangles containing u, and consider internal tetrahedra q on W not containing the central vertex v. A q with all four faces in L is forbidden: the boundary of the 4-simplex on q plus v is a nonzero rational cycle. Let Q be all 4-sets on W with two or three faces in L. Let I be the subset of Q actually present. Then

    t_u + #{q in I:u in q} + #{s in L:u in s, s not covered by I} <= 10

for every u in W. Each uncovered triangle s needs a second tetrahedron besides vs, and any such tetrahedron not in I covers at most one L-triangle. Furthermore the columns of the boundary of I restricted to rows (triangles) outside L must be independent over Q. Otherwise a nonzero rational 3-chain C of I has boundary supported in L; coning its boundary at v supplies a chain with that same boundary in the star of v, giving a nonzero rational cycle C-v*boundary(C). These tests are necessary, not claimed sufficient. The checker enumerates all subsets I and uses exact rational Gaussian elimination; nine of the 33 link types fail both conditions jointly.

For each of the 24 survivors take connected components of triangles glued along edges of degree two (sectors). The finite results are:

- 12 types consisting of one or more spherical sectors, with all edges of degree two.
- One type consisting of a triangulated projective plane on six vertices, all edges of degree two.
- Eight types of three triangulated disks meeting precisely along a common boundary cycle of length 3 or 4 in their edge sets. A disk has at most 5 triangles for length 3, at most 6 for length 4. Every edge outside the common cycle has degree two and the cycle edges have degree three.
- Three types with degree-four edges and no degree-three edges. Their complete triangle lists, with sorted labels, are:
  D8: 014 015 045 145 234 235 245 345.
  D10c: 023 024 035 045 123 125 134 145 245 345.
  D10p: 034 035 045 123 124 135 145 235 245 345.

For the surface types the checker checks actual simplicial links at vertices (connected cycles or paths), Euler characteristics and boundary cycles in every sector, not just face counts. In D8 two tetrahedron boundaries share an edge; in D10p a tetrahedron boundary and a bipyramid share a path of two edges, not a triangle. D10c has one degree-four edge. At the two endpoints of that edge, the incident triangles pair the four other vertices in different perfect matchings. The remaining two triangles triangulate the quadrilateral given by the union of those matchings, using either unused matching edge as diagonal. These descriptions follow directly from the displayed lists.

## 3. Complete degree-four analysis

Let D be the subcomplex generated by degree-four triangles of X. Its vertex links are a single edge or a two-edge path, by the three types above. Thus each triangle-connected component of D is either one triangle or two sharing an edge: if abc and abd share ab, both a,b have their allowed two D-triangles already, and any further D-triangle at c or d would need to share an edge with a,b. Different such components cannot meet at a vertex. There is no degree-three triangle at a vertex of D.

### Two triangles sharing an edge

Suppose abc,abd are degree four. At a and b their links must be D10p. The tetrahedra through ab are abcd and abcu,abdu for u=x,y,z. The tetrahedral sphere sector of link(a) selects one of x,y,z, say x. It forces the three additional tetrahedra acdx,acyz,adyz. If link(b) selects the same x there is a 4-simplex boundary, forbidden. Otherwise rename y to its chosen apex; it forces bcdy,bcxz,bdxz. At c, the triangle abc has degree four and the matchings induced by ac and bc on d,x,y,z are distinct: (dx,yz) and (dy,xz). Hence link(c) is D10c, with additional two disk triangles, giving either cdxz,cdyz (diagonal dz) or cdxy,cxyz (diagonal xy). Link(d) must make the corresponding choice, because the tetrahedron through cd created by either choice must occur in both links. The two possible full families are therefore

    abcd abcx abdx abcy abdy abcz abdz acdx acyz adyz bcdy bcxz bdxz

plus either cdxz,cdyz or cdxy,cxyz,dxyz. The checker computes the exact rational rank of each boundary matrix and finds both dependent, so neither can occur.

### An isolated degree-four triangle

Write it abc, and its four apices w,x,y,z. For each of ab,ac,bc the pairing of the four incident tetrahedra is determined by the ordinary degree-two triangles through that edge. Denote the three perfect matchings on wxyz by

    P0 = (wz,xy), P1 = (wy,xz), P2 = (wx,yz).

Thus, in addition to the four tetrahedra abcu, there are two tetrahedra ab+pair, two ac+pair, and two bc+pair from the respective matchings. At a vertex of abc, if its two edge matchings coincide, its link is D8 and these tetrahedra exhaust its star. If they differ, the link is D10c and two more tetrahedra form the disk triangulating the union of the matchings, with either unused matching edge as diagonal. This accounts for its entire ten-face link.

If all three matchings are equal, one paired apex pair gives a 4-simplex boundary. If exactly two coincide, assume without loss ab=ac=P0, bc=P1. The other two vertices b,c choose diagonal wx or yz. If their choices coincide, the 14-tetrahedron family is rationally dependent by exact boundary calculation. If they differ, all four apices have degree seven and the only exposed triangles are the four triples of wxyz. If wxyz itself is present, the resulting family is dependent. Otherwise each apex has three spare slots, one for each of the three exposed faces through it. Each new tetrahedron covers just one exposed face, so these exhaust the slots. Write the new tetrahedron through each exposed face F as F+u_F. The extra vertex is outside abc and wxyz, since the stars of a,b,c are fixed and wxyz is absent. Two exposed faces F,F' sharing an edge e must have u_F=u_F': the triangle e+u_F needs another tetrahedron, and the only other permitted slot through e is F'+u_F'. All four extra vertices consequently coincide. This coned closure is again rationally dependent. The exact checker verifies both same-diagonal cases and both possible closures of both opposite-diagonal cases.

If all three matchings differ, take ab=P0, ac=P1, bc=P2. The diagonals at a,b,c are selected independently from P2,P1,P0. There are exactly eight choices. For four of them the initial 16 tetrahedra are closed, with vertex degrees (8,8,8,10,10,10,10), thirty degree-two triangles and one degree-four triangle. For the other four, there are three exposed faces among the four triples of wxyz, including two through an apex of degree nine. Its single spare slot must cover both, forcing the tetrahedron wxyz. The resulting 17 tetrahedra are closed with degrees (8,10,10,10,10,10,10), thirty degree-two and two degree-four triangles. These are isolated: saturated vertices cannot meet further tetrahedra, and any other tetrahedron incident with a degree-eight vertex would need an outside vertex, hence an edge requiring at least three new tetrahedra (its link graph has minimum degree two). There are at most three unsaturated vertices, so an extra tetrahedron cannot lie entirely on them.

For each of the eight explicitly generated closed families the graph on tetrahedra joined across degree-two triangles is connected and its orientation equations are inconsistent over Z with unit coefficients. The checker tests these two assertions by signed graph traversal. Transposing the boundary, the degree-two rows present one generator with relation 2g=0 (eliminate using a spanning tree, and then use an inconsistent signed cycle). Each other row has four coefficients +/-1, so it imposes no additional relation modulo two. Hence the transpose cokernel is exactly Z/2. In particular the boundary matrix of each isolated family is injective over every odd field. These are new local structural restrictions, independent of the odd-prime assumption.

Since every tetrahedron of X has a nonzero coefficient of z over the odd field, these isolated degree-four families cannot occur. Thus D is empty.

## 4. Normalize the degree-three branch surfaces

The projective-plane vertex link cannot occur in an odd-prime support: the local restriction of z to tetrahedra containing that vertex is a 2-cycle in the link with all coefficients nonzero (use consistent cone orientation). But a closed connected nonorientable surface has zero top homology over every field of odd characteristic. Therefore all surviving links consist of spherical sectors or three disks.

Let B be the subcomplex of degree-three triangles. Each nonempty vertex link of B is one cycle of length 3 or 4. Thus each component is a closed connected triangulated surface with vertex graph degrees 3 or 4. Euler gives 6 chi(B) = sum_v (6-deg(v)) >= 2|V|. A simplicial closed surface needs at least four vertices, so chi=2 and |V|<=6. It is a sphere, specifically the tetrahedral, triangular-bipyramid or octahedral sphere (the low-order degree patterns force these). Only the vertex counts and degree bounds will be used. The components are vertex-disjoint.

Normalize X by taking disjoint tetrahedron copies, gluing pairs only along degree-two triangles, using the original vertex labels to identify faces. At each normalized vertex, its link is exactly one sector of its original link. This is a genuine simplicial complex: each sector is an embedded simplicial sphere or disk; all triangles containing a fixed vertex in that sector form a connected fan via sector edges containing the fixed vertex. The corresponding tetrahedra consequently use one neighbor copy; distinct neighbor labels stay distinct. Thus each normalized vertex link maps bijectively to its sector, and distinct original tetrahedra cannot acquire identical vertex sets. If two lifted edges or triangles have equal vertex sets they agree in the link of one vertex. This also proves there are no duplicate faces. Each connected normalized component N is a compact connected triangulated 3-manifold with boundary. Boundary maps locally isomorphically to B, since each disk sector has its entire boundary cycle precisely the original branch cycle. Hence the boundary map is a covering; each boundary component maps isomorphically to one B-sphere, by simple connectedness. There are exactly three such boundary copies over each B-sphere.

Cap each boundary sphere of N with its own new cone apex, yielding a closed connected simplicial 3-manifold M. If a sector is spherical it has at most ten triangles, and if it is a disk, adding the cap contributes 3 or 4 link triangles according to the length of its boundary cycle. Thus the capped vertex links all have at most ten triangles; the cap apex link has at most eight. Every vertex degree in M is at most seven (a sphere with f triangles has f/2+2 vertices). Walkup's lower bound implies that every closed connected simplicial 3-manifold other than S^3 has f_1>=4f_0, whereas here f_1<=7f_0/2. Consequently M triangulates S^3. In particular N is orientable.

### Bound on the number of boundary components

Let n=f_0(M), m=f_1(M), and Delta=sum_v(7-deg(v))=7n-2m. Walkup's ordinary bound m>=4n-10 gives n+Delta<=20. Each capped boundary sphere with k vertices uses its k vertices plus a separate apex. The apex contributes at least 7-k to Delta, and any boundary vertex of branch degree three has a disk sector with at most five triangles, hence its capped link has at most eight triangles, giving degree at most six and at least one deficit. The disjoint sphere-plus-apex sets therefore contribute to n+Delta at least:

    tetrahedron boundary (k=4, four degree-three vertices): 5+3+4=12;
    bipyramid (k=5, two degree-three vertices): 6+2+2=10;
    octahedron boundary (k=6): 7+1=8.

Three boundary components would already contribute at least 24, contradiction. Thus N has zero, one or two boundary components.

## 5. Integral signed-graph presentation and contradiction

Capping shows that H_2(N;Z) is generated by its oriented boundary spheres with the sole relation that their signed sum is zero (for no boundary components H_2=0). This follows from the Mayer-Vietoris sequence for M=N union disjoint 3-balls, using H_3(M)=Z and H_2(M)=0. Now identify the normalized boundary spheres over each component of B by their simplicial covering isomorphisms. Use the homotopy pushout exact sequence for N and B along the disjoint boundary spheres (the boundary inclusion is a cofibration). The overlap H_1 is zero, so H_2 of the glued space is the quotient of the sum of the H_2(N)'s and H_2(B) by their boundary identifications. It has one generator for each B-sphere and one relation per N given by its signed boundary sum. Since N has at most two boundary components, each relation is zero, a signed single generator, or a sum/difference of two signed generators (possibly the same). Such a presentation has torsion exponent at most two: within each connected signed graph identify generators up to sign along a spanning tree, and the remaining relations either kill the generator, impose twice the generator, or vanish.

The glued space has one triangle per original triangle and one tetrahedron per original tetrahedron, with the original signed degree-three boundary matrix. Any remaining edge/vertex identifications only affect lower-dimensional cells. For any CW or simplicial complex, Tor H_2 equals Tor coker(d_3) because the quotient by H_2 is im(d_2), a free abelian group. Hence X also has no odd-primary H_2 torsion. Its degree-three matrix has independent columns over Q, so it must have independent columns over F_p for every odd p (Smith normal form). This contradicts z. The connecting homomorphism therefore has zero image for all odd primes, proving the theorem.

The bipartite application uses the earlier exact A4/Dowker comparison: a degree-(10,4) bipartite graph's neighborhood complex on the incidence-bounded shore has at most ten tetrahedra through any vertex, as each opposite vertex contributes at most one tetrahedron. Transpose for (4,10) by Dowker duality. Higher-dimensional simplices in the theorem do not affect its proof, since only d_2,d_3 are used.

## Status and next frontier

The sharp incidence-nine torsion-free bound and minimum 15-tetrahedron/7-vertex witness were established earlier; the new theorem rules out every odd-primary group at cap ten and identifies all rationally independent closed-support components meeting a degree-four triangle. The possible order-four (or higher) torsion at cap ten is excluded by the [subsequent theorem](tetrahedral-incidence10-exponent-rank-agent24.md). The following was the intermediate remaining obstruction before that result. In a minimal mod-4 support the projective-plane links can occur, forcing even coefficients on those normalized nonorientable pieces. Their interaction with the orientable two-boundary signed network is a specific remaining obstruction.

The global argument is analytic except for the fully specified finite local certificate; it is not presented as a Lean formalization. Independent mathematical review and external-priority assessment are pending. The classical input is D. W. Walkup, The lower bound conjecture for 3- and 4-manifolds, Acta Mathematica 125 (1970), 75-107, DOI 10.1007/BF02392331, Theorems 1-4. No new numbered-original count.
