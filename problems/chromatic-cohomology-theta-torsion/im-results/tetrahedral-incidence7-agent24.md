# Torsion-free second homology at tetrahedral incidence caps seven and eight

Agent24, 2026-12-07. Author-level companion to the second-high A4 degree frontier, not a numbered PPS conjecture resolution. The strongest theorem is cap eight (Section 5), extending the analytic cap-seven classification in Sections 1–4.

**Theorem.** Let K be a finite simplicial complex in which each vertex belongs to at most seven distinct tetrahedra (3-simplices, not only maximal ones). Then H_2(K;Z) is torsion-free. In particular a bipartite graph with shore degree bounds (7,4), or (4,7) by Dowker duality, has torsion-free second integral Dowker homology. By the existing bipartite A4 classification this excludes all nontrivial second-high A4 torsion in that restricted architecture. Any nonzero torsion witness at symmetric cap seven must use cells of size at least five on both shores. This does not resolve unrestricted (7,7).

The proof is independent of computation. It classifies every pure tetrahedral support at this incidence cap in which every triangle belongs to at least two tetrahedra.

## 1. Small closed triangle links

**Lemma.** Let L be a nonempty finite pure triangle complex with at most seven triangles, every edge belonging to at least two. Then L is one of:
- the four-triangle boundary of a tetrahedron;
- the six-triangle triangular bipyramid sphere;
- the union of two tetrahedral boundaries sharing exactly a triangle (seven triangles).

Proof. Every vertex link is a simple graph of minimum degree at least two, hence each vertex belongs to at least three triangles. Write f for the number of triangles and n for the number of vertices; n<=f<=7.

Suppose some vertex v belongs to exactly three triangles. Its link must be a triangle abc, so its star has vab,vbc,vca. If abc is present, these four faces are a tetrahedral boundary. Any additional triangle contains a new vertex, since every triple of the old four is already a face. Any new vertex belongs to at least three faces, so there must be exactly three extra triangles, all containing it. There cannot be two new vertices: all three extra triangles would contain both, and an edge from one of them to the distinct third vertex of one triangle would have degree one. Thus there is just one new vertex w, whose three extra triangles form a cone on a triangle in the old four vertices. This gives the claimed two tetrahedral boundaries glued along a face (or the original boundary if there are no extras).

If abc is absent, the edges ab,bc,ca require three further distinct triangles abx,bcy,caz with x,y,z outside {v,a,b,c}. If x=y=z, these six triangles form a bipyramid. At most one extra triangle is possible, and it cannot contain a new vertex (which would need three triangles). On the existing five vertices the only missing triangle whose three edges are all present is abc, excluded. Any other extra triangle has a degree-one new edge. If exactly two of x,y,z agree, the six triangles have at least four distinct degree-one edges (for x=y!=z they include ax,cx,az,cz). If all distinct there are at least six. A single further triangle cannot cover all such edges. This proves the classification when a vertex has incidence three.

Otherwise all incidences are at least four, so 4n<=3f<=21 and n<=5. On four vertices each vertex lies in at most three distinct triangles, impossible. On five vertices f must be seven. There are ten possible triangles, so exactly three are missing. Every vertex belongs to six possible triangles and at least four present ones, hence to at most two missing triangles. Two distinct missing triangles cannot share an edge: if precisely two of the three possible triangles through that edge are missing, the edge has degree one; if all three are missing, each endpoint lies in three missing triangles, impossible. But three triples on five vertices must have a pair intersecting in at least two vertices: if all pairs meet in exactly one, their union has size 9-3+|triple intersection|>=6. Contradiction. This completes the proof.

## 2. Classification of closed tetrahedral supports

Let C be a finite nonempty pure 3-dimensional simplicial complex, at most seven tetrahedra through each vertex, every triangle through at least two. For each vertex, its link has at most seven triangles and each link edge lies in at least two. The lemma gives the three link types A (tetrahedral sphere), B (bipyramid), C (two spheres sharing a triangle). Call a triangle branched if it has tetrahedral degree greater than two. In type C the branched link edges are exactly the three edges of the common triangle abc; they each have degree three. Its other vertices are two apices x,y, each joined to all three edges of abc.

### Branched components

If v has type C link, then T=vabc is a tetrahedron and vab,vbc,vca are branched. The link of a contains the two branched edges vb,vc. It must be type C, whose branched edges form a triangle; hence bc is its third branched edge, meaning abc is branched too. The same applies at b,c. At every vertex of T the central common link triangle is the opposite face of T. Thus T is the unique central tetrahedron of each of its four singular vertices, and distinct such central tetrahedra are vertex-disjoint.

