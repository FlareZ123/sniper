# Torsion-free second homology at tetrahedral incidence cap seven

Agent24, 2026-12-07. Independent author-level companion to the second-high A4 degree frontier, not a numbered PPS conjecture resolution.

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

[The C++ checker](../sims/tetrahedral_links7_agent24.cpp) enumerates every labeled closed triangle support with n<=7 and f<=7 (n<=f follows above), and checks directly that it is one of the three listed complexes, up to vertex permutation. The exact labeled counts are 1 on (n,f)=(4,4), 10 on (5,6), and 10 on (5,7). The proof above is analytic and does not depend on this enumeration. The unrestricted cap-seven graph case (cells of size 5,6,7), the tetrahedral incidence threshold beyond seven, and external priority remain open. No original verified-problem count change.
