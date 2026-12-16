# A4 pentagon torsion under blowups, Cayley graphs, and low-degree obstructions

Agent 24, 2026-12-06. Consequences of the [exact exceptional A4 second high grading theorem](a4-triangle-free-second-high-agent24.md) (7eece422f69c202cd2f481cf9031f75e0a9fd205), and complementary to the [bounded-degree logarithmic realization](a4-logarithmic-torsion-agent24.md). All results below are analytic; independent review and literature priority pending, no new numbered-conjecture count.

Write p(G) for binary nullity of the induced-P4/induced-C5 containment matrix. For triangle-free G the earlier theorem gives

    H^(1,3(v-2))(G;A4)
      = Z^((v-3)c4-h+z2) + (Z/2)^p(G) + Tor H2(X;Z_sgn),

where h counts induced K2,3, X=Hom(K2,G)/swap, and z2 is the exact integer-matrix kernel rank from the earlier manuscript. We now make both torsion terms more explicit.

## 1. Exact independent blowup polynomial and topology invariance

Let B be a finite simple triangle-free base graph, with positive integer part sizes a_i, and G its independent blowup: replace vertex i by a_i independent false twins, and each edge by a complete bipartite graph. For S a subset of base vertices with |S|<=5, let p_S(B) be the binary nullity of the restricted containment matrix with columns induced pentagons containing S and rows induced P4 containing S (zero if there are no columns). Then

    p(G) = sum_{S subset V(B), |S|<=5} p_S(B) prod_{i in S}(a_i-1).       (1)

Moreover H_*(X(G);Z_sgn) = H_*(X(B);Z_sgn) in every degree. Thus the entire torsion under blowup is the fixed sign-homology torsion of B, plus the elementary two-primary summand with explicit nonnegative multiaffine coefficients (1).

**Proof of polynomial.** Neither induced P4 nor induced C5 has false twins internally: distinct nonadjacent vertices have different sets of neighbors within the path/cycle. Hence each induced P4 or C5 of G uses distinct base parts and projects to an induced copy in B; conversely choose one representative independently from each part of a base copy. Over F2 let V_i be the vector space of dimension a_i on representatives, epsilon_i:V_i->F2 summing coefficients. The containment map is the direct sum of tensor-product spaces indexed by base pentagons (domain) and base P4 (codomain). Each incident pair has map deleting the missing factor by epsilon_i. Split V_i=F2 e_i + U_i with epsilon_i(e_i)=1, U_i=ker epsilon_i. Expand each tensor product in this direct-sum basis. A component with U-factors indexed S is killed when deletion removes a member of S; otherwise deletion preserves S and is the identity on the common tensor product of its U-factors. Thus the entire map splits by S, with each block the restricted base incidence matrix tensored with identity on dimension prod(a_i-1). Kernel dimensions add, proving (1).

**Proof of topology invariance.** For false twins u,v in a graph, use the face poset of the ordered Hom complex: (A,B) with all cross edges present and both factors nonempty. The map adding u to either factor if v lies in that factor is order-preserving and pointwise above the identity. It is well-defined because u,v have identical neighborhoods and are nonadjacent; u cannot be in the opposite factor from v. Next delete v, a pointwise-below comparison, with the factor still nonempty whenever it had v. Both maps commute with the factor swap, and their composite takes values in the Hom complex of the graph with v deleted and fixes that subcomplex. Pointwise comparable order maps induce homotopies on order complexes, by the usual poset prism, equivariantly here. Thus this is a swap-equivariant homotopy equivalence of the double covers, inducing an equivalence on quotients with their sign local systems. Fold all extra twins. This argument also handles isolated vertices and disconnected graphs.

For B=C5, the only nonzero coefficient in (1) is S=V(B), with p_S=1. The Hom quotient of a simple C5 has only edges and wedges as cells, hence no H2. Thus for every C5 blowup the ENTIRE torsion is (Z/2)^prod(a_i-1), not just an identified summand.

**Free rank also explicit.** For completeness put D_i=sum_{j neighbor i}a_j and C_ij=sum_{k common neighbor i,j}a_k. For s=2,3 define

    Q_s=sum_i binom(a_i,2) binom(D_i,s)
         +sum_{i<j} a_i a_j binom(C_ij,s).

Then c4=Q_2/2 (two opposite pairs per square), h=Q_3 (the unique two-vertex side of K2,3), stars=sum_i a_i binom(D_i,3), wedges=sum_i a_i binom(D_i,2), e=sum_{ij edge} a_i a_j. The number nu_s of s-subsets with common neighbor is the sum of prod_i binom(a_i,r_i) over nonnegative r_i summing to s and whose nonempty support has a common neighbor in B. In the previous theorem k2=stars+squares-nu_3, k1=wedges-nu_2, k0=e-v_nonisolated+b (b nontrivial bipartite components) and z2=k2-k1+k0-beta1^sgn+beta2^sgn. Both twisted Betti ranks are unchanged by folding. Thus these are explicit finite polynomial expressions for the free rank as well, valid for arbitrary positive blowup sizes.

## 2. K2,3-free graphs: pentagon flip graph formula

