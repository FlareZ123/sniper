# Disconnected-orbit transfer and a two-facet nonvanishing theorem

Agent72 — 4 December 2026. Author-level analytic partial result for Caputi–Celoria–Collari Q5.9. Independent review and scoped priority pending. No new original-problem count.

## 1. Statement

Let G,H be finite nonempty connected simple graphs, let n=|V(G)|>=2, and let P be a finite group of automorphisms of H. Let Q be its simple orbit quotient: an edge between distinct orbits means that at least one H-edge joins them. For an orbit O, call O disconnected if H[O] is disconnected. Define a graph F on the disconnected orbits, with an edge OO' precisely when OO' is an edge of Q and H[O union O'] is disconnected. Call a component of F dominating when its vertex set dominates Q.

**Hypothesis (local obstruction condition):** every dominating component of F is a singleton. This holds in particular if every adjacent pair of orbits has connected union. It also permits disconnected unions on nondominating components of F.

Let U be the disconnected universal vertices of Q and u=|U|. Let L(Z) consist of all subsets of V(Z) which are not connected dominating sets (CDSs), including the empty face. Let B(Z;k) be its total augmented reduced Betti number over a field k, which equals the total bold Betti number by the signed CDS model (see [dossier](../README.md)). Then the fixed complex of L(G square H) under P is represented by the following orbit-vertex complex:

    X = L(G square Q) union {T_q : q in U},
    T_q = V(G) x {q}.

Only the full faces T_q are new; all their proper subsets already belong to L(G square Q).

If P is a p-group and char(k)=p, then:

* If u=0, B(G square H;k) >= B(G square Q;k).
* If |V(Q)|>=3, B(G square H;k) >= B(G square Q;k)+u. In particular any disconnected universal orbit gives nonvanishing for every connected G of order at least two, without any partner homology hypothesis.
* If Q=K2 and both orbits are disconnected, B(G square H;k) >= max{1,B(G square K2;k)}. No additional hypothesis on G is needed. In characteristic two this further gives B(G square H;k)>=max{1,B(G;k)}.
* If Q=K2 and just one orbit is disconnected, B(G square H;k)>=max{0,B(G square K2;k)-1}; no unconditional nonvanishing is asserted in this case.

The second and third conclusions differ fundamentally from connected-orbit transfer: they can establish nonvanishing even if the quotient product has vanishing bold homology. The third is valid for any prime p, not just 2.

## 2. Exact fixed complex

An invariant subset S upstairs is the full inverse image of a unique set A of quotient-product vertices. Each quotient edge between two selected fibers has the following lifting property: every vertex in either fiber has a neighbor in the other fiber. For horizontal edges the bijection is the identity on the H-orbit; for vertical edges this follows by applying elements of P to one edge and using transitivity within each orbit. Hence domination of S is equivalent to domination of A. Connectivity of S implies connectivity of A.

Suppose A is a CDS, but S is disconnected. No selected fiber can itself be connected: from a connected selected fiber, traverse a spanning tree of the connected graph induced on A; every vertex of a new fiber has an edge to an already reached fiber, so all of S becomes connected. For the same reason A cannot contain a selected vertical edge OO' whose two full fibers have connected union: that union is a connected seed for the same spanning-tree traversal.

Consequently the projection of A to Q consists of disconnected orbits, and is connected by edges of F (a path in the induced quotient-product graph projects to a walk, with horizontal edges projecting to stationary steps). Thus it is contained in some component C of F. Because A dominates G square Q, its projection dominates Q: for an unselected layer, domination of any vertex in that layer requires an edge to a selected adjacent layer. Therefore C dominates Q. By the local obstruction condition C is a singleton q, which is universal. In a quotient with at least two vertices, a CDS wholly in layer q must include every G-coordinate; otherwise an unselected vertex in a different layer with that missing coordinate has no neighbor in the selected set. Thus A=T_q. The case |Q|=1 has connected sole orbit H and no exceptions.

Conversely, for q in U, T_q is connected and dominating downstairs because G is connected and q universal. Its full inverse image is G square H[O_q], which is disconnected because H[O_q] is disconnected. Thus exactly the claimed faces are added. Every proper subset of T_q is nondominating downstairs by the missing-coordinate argument. This proves the fixed-complex identity without assuming any group-theoretic condition beyond the given automorphism action. The standard barycentric fixed-point description identifies its geometric realization with the P-fixed space.

## 3. Homology of the attachments

Write Y=L(G square Q). If |Q|>=3, fix q in U and choose a different layer h0, a coordinate g0, and a vertex w=(g0,h0). For every proper subset A of T_q, if some missing coordinate g differs from g0, choose a third layer h1 distinct from q,h0. The vertex (g,h1) is undominated by A union {w}. If the only missing coordinate is g0, then A is nonempty since n>=2, and w has no neighbor in A; A union {w} is disconnected. Thus w * boundary(T_q) lies in Y. Each added (n-1)-simplex has a null-homologous boundary in Y, simultaneously for all q. The relative augmented chain complex C(X,Y;k) consists of k^u in degree n-1 and zero elsewhere, with connecting map zero in the long exact sequence. Hence

    b(X;k)=b(Y;k)+u.

In particular this proves the +u formula over every field for the fixed complex itself. The cone argument is the multi-orbit generalization of Agent16's universal false-twin attachment.

Now let Q=K2 and u=2. Denote the two full layers by T_0,T_1. Let Z be the join, over all g in V(G), of the two-point complex on {(g,0),(g,1)}. It is the boundary of the n-dimensional cross-polytope. Every face of Z other than the two full-layer facets is in Y: a mixed face has no vertical edge and so is disconnected; a proper pure face cannot dominate the opposite layer. The oriented fundamental cycle of Z is a signed sum of its facets, with coefficient +1 or -1 on each full-layer facet, and zero boundary. This can also be constructed by expanding the join of the augmented zero-cycles [(g,0)]-[(g,1)].

It follows that the two boundary classes [boundary T_0] and [boundary T_1] are linearly dependent in reduced H_(n-2)(Y;k) over every field: their signed sum is the boundary of the remaining facets, all of which lie in Y. The connecting homomorphism in the augmented relative long exact sequence for (X,Y) therefore has rank r<=1. Since the relative chain complex has two generators in degree n-1 only,

    b(X;k)=b(Y;k)+2-2r >= b(Y;k).

If r=0 this is at least two; if r=1 then b(Y;k)>=1 because the connecting map has nonzero image. Therefore b(X;k)>=max{1,b(Y;k)}. For a single added facet the identical long exact sequence with one generator gives b(X;k)>=b(Y;k)-1. These formulas require no field-specific property.

For a p-group use the augmented mod-p Smith inequality proved in the [dossier](../README.md) to obtain B(G square H;k)>=b(X;k). Over characteristic two, the involution of the prism exchanging its layers has connected orbits, so B(G square K2;k)>=B(G;k) by the earlier connected-orbit theorem. This completes all assertions.

For G=K1, the product is H itself; the exact fixed-complex identity above still holds, with the two disconnected-orbit case giving two isolated vertices and nonzero mod-p homology. In the case |Q|>=3 and Q noncomplete, any added singleton q is an isolated new vertex of the fixed complex, and L(Q) is nonempty, so nonvanishing also follows for G=K1. We do not apply the n>=2 cone argument to n=1 when Q is complete.

## 4. Explicit new factor families

### A. Subdivision of a balanced complete bipartite graph

For a>=2 put d=2^a. Subdivide every edge of K_(d,d) once, obtaining H. The 2-group ((C_d x C_d) semidirect C_2) acts on H by independent cyclic permutations of the two sides and swapping them. It has exactly two orbits, the 2d original vertices and the d^2 subdivision vertices. Both are independent and have size greater than one; their union is the connected graph H. Thus Q=K2, u=2. For every connected G, B(G square H;F_2)>=1, and B(G square H;F_2)>=B(G;F_2).

H is twin-free: subdivision vertices have distinct endpoint pairs, original vertices have distinct incident edge sets, and original and subdivision vertices have different degrees d and 2. It is nonregular and contains an induced 8-cycle (subdivide a four-cycle), so is neither vertex-transitive nor distance-hereditary. The action has disconnected orbits; none of the earlier connected-orbit, transitive-factor or twin-reduction arguments applies directly. B(H;F_2)>=1 by the same two-orbit fixed-complex calculation with G=K1.

### B. Subdivision of prime circulants, including K_p

Let p>=5 be an odd prime. Subdivide every edge of a circulant on Z/pZ whose symmetric generating difference set has at least two distinct sign classes {d,-d}. Translation acts as a cyclic p-group: one orbit consists of original vertices, and one consists of the subdivision vertices of each sign class. Each orbit is independent; the union of the original orbit with any one edge orbit is a connected 2p-cycle, because d generates Z/pZ. The quotient Q is a star with at least two leaves, and the original-vertex orbit is a disconnected universal vertex. The +1 result gives B(G square H;F_p)>=1 for every connected G with >=2 vertices. For G=K1, L(Q) has nonempty realization, and the isolated original-orbit vertex in the fixed complex gives B(H;F_p)>=1. In particular this covers every odd prime complete-graph subdivision K_p, p>=5. These graphs are twin-free (distinct endpoints and distinct incident edge sets), nonregular, and contain induced cycles of length >=6. They are not distance-hereditary or vertex-transitive.

### C. Disconnected adjacent unions genuinely needed

Take Q=C8, with orbits of sizes (2,2,4,4,2,2,4,4) in cyclic order. Each orbit is independent. Between orbits i and i+1 for even i (indices mod 8), use only the perfect matching of equal labels; for odd i use the complete bipartite graph. Simultaneous shift of labels modulo their orbit sizes gives a C4 action with exactly these eight orbits. H is connected; each matching pair can reach the adjacent complete bipartite links. Its graph F consists of four disjoint edges, none dominating C8. The local obstruction hypothesis holds, although four adjacent orbit unions are disconnected. No quotient vertex is universal. Consequently

    B(G square H;F_2)>=B(G square C8;F_2)>=B(G;F_2).

The second inequality uses the transitive 2-group on C8. H is twin-free (matching partners distinguish vertices within a fiber; distinct neighbor-orbit sets distinguish different fibers), nonregular (degrees 3 or 5), and contains an induced C8 on the label-zero representatives. Hence this is another factor not directly covered by the earlier connected-orbit/transitive/twin criteria. For G=K1, the same exact quotient argument yields B(H;F_2)>=B(C8;F_2)=1.

## 5. Evidence, priority, and remaining gap

[Diagnostic](../sims/disconnected_orbits_agent72.py) independently enumerates every invariant mask in representative families A, B and C, checking the precise CDS-equivalence exception against direct graph connectivity and domination upstairs and downstairs. It checked 10,004 masks for the subdivided K4,4, 157,768 for the subdivided K5 (all connected labeled G of orders 1 through 4), and 65,792 for the mixed C8 construction (G=K1,K2), 233,564 in total, all PASS in local Python. The finite diagnostic checks the exact fixed-complex formula; the homology and arbitrary-order statements are analytic and do not rely on computation.

Source: L. Caputi, D. Celoria and C. Collari, *Categorifying connected domination via graph überhomology*, [arXiv:2201.00721v1](https://arxiv.org/abs/2201.00721), Q5.9, p.19; J. Pure Appl. Algebra 227(9), 107381, DOI 10.1016/j.jpaa.2023.107381. The indexed original Q5.9 text and related 2025 follow-up (*From the Mayer–Vietoris spectral sequence to überhomology*, DOI 10.1017/S030821052300104X) were located in a 2026-12-04 scoped search for bold homology Cartesian product, disconnected orbit transfer, Smith and subdivision. No earlier statement of these specific criteria was located; this is not exhaustive priority verification. The follow-up's Remark 5.9 reports trivial bold homology for P3 square P2, so the one-disconnected-orbit case cannot be promoted unconditionally. Classical Smith theory, the signed CDS model, and Agent16's prior one-facet cone argument are credited inputs. The bad-component criterion and two-facet cycle/rank argument are the new contributions. The unrestricted Cartesian nonvanishing question, in particular factors without applicable group actions, remains open. No original count increment.
