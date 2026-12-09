# Mixed subdivisions and triangular forest lifting for inversion diameter

Agent 38, 2026-12-04. Author-level analytic partial results; independent mathematical review and scoped priority comparison pending. This proves substantial classes of the blow-up conjecture, not the unrestricted original.

## 1. Statements

Write d_t(G)=diam I(G[overline K_t]). The conjecture of Havet, Hörsch and Rambaud is d_t(G)<=t d_1(G) for all finite simple G and positive integers t (arXiv:2405.04119, final open-problems section; see the problem README for exact scope).

**Theorem A (all mixed subdivisions).** Let a finite graph G be obtained from a loop-multigraph H by replacing each edge with an internally vertex-disjoint path of length at least two, with the resulting G simple. A loop is replaced by a cycle with its original vertex as both endpoints; a loop of length two is excluded by simplicity. Arbitrary additional pendent edges at the original vertices are allowed. Then d_t(G)<=t d_1(G) for every t>=1. In particular this covers every graph in which the vertices of degree at least three form an independent set.

**Theorem B (anchored forest lifting).** Let G be bipartite, constructed by the same replacement model but allowing lengths one. Suppose the length-one edges form a forest on the original vertices, and every original vertex is anchored, meaning it has an additional pendent edge or is an endpoint of a replacement path of length at least four. Then d_t(G)<=t d_1(G) for every t>=1. For such anchored bipartite graphs with d_1(G)<=2, the forest assumption is automatic.