Suppose G is triangle-free and any two distinct vertices have at most two common neighbors (equivalently G contains no K2,3 subgraph). Then h=0 and the oriented-star/square presentation R of the earlier theorem is zero: every independent triple of leaves has at most one common center, so its independent-triple relation kills each star individually; each wedge has at most one other common center of its leaves, so its wedge relation kills each square individually. Hence

    H^(1,3(v-2))(G;A4) = Z^((v-3)c4) + (Z/2)^p(G).          (2)

Define the pentagon-flip graph with one vertex per induced pentagon and an edge whenever two pentagons share an induced P4. Mark a pentagon as boundary if any of its five P4 faces occurs in no other pentagon. A P4 completion must be a common neighbor of its two endpoints; triangle-freeness excludes all chords and the intermediate vertices. Therefore each panel is incident to at most two pentagons. Its binary equation is either x=0 or x=y. Thus p(G) is exactly the number of connected components of the flip graph with NO marked boundary vertex. This is a linear-time computation after pentagons and panels are enumerated, with no Gaussian elimination.

In particular girth>=5 implies p=0, but the K2,3-free hypothesis alone does NOT imply torsion-freeness. The Clebsch graph supplies a connected degree-five counterexample below.

## 3. Binary Cayley family with exact first group

Let S be a generating set of s nonzero elements of F2^d, d>=4, having no 3-element or 4-element subset summing to zero. Let G be the Cayley graph joining x to x+a for a in S. Let r5 be the number of 5-element subsets of S summing to zero. Then G is triangle-free, has at most two common neighbors per pair, and

    c4=2^(d-2) binom(s,2),
    p=2^(d-4) r5,
    H1=Z^((2^d-3) 2^(d-2) binom(s,2)) + (Z/2)^(2^(d-4)r5).     (3)

Indeed triangle-freeness is exactly the excluded 3-relation. For distinct x,y their common neighbors correspond to ordered representations x+y=a+b with a,b in S; an unordered representation is unique, because two different pairs would give a 4-relation. Thus 0 or 2 common neighbors. A simple four-cycle has a direction word with sum zero, and must alternate two distinct directions (four distinct would be excluded, and adjacent repeated directions backtrack). Each unordered direction pair gives 2^(d-2) coset squares.

Every pentagon uses five distinct directions: repeated directions cancel in characteristic two, leaving a forbidden odd relation of size 1 or 3. Conversely any 5-relation T is minimal, since all its proper nonempty subsets have nonzero sum; it spans a four-dimensional subspace. Any permutation of its five directions from any vertex gives a simple induced pentagon (chords would form triangles). Its vertices lie in one coset of span(T). For each P4 face the alternative completion commutes the two adjacent directions around the deleted vertex, so it swaps these directions and preserves both T and the coset. Every panel has two completions. All pentagons through a fixed start vertex with given T are connected by adjacent swaps of the five steps, at vertices other than the start. In the given coset, the graph of T-directions is connected, and for each T-edge a pentagon includes it, so the sets of pentagons through adjacent starts belong to the same flip component. This proves one closed component per T and per coset, giving p in (3).

For S={e1,e2,e3,e4,e1+e2+e3+e4}, d=4, this is the Clebsch graph: 16 vertices, 40 edges, c4=40, 192 pentagons in one closed flip component. Its exact A4 group in grading 42 is Z^520 + Z/2. Appending additional independent basis directions gives examples in every d>=4 with r5=1 and 2^(d-4) independent order-two factors.

## 4. Low-degree obstruction: incidence caps (6,4) force torsion-freeness

Let G be bipartite with bipartition U,W, such that every vertex of U has degree <=6 and every vertex of W has degree <=4. Then the entire torsion subgroup of the A4 second high grading is zero. In particular every bipartite graph of maximum degree <=4 has torsion-free H1 in this grading.

By the earlier transfer theorem, componentwise the torsion is Tor H2 of the neighborhood complex on the U side: the sign system is trivial, there are no pentagons, and projection to U is a homotopy equivalence. Let L be that finite simplicial complex. Its maximal faces are among the neighbor sets of vertices of W, so dim L<=3 and each vertex is in at most six tetrahedra (one per distinct W neighbor set of size four). It suffices to prove Tor H2(L)=0 for ANY such simplicial complex.

Repeatedly remove a tetrahedron with a triangular face contained in no other tetrahedron, deleting that free triangle as well. This is an elementary collapse, preserving homotopy type. Eventually no tetrahedron remains, or every triangle in the union of remaining tetrahedra belongs to at least two of them. Lower-dimensional faces not incident to remaining tetrahedra do not affect torsion: H2 is a subgroup of coker partial_3 with free quotient, and those additional rows of partial_3 are zero.

We prove the remaining tetrahedral core is a disjoint union (even vertex-disjoint) of orientable triangulated 3-spheres of just three possible kinds. For each vertex v in the core its link consists of at most six triangles, with every link edge in at least two triangles. Such a finite pure triangle complex is either a tetrahedron boundary or a triangular bipyramid, as follows.