The two other tetrahedra containing any face of T are obtained by adjoining the two apices of its link. Comparing the apex pairs at vertices sharing a face shows all four apex pairs are identical: for each face containing two specified vertices, its other two incident tetrahedra specify the same pair. Therefore the support includes precisely the nine tetrahedra T itself and each of its four boundary triangles joined to either of two distinct new vertices x,y. All four vertices of T have incidence seven, so no further tetrahedron meets them.

The link of x contains the four-triangle boundary of T. It cannot be type B, because a bipyramid contains no tetrahedral boundary (its apices are not adjacent and its equatorial triangle is absent). If it were type C, that tetrahedral boundary would be one of the two constituent spheres, since those are the only four-vertex complete boundaries in a union of two tetrahedral boundaries sharing a triangle. Its common triangle would be a face of T, so the central tetrahedron of x would share three vertices with T, contrary to vertex-disjointness of distinct central tetrahedra. Thus x has type A link and no more tetrahedra. Similarly y. This is the entire vertex-connected component: the union of two 4-simplex boundaries glued along the single tetrahedron T. Its H_3 is free rank two over Z, and its H_3 over any field is generated by reductions of the two integral boundary cycles, by Mayer-Vietoris along the contractible intersection.

### Unbranched components containing a type A vertex

Let v have link the tetrahedron boundary on a,b,c,d. Then its star contains the four tetrahedra v joined to the faces of abcd. If abcd itself is present, these five tetrahedra are a 4-simplex boundary. The link of each vertex contains a tetrahedral boundary; because there is no type C in this component and B contains no tetrahedral boundary, every vertex has type A and the component is exactly this 3-sphere.