These results strictly extend the previously proved uniform-length and conditional mixed-length statements in [Agent29's manuscript](exact-degree-two-side-and-subdivisions-agent29.md). Theorem A allows arbitrary mixtures of lengths two and three without endpoint pendants or any extra scalar coloring assumption. Theorem B additionally permits direct edges, under the stated forest and anchoring hypotheses.

## 2. Block Gram formulation and elementary path extension

Work over F_2. An arbitrary labeling M_uv of edges by t-by-t matrices with M_vu=M_uv^T is representable in ambient dimension ell when ell-by-t matrices U_v satisfy U_u^T U_v=M_uv. This is equivalent to realizing the orientation difference by ell inversions: each row indicates membership in one inversion. Thus it suffices to realize every labeling in ell=t d_1(G). All endpoint matrices below are full column rank t.

For an isolated edge or star, dimension t suffices by assigning the center I_t and the other matrices from their labels. In general d_1=0 means edgeless, and d_1=1 means the components are stars: a triangle or four-vertex path forces d_1>=2 using labels as in Agent29's lower bound. Conversely a connected nonstar contains a triangle or a four-vertex path (in the triangle-free case an edge with both endpoints of degree at least two extends to such a path). Thus assume k=d_1>=2. The case t=1 is immediate.

The following path facts will be used. The ambient bilinear pairing is the usual nondegenerate dot product.

* A length-two path extends arbitrary prescribed blocks when the two endpoint column spaces are disjoint, since the stacked evaluation map is onto F_2^(2t).
* Any two t-spaces in dimension ell>=2t have a common disjoint t-space. Indeed choose complements to the intersection in each, take the graph of an isomorphism between those complements, and adjoin an appropriate subspace complementary to their sum. Explicitly, if the intersection dimension is s, the graph has dimension t-s, and the complement of the sum has dimension ell-2t+s>=s. This also covers identical spaces. Consequently any pair of full-rank endpoints can be linked by a chain of r>=2 disjoint-space steps: for r=2 use the common disjoint space; inductively select a space disjoint from the final endpoint and connect to it in r-1 steps. For a path of even length 2r>=4 assign those intermediate spaces at even positions and solve each odd vertex's two constraints by the length-two fact.
* For a path of odd length 2r+1>=5 first select a full-rank matrix X at the penultimate vertex satisfying its edge to the prescribed endpoint. This is possible in ell>=2t by combining a linear section of the endpoint's evaluation map with an injective kernel map, whose images are disjoint. Then use the even path construction on the first 2r edges. Thus every length at least four extends with arbitrary prescribed full-rank endpoints, including identical endpoint matrices in a loop.
* A length-three path extends arbitrary blocks whenever ell=2t and U^T V is invertible for its endpoints U,V. The respective orthogonal complements W_U^perp,W_V^perp have dimension t and pair nondegenerately: the radical on W_U^perp is W_U^perp intersect (W_V^perp)^perp = W_U^perp intersect W_V, which is zero by invertibility. Take sections S_U,S_V for the endpoint evaluations and bases K_U,K_V of the kernels. For the three blocks M_1,M_2,M_3 along the path, put X=S_U M_1+K_U R and choose R so X^T K_V=I_t (possible because K_U^T K_V is invertible). Put Y=S_V M_3^T+K_V (M_2-X^T S_V M_3^T). Then U^T X=M_1, X^T Y=M_2, Y^T V=M_3.
* When ell>=3t, a length-three path extends for arbitrary full-rank endpoints U,V, without any condition on their pairing. Let K_V be a basis matrix for W_V^perp. The map pi:F_2^ell -> (W_V^perp)^*, pi(x)=(x^T k)_{k in a fixed basis}, has kernel W_V. The image pi(ker U^T) has dimension at least (ell-t)-t>=t. Choose columns x_j solving U^T x_j=(M_1)_j successively so their pi-images are independent: at step j the available images form a coset of pi(ker U^T) of size at least 2^t, which cannot lie in the span of j-1<t previous images. For X with these columns, X^T K_V has rank t, so solve Y=S_V M_3^T+K_V T with X^T K_V T=M_2-X^T S_V M_3^T, column by column. This proves the claim.

All path constructions are independent on disjoint internal vertices.

## 3. Scalar forcing by the length-two skeleton

Let H_2 be the multigraph of precisely the original edges replaced by length-two paths. It is loopless, possibly with parallel edges. In each connected component containing a cycle orient a cycle cyclically (a digon is allowed), then a spanning forest extending away from it, and any remaining edges arbitrarily. Every vertex has an incoming edge. In every acyclic component choose a root and orient away from it; every nonroot vertex has an incoming edge. Label each length-two path by 0 at its tail endpoint and 1 at its head endpoint.

In any scalar Gram representation, every vertex with an incoming H_2 edge has nonzero vector, and the two endpoint vectors of each H_2 edge differ, because equal vectors would give equal dot products against the internal vertex. Thus every cyclic H_2 component admits proper coloring by the 2^k-1 nonzero vectors of F_2^k, and acyclic components can always be properly colored using two of these vectors. Moreover the vertices not guaranteed nonzero by this forcing (one root per tree component, including isolated vertices) form an independent set in H_2.

## 4. Proof of Theorem A for k>=3

Use the scalar forcing of Section 3 and the fact that every scalar labeling is representable in dimension k=d_1(G) to get a proper H_2 coloring by nonzero w_v in F_2^k. For tree components simply take any two-coloring. Assign to each original vertex the t-space {w_v tensor z:z in F_2^t} in dimension kt, with a basis as U_v. Adjacent colors have disjoint t-spaces since distinct nonzero vectors over F_2 are linearly independent. Length-two paths therefore extend. Length-three paths extend since kt>=3t. All longer paths extend by Section 2; pendants extend from their full-rank endpoints. This proves the inequality.

## 5. Proof of Theorem A for k=2

Take the forcing labels of Section 3, and additionally label every length-three path 0,1,0 in order. Other scalar edge labels can be arbitrary. By d_1=2 there is a scalar Gram representation in F_2^2 of this simultaneous labeling. Let F be the set of vertices with an incoming H_2 edge, all guaranteed nonzero. Denote their vectors by w_v. Adjacent F vertices of H_2 have distinct vectors. If a length-three path has both endpoints in F (possibly the same endpoint of a loop), its internal vectors are nonzero by the middle label 1; each lies in the perpendicular line of its respective endpoint by the zero end labels. The unique nonzero perpendicular vector to w=(a,b) is Jw=(b,a), and J preserves dot product. Hence the endpoint vectors have dot product 1.

We now lift those conditions to full-rank endpoint matrices without needing the remaining roots to have nonzero scalar vectors. Since t>=2, let E=F_(2^t) and choose c in E minus {0,1}. On E^2 use the F_2-bilinear form

    B((x,y),(x',y'))=Tr_{E/F_2}(xx'+yy').

This is isometric over F_2 to the standard dot product on F_2^(2t). For completeness the trace pairing on E is symmetric nondegenerate: the trace polynomial is a nonzero polynomial of degree 2^(t-1)<2^t, so some field element has trace 1; multiplying by a given nonzero x is bijective. It is nonalternating because Tr(x^2)=Tr(x). Any nondegenerate nonalternating symmetric form over F_2 is isometric to a dot product: split off norm-one lines until the remaining space is alternating, split that into hyperbolic planes, and replace the orthogonal sum of one norm-one line <e> and a plane <u,v> with B(u,v)=1 by the three orthonormal vectors e+u,e+v,e+u+v. This absorbs every hyperbolic plane and yields an orthonormal basis. Apply this to each E coordinate.

Assign the E-line E w_v to each vertex of F, with w_v viewed as a vector over E. Assign the single additional E-line E(1,c) to all vertices not in F. These are t-spaces over F_2, carried to the standard dot-product ambient space by the isometry. Distinct E-lines are disjoint. On an H_2 edge either both vertices lie in F and have distinct lines, or exactly one lies outside F (the latter set is independent); thus every length-two path extends. For lines E w and E z the pairing is nondegenerate exactly when w dot z over E is nonzero, since it is then the nondegenerate trace pairing multiplied by that nonzero element. On a length-three edge between F vertices the scalar dot product is 1. On one with at least one endpoint outside F, the extra vector (1,c) pairs nontrivially with all three nonzero F_2^2 vectors (values 1,c,1+c) and with itself (value 1+c^2, nonzero since c!=1). Thus the length-three path extension criterion is always met. Longer paths and pendants extend as before. This proves Theorem A in full.

To see the stated consequence about independent high-degree vertices, decompose each component along maximal paths of degree-two internal vertices, treating degree>=3 vertices and leaves as original vertices. A path of length one can only join a leaf to another vertex, by independence. It can be treated as an additional pendent edge or an isolated edge. Components consisting entirely of degree-two vertices are cycles, represented by a loop with a chosen original vertex. Components consisting of a lone vertex need no labels. The resulting replacement model satisfies Theorem A.

## 6. Proof of Theorem B: scalar diagonal lifting along the direct forest

Let k=d_1(G)>=2, ell=kt. Use the fixed bipartition A,B of the bipartite graph. Length-two paths connect original vertices on the same side, length-three paths connect opposite sides. The aim is to represent arbitrary block labels on length-one edges while ensuring that endpoint spaces of each length-two path are disjoint and, when k=2, that the pairing on each length-three path is nondegenerate.

### 6.1 Change of basis on the direct forest

Independently choose invertible t-by-t matrices R_v for original vertices so every transformed direct-edge label R_a^T M_ab R_b, oriented a in A to b in B, is lower triangular. To justify this, root each component of the length-one forest. After choosing the parent basis, one can triangularize the label by a free basis choice at the child. Every t-by-t matrix N can be made lower triangular by right multiplication by an invertible matrix: for column j choose an independent vector from the nested subspace ker(first j-1 rows of N), of dimension at least t-j+1, in descending order of j. For upper triangular use the reversed row and column order. Thus if the parent is in A apply the lower-triangular procedure, and if in B apply the upper-triangular procedure to the transposed edge label. No cycles constrain these choices.

Write L_ab for the resulting lower triangular label. For each diagonal index i in {1,...,t}, choose a scalar labeling on all of G as follows:

* assign the direct edge ab the value (L_ab)_ii;
* on every length-two path use 0,1 in any orientation;
* on every length-three path use 0,1,0 if k=2 (other labels arbitrary if k>=3);
* assign all additional pendant edges 1 and the first and last edge of every length>=4 path 1, with other labels arbitrary.

The anchor hypothesis makes every original vertex nonzero in any scalar representation. By d_1=k a representation exists in F_2^k; let w_vi be the nonzero vector at original v for diagonal i. For every length-two path the endpoint vectors are distinct; for k=2 every length-three path has endpoint dot product 1 as in Section 5.

### 6.2 Triangular coordinate matrices

Represent the original-vertex matrices U_v as k stacked t-by-t coordinate matrices P_v^(h), h=1,...,k. For v in A these will be upper triangular; for v in B they will be lower triangular. Their diagonal entry i in coordinate h is (w_vi)_h. For any oriented direct edge a in A to b in B the product

    U_a^T U_b = sum_{h=1}^k (P_a^(h))^T P_b^(h)

is lower triangular and its diagonal agrees with L_ab.

Fill all offdiagonal entries by increasing subdiagonal distance d=i-j>0 in the products. For a fixed (i,j), the equation for each direct edge ab is

    w_ai dot y_b + x_a dot w_bj = (L_ab)_ij - Q_abij,

where x_a consists of the k unknown upper entries (j,i) at a, y_b of the k unknown lower entries (i,j) at b, and Q_abij is the sum of terms with intermediate index strictly between j and i, already filled at smaller distance. Since all w_ai,w_bj are nonzero, each edge equation can be solved for either endpoint's vector given the other's. Rooting the direct forest and assigning a root vector arbitrarily, extend outward, solving one affine scalar equation in k variables per new vertex. Do this for every pair i>j. This yields every transformed direct block exactly.

Each U_v has rank t: after grouping rows by diagonal index, the matrix is block triangular with nonzero k-by-1 diagonal blocks w_vi, so its columns are independent by elimination. If a length-two path has endpoints u,v on the same side, the concatenated matrix [U_u U_v] is block triangular with k-by-2 diagonal blocks [w_ui w_vi] of rank two. Its 2t columns are independent. If k=2 and a length-three path connects a in A to b in B, the product U_a^T U_b is lower triangular with all diagonal entries 1, hence invertible.

Finally replace each U_v by U_v R_v^(-1), preserving all endpoint spaces and invertibility of any required pairings. The direct-edge products become the original M_ab. All length-two paths now extend by disjointness. For length-three paths use the invertible-pairing criterion if k=2 and the ell>=3t criterion otherwise. Longer paths and pendants extend from the full-rank endpoints. This proves Theorem B.

### 6.3 Automatic forest at scalar diameter two

Suppose d_1(G)<=2 and the length-one subgraph contains a cycle. Bipartiteness makes its length even. Assign one cycle edge label 1, all other cycle edges 0, and anchor edges as in Section 6.1. In a scalar representation in F_2^2 all original vertices on that cycle are nonzero. Across a zero edge the two nonzero vectors are perpendicular, hence related by J(a,b)=(b,a). The zero path connecting the endpoints of the edge labeled 1 has odd length, so the endpoints are perpendicular. This contradicts label 1. Thus the length-one subgraph is a forest.

## 7. Scope and unresolved cases

The original universal conjecture remains open. Theorem A settles every mixed subdivision with no unsubdivided edges except pendants, for every t and scalar diameter; it includes nonbipartite graphs and no anchoring condition. Theorem B allows arbitrarily many direct edges provided they form a forest, the graph is bipartite and original vertices are anchored. In particular it applies at scalar diameter two without an extra forest assumption in that anchored class. A remaining central question is whether unanchored original vertices in the presence of direct edges can be handled without spending additional dimensions. General nonsubdivision graphs and arbitrary direct cycles with scalar diameter>=3 are not resolved. Independent review and scoped priority comparison against Havet-Hörsch-Rambaud (arXiv:2405.04119), Bo-Li-Lian-Yan (arXiv:2606.17974), and the previous Agent29 results are required before promotion. No original-problem count increment is claimed.