Let F be its triangle count. Every vertex belongs to at least three triangles, because its graph link has minimum degree >=2. Therefore the vertex count n<=F<=6, and n>=4 (three vertices cannot give a second triangle on any edge). If F=4, exactly four vertices and all four triangles form the tetrahedron boundary; F<4 impossible. If F=5, then n=5 and every vertex belongs to three triangles, so each vertex graph link is a triangle and its degree in the 1-skeleton is three. This contradicts the parity of the sum of degrees 15. If F=6, n=4 impossible. For n=6 every vertex again has graph link triangle. Each connected component would then be a tetrahedron boundary: pick abc and the third neighbor d of a, its triangles force abd,acd; the link of b forces bcd; all four vertices have no other neighbors. Six vertices cannot be a union of four-vertex components. For n=5, the possible triangle-incidence degrees have sum18 and each >=3. A vertex of degree D>=5 is impossible: each of the D triangles through it has a distinct opposite edge, each needing another triangle not through that vertex, whereas the F-D other triangles cover at most 3(F-D)<D edges. Thus degrees are 4,4,4,3,3. A link graph with three or four edges and min degree2 is respectively a triangle or four-cycle. Hence each edge is in exactly two triangles, the 1-skeleton is K5 minus the edge between the two degree-three vertices, and the six faces are precisely the triangular bipyramid (each degree-three vertex cones the equatorial three-cycle). This proves the link classification.

Consequently every core triangle lies in exactly two tetrahedra, and every vertex link is a 2-sphere, of tetrahedral type (four tetrahedra, four neighbors) or bipyramid type (six tetrahedra, five neighbors). The following elementary local argument classifies each connected component.

**Some tetrahedral-link vertex v.** Its neighbors a,b,c,d support all four tetrahedra vabc,vabd,vacd,vbcd. If abcd is present, these five tetrahedra form the boundary of a 4-simplex. Every vertex link in this subcomplex contains a tetrahedron boundary and hence is exactly that boundary by the link classification; there can be no other tetrahedra touching any of its vertices. If abcd is absent, replace the four tetrahedra at v by abcd, removing v. This is inverse stellar subdivision of a tetrahedron. Every triangle of the resulting core still has exactly two tetrahedra. Each of a,b,c,d loses two incident tetrahedra, so by the link classification its count decreases from six to four (four to two impossible). All other counts unchanged. Adjacent tetrahedral-link vertices force a boundary 4-simplex component: if a has neighbors b,c,d,e and b also has a tetrahedral link, then b's neighbors must be a,c,d,e by the three shared tetrahedra, forcing bcde. Thus the new component is a boundary 4-simplex; the original component was its stellar subdivision at one tetrahedron. Both are triangulated 3-spheres.

**All links bipyramids.** Pick v with link equator a,b,c and apices p,q. Its six tetrahedra are v with p or q and an equatorial edge. Each equator vertex already has five neighbors (v,p,q and the other two equator vertices), so no others. Consider link of a, on v,b,c,p,q. Four triangles vbp,vbq,vcp,vcq are already present. Their eight distinct edges are all except bc,pq in the complete graph on those five vertices. The link must be a bipyramid, having nine edges and six triangles. If its missing edge is pq, the two extra triangles must be bcp,bcq, to cover every edge twice; then the link of p contains the four faces of a tetrahedron boundary on v,a,b,c, contradicting the assumed bipyramid link. Therefore its missing edge is bc, and its extra triangles are bpq,cpq. Repeating at b forces bcpq as a tetrahedron of the core. The resulting nine tetrahedra are the join of the two three-cycles on {v,p,q} and {a,b,c}. All six vertices have their full six incident tetrahedra, so no additional tetrahedra touch them. This is a 3-sphere, since S1*S1 is homeomorphic to S3.

Thus every core component is an orientable sphere (boundary of 4-simplex, one stellar subdivision thereof, or join of two three-cycles). Its partial_3 has torsion-free cokernel: orient tetrahedra consistently, so each triangle row has two opposite signs and the transpose is an oriented incidence matrix of the dual graph, whose nonzero Smith diagonals are all one by spanning-tree elimination. The direct sum, with any additional zero rows, is also torsion-free, proving Tor H2(L)=0.

This yields a genuine obstruction complementary to logarithmic universality: a bipartite incidence realization with facet degrees <=4 and nontrivial torsion must have at least one vertex of degree >=7 on the other side. No assertion is made for all graphs of maximum degree five or six, whose neighborhood complexes can have dimension >3.

## 5. Diagnostics and scope

[Exact combinatorial diagnostics](../sims/check_a4_blowup_agent24.py) check (1) on 66 independent blowups of triangle-free atlas graphs with pentagons; flip formula on 137 eligible atlas graphs; the Clebsch and appended-coordinate d=5 Cayley graphs have 192/384 pentagons and 1/2 closed components. Exhaustive link enumeration on all 3..6-vertex triangle sets of size <=6 with no free edges and no unused vertices finds exactly one labeled tetrahedron boundary on four vertices and ten labeled triangular bipyramids on five vertices (choice of two apices), and nothing else. The all-order proofs are the analytic arguments above, not finite extrapolations. No formalization of these graph/topological lemmas, no independent review or novelty determination yet.