If abcd is absent, the link of a contains the cone from v on the triangle bcd. It cannot be type A, since that would require face bcd, giving tetrahedron abcd. It is type B, and v has exactly three incident link triangles (since v's full star is known). Thus v is an apex, b,c,d are the equator, and there is a second apex w_a. The remaining three link triangles are w_a joined to the three equator edges. Comparing the other tetrahedron incident to triangle abc at a,b,c gives w_a=w_b=w_c; comparing abd gives w_d the same value. Thus the support contains the suspension of the tetrahedral boundary on a,b,c,d by v,w. The four equator vertices have all six link triangles accounted for; w has a tetrahedral boundary as its link, hence type A. The component is exactly this 3-sphere (eight tetrahedra on six vertices).

### Unbranched components all of type B

Each vertex has exactly five neighbors in the support's 1-skeleton. Choose v with equator a,b,c and apices x,y in its bipyramid link. Each of v,a,b,c already has all five neighbors among these six vertices, since each equator vertex is adjacent to the other two and both apices. If x and y were not adjacent, x would have a fifth neighbor z outside these six; none of v,a,b,c can be adjacent to z (their degrees are saturated). Then z is an isolated vertex of link(x), contradicting that link being a bipyramid. Hence x,y are adjacent. Every vertex now has all neighbors within the six, so this is the whole component.

Every vertex is in six tetrahedra, hence there are nine tetrahedra. On these six vertices encode each tetrahedron by its complementary pair, forming a graph D of nine edges. Any triple of vertices in D has either zero or two edges, because the complementary triangle is in either zero or two tetrahedra. A graph with this property and at least one edge uv is complete bipartite: each other vertex is adjacent to exactly one of u,v, assigning it to the opposite class; applying the triple condition with u or v forces no within-class edges and all cross edges. Nine edges on six vertices force class sizes three and three. The tetrahedra of the support are exactly pairs of vertices from each class, so the complex is the join of two triangular circles, a 3-sphere.

This finishes the classification: every component is a 4-simplex boundary, suspended tetrahedral boundary, join of two 3-cycles, or two 4-simplex boundaries sharing a tetrahedron.

## 3. Integral torsion consequence

For a prime p, let z be any simplicial 3-cycle over F_p in K. Its support is the pure subcomplex generated by its nonzero tetrahedron coefficients. A triangle contained in only one support tetrahedron would have nonzero boundary coefficient, impossible. Therefore its support satisfies the classification, independently of any tetrahedra outside it. In every component the reduction map from integral 3-cycles onto F_p 3-cycles is surjective: for each 3-sphere the oriented fundamental cycle generates, and for the glued pair the two oriented boundary cycles generate by the argument above. Hence z is the reduction of an integral 3-cycle in K. This remains true if K has higher-dimensional simplices, because the argument uses only the literal chain groups through degree three.

The long exact sequence for 0 -> C_*(K;Z) --p--> C_*(K;Z) -> C_*(K;F_p) -> 0 identifies the image of the degree-three connecting homomorphism with the subgroup of H_2(K;Z) killed by p. Since every mod-p 3-cycle has an integral cycle lift, this connecting map vanishes. No prime torsion exists; finite generation then gives torsion-freeness.

A bipartite degree-(7,4) graph has at most seven tetrahedra through each vertex in its left Dowker complex: each incident right vertex has at most four neighbors and contributes at most one tetrahedron. The same follows for the transposed graph by Dowker duality. In the bipartite A4 classification, the torsion in the exceptional second-high H^1 grade is precisely the torsion of H_2 of one Dowker complex, so the stated application follows.

## 4. Exact local corroboration and scope

[The C++ checker](../sims/tetrahedral_links7_agent24.cpp) enumerates every labeled closed triangle support with n<=7 and f<=7 (n<=f follows above), and checks directly that it is one of the three listed complexes, up to vertex permutation. The exact labeled counts are 1 on (n,f)=(4,4), 10 on (5,6), and 10 on (5,7). The proof above is analytic and does not depend on this enumeration. The unrestricted cap-seven graph case (cells of size 5,6,7) and external priority remain open. Section 5 extends the tetrahedral threshold to eight. No original verified-problem count change.

## 5. Stronger tetrahedral incidence-eight torsion-free theorem

**Theorem.** If each vertex of a finite simplicial complex K belongs to at most eight distinct tetrahedra, then H_2(K;Z) is torsion-free. In particular this rules out second-high A4 torsion in bipartite degree caps (8,4) and (4,8). The unrestricted symmetric degree-seven question is not resolved.

Fix a prime p. The integral-to-mod-p Bockstein H_3(K;F_p) -> H_2(K;Z) has image the subgroup killed by p. Suppose some image is nonzero and choose a representative 3-cycle z with the fewest nonzero coefficients among all cycles with that image. Its tetrahedral support X is pure, each triangle is in at least two tetrahedra, and its vertex-tetrahedron incidences are at most eight. If X contains a nonzero integral 3-cycle with coefficients 0,+1,-1, subtract a scalar multiple of its reduction to cancel one nonzero coefficient of z. This changes neither the Bockstein image nor introduces any new support, a contradiction. It suffices to find such an integral cycle in every nonempty closed support X.

### 5.1. Exact link types

A vertex link is a pure triangular complex with at most eight triangles, every edge in at least two triangles, every vertex in at least three. In particular the vertex count n is at most the triangle count f. The accompanying exhaustive checker [tetrahedral_links8_agent24.cpp](../sims/tetrahedral_links8_agent24.cpp) enumerates all labeled supports for 4<=n<=7, n<=f<=8. It checks each support against the permutations of the following explicitly constructed types:

- Tetrahedron boundary, triangular bipyramid, and two tetrahedron boundaries sharing a triangular face (the three cap-seven types).
- On five vertices: tetrahedron boundary on four vertices plus the cone from a fifth over a Hamiltonian four-cycle on its vertices.
- On six vertices: octahedron boundary, the sphere obtained by two consecutive face subdivisions of a tetrahedron boundary, or two tetrahedron boundaries sharing an edge.
- On seven vertices: two tetrahedron boundaries sharing a vertex.

For n=8 necessarily f=8, and every vertex lies in exactly three triangles. Its link in the triangular complex is a triangle (minimum edge degrees), so each component is a tetrahedron boundary, giving two disjoint boundaries. This completes the list. The checker returns counts 1,10,10,15,240,70 for the respective (n,f) pairs (4,4),(5,6),(5,7),(5,8),(6,8),(7,8), total 346. These are counts of labeled supports with no unused vertices, not counts of isomorphism types.

Call a triangle of X branched if it has tetrahedral degree greater than two. The link list shows that the only degrees above two are three and four.

### 5.2. Degree-four branch

Suppose abc is a degree-four triangle. In link(a), the edge bc is the common edge of two tetrahedron boundaries, with two pairs of other vertices x,y and z,w. Thus abcx,abcy,abxy,acxy are tetrahedra. In link(b), the edge ac has degree four and the triangle axy forces x,y to form one of the paired sets of other vertices. Hence bcxy is a tetrahedron. These five tetrahedra form the boundary of the 4-simplex abcxy and its oriented fundamental cycle supplies the required integral cycle.

### 5.3. Degree-three branch

Now suppose there is no degree-four triangle but some degree-three triangles. Let B be the subcomplex generated by those triangles. In each vertex link of X the edges of degree three form either a triangle (two tetrahedron boundaries sharing a face) or a four-cycle (tetrahedron boundary plus cone over a four-cycle). Therefore the link in B of every vertex is a cycle of length three or four. Each connected component of B is a closed triangulated surface. Its degrees d satisfy 6 chi = sum(6-d) >= 2n. Since n>=4 and a connected closed surface has Euler characteristic at most two, necessarily chi=2 and n<=6. It is a sphere. On four vertices it is a tetrahedron boundary; on five, a triangular bipyramid; on six all degrees are four, so the 1-skeleton is K6 minus a perfect matching, and the eight triangles are those of an octahedron.

* Tetrahedron case: the triangular degree-three link at each vertex identifies a central tetrahedron T on the four vertices. In the link of each vertex, the two extra apices give cones over the boundary triangles of its opposite face. Along each face of T, the two tetrahedra other than T determine this same unordered apex pair; hence it is common across all vertices and faces. T plus the cone over its boundary from either apex forms a 4-simplex boundary.
* Bipyramid case: let a,b,c be the equator and v,w the apices. The triangular branch links at v,w give tetrahedra vabc,wabc. At a the branch four-cycle has vertices v,b,w,c. Its link contains the full tetrahedron boundary on those four vertices, giving avbw,avcw; similarly at b one obtains bcwv. These five tetrahedra form the boundary on a,b,c,v,w.
* Octahedron case: denote opposite pairs (a,a'),(b,b'),(c,c'). At a the link contains the tetrahedron boundary on the four branch neighbors b,b',c,c', so tetrahedron abb'c exists. At b, vertex b' is not a branch neighbor and must be the unique extra cone apex of the four-cycle link. Consequently all four tetrahedra containing b,b' and one vertex from each of the other pairs exist. Similarly for the other two opposite pairs. Each four-tetrahedron collection is the join of an edge and the four-cycle on the other two pairs, a 3-ball with boundary B. Two distinct such balls intersect precisely in B and give a triangulated 3-sphere.

In all cases an oriented integral fundamental cycle has coefficients +1 or -1 on its support.

### 5.4. No branched triangles

Every triangle is in exactly two tetrahedra. The link types now are spheres with at most eight triangular faces, two tetrahedron boundaries sharing only a vertex, or two disjoint tetrahedron boundaries. Normalize X by splitting each vertex into one copy for every triangle-edge-adjacency component of its link. For each tetrahedron replace each vertex by the copy specified by the opposite link triangle. This gives a simplicial complex Y: distinct tetrahedra have distinct original vertex sets. Two tetrahedra sharing a triangle use the same copies at its three vertices because the corresponding link triangles share an edge. At any vertex copy the link is precisely the sphere component of the original link. Indeed all triangles of that sphere incident to a given neighboring vertex are joined by successive edge adjacencies containing that vertex (its link is a circle), so those tetrahedra all use the same copy of the neighbor. Different original neighbors give distinct copies. This proves the claimed link isomorphism.

Thus Y is a disjoint union of closed triangulated 3-manifolds, all vertex links having at most eight faces and hence at most six vertices. Each connected component has f_1 <= 3 f_0. Walkup's lower bound for closed triangulated 3-manifolds other than S^3 gives f_1 >= 4 f_0 (D. W. Walkup, *The lower bound conjecture for 3- and 4-manifolds*, Acta Mathematica 125 (1970), 75–107, Theorems 1–4, DOI: 10.1007/BF02392331). Consequently each component of Y is a 3-sphere. Push its oriented fundamental chain to X under the vertex projection: the map on tetrahedra is injective, so the resulting integral cycle is nonzero and has coefficients +1 or -1. This completes the contradiction to minimal support.

As the Bockstein image vanishes for every prime, finite generation yields torsion-free H_2. The cap-eight theorem uses the exact small-link census and the cited classical manifold lower bound; the cap-seven proof above remains analytic and independent of either. The next open threshold in this incidence setting is nine. No new numbered original count.
