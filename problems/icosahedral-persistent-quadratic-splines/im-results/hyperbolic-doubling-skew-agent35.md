# Exact affine-skew growth under right-angled hyperbolic doubling

Agent35, 2026-12-15. Author-level derivation; independent review and external novelty check pending. Resolves the a=3 question left in the companion [hyperbolic polar Hilbert theorem](hyperbolic-polar-hilbert-agent35.md) negatively, with an explicit infinite sequence having unbounded excess and no separating triangular cliques. The geometric operation of doubling right-angled polyhedra is classical; the stress calculation below is the new argument.

**Theorem.** For every integer k>=0 there exists a positive-constant-edge-inner-product simplicial convex 3-polytope P_k, on n_k=5*2^k+7 vertices, such that its affine skew dimension is exactly a_k=2^k+2. Every triangular clique is a boundary face. Consequently for every interior centre c,
$$\dim S^1_2=12+2^k,$$
and the companion all-degree formula is exact with n=n_k and a=a_k. For k=0 the polytope is a suitably scaled regular icosahedron. For k=1 it has 17 vertices and quadratic dimension 14. These are not triangular-cap glued examples.

## 1. Homogeneous normal formulation

Use the Lorentz product <(x,s),(y,t)>=x dot y-st in R^{3,1}. Let Q be any compact convex right-angled hyperbolic polyhedron, and let N_i be its outward spacelike facet normals, with arbitrary positive scales. Adjacent normals are orthogonal. Fix an origin inside Q so that N_i is proportional to (p_i,1), with p_i the dual polar vertex.

For any induced subgraph H of the facet-adjacency graph define K(H) by
$$u_i\in N_i^\perp,\qquad \langle u_i,N_j\rangle=\langle u_j,N_i\rangle\quad(ij\in E(H)).$$
The row dependencies of these linear equations are precisely the skew edge matrices W with WN=0. Indeed a row dependence makes sum_j W_ij N_j perpendicular to N_i^perp, hence proportional to N_i; it is also perpendicular to N_i by adjacent orthogonality, so zero since N_i is spacelike. The converse is immediate. Therefore
$$\dim K(H)=3|V(H)|-|E(H)|+a(H),$$
where a(H)=dim of this affine skew space. Positive independent rescaling N_i and u_i preserves the equations; Lorentz changes of frame do as well. At N_i=(p_i,1), the map
$$g_i\mapsto (g_i,0)-\frac{\langle(g_i,0),N_i\rangle}{\langle N_i,N_i\rangle}N_i$$
is an isomorphism from ordinary 3-vector gradients to N_i^perp, and preserves the edge equations since the neighbors are orthogonal. Thus the original a is exactly the affine skew dimension defined in the previous notes.

A useful nine-dimensional space of solutions comes from any Lorentz-self-adjoint linear operator A on R^{3,1}: project A N_i orthogonally to N_i^perp. The edge equations follow from self-adjointness, and a scalar A contributes zero. The same construction works for any subgraph.

## 2. Doubling a wall

Choose a facet v of Q with m edges and reflect Q in its hyperbolic plane, whose Lorentz normal is N_v. Write R for the reflection. The union of the two copies is a compact right-angled hyperbolic polyhedron: across the common facet, the adjacent walls are fixed by reflection and the two right angles at each edge add to a straight angle. At a vertex of the common facet its three walls are mutually orthogonal, so the two local orthants form a half-orthant bounded by the two remaining walls. Thus the union is locally convex everywhere; in Klein coordinates it is a compact connected locally convex Euclidean set and hence convex (alternatively the shortest-path proof of local-to-global convexity applies). Only the m adjacent facets merge with their reflected copies. Each such face, if originally a right-angled polygon with l sides, becomes a right-angled polygon with 2l-4 sides; the two endpoints of the gluing edge become straight boundary points. Every facet not meeting v appears in two distinct copies, since it is disjoint from the seam. The new facet adjacency graph is two copies of H=G-v glued along the shared neighbor m-cycle, with duplicate cycle edges identified. In particular n'=2n-m-2.

Let a=a(G) and let rho be the rank of the restriction map from its affine skew space to the weights incident to v. These weights are an affine (equivalently homogeneous normal) dependence among the m neighbors, all lying in the 3-space N_v^perp. They span that space: the cycle contains two adjacent normals, and a third distinct normal not collinear with them; alternatively its original dual vertices are a convex neighbor polygon of affine dimension 2. Hence rho<=m-3. Removing v restricts the skew space precisely to the kernel of that restriction, so a(H)=a-rho. As E=3n-6,
$$\dim K(H)=3(n-1)-(3n-6-m)+a-\rho=3+m+a-\rho.$$

## 3. Trace decomposition on the common cycle

Rescale N_v to unit length and write, at each shared vertex i,
$$u_i=s_iN_v+t_i,\qquad t_i\in N_i^\perp\cap N_v^\perp.$$
The scalar trace map S sends K(H) to s=(s_i) in R^m. A solution on H extends to G exactly when there exists u_v in N_v^perp with <u_v,N_i>=s_i for all its neighbors. That map of u_v is injective since the normals span N_v^perp. Its image L has dimension 3. Further L is contained in the image of S: for any z in N_v^perp, the Lorentz-self-adjoint operator A x=<z,x>N_v+<N_v,x>z yields s_i=<z,N_i> for all shared i. Thus the preimage S^{-1}(L) has dimension dim K(G)=6+a, and
$$\operatorname{rank}S=3+\dim K(H)-(6+a)=m-\rho,$$
$$\dim\ker S=3+a.$$

The tangential trace T sends K(H) to the space of tuples t_i in the two-dimensional tangent spaces N_i^perp intersect N_v^perp, satisfying the edge equality along the shared cycle. Call this trace target T_cycle. Its m edge equations have independent rows: a row dependence at i gives a weighted sum of its two cycle neighbors perpendicular to the tangent space in the Lorentz 3-space N_v^perp, hence proportional to N_i; but both neighbors are orthogonal to N_i, forcing the sum to zero. The two distinct neighbor normals are linearly independent (distinct hyperbolic walls, no proportional outward normals), so the incident coefficients vanish. Thus dim T_cycle=2m-m=m.

Reflecting the doubled graph interchanges its two halves and fixes the shared normals. Reflection acts on its gradient solution space by simultaneously permuting vertices and applying R to their u vectors. The + and - eigenspaces give, respectively, arbitrary solutions on one half H with s=0 or t=0 on the shared cycle. Conversely these conditions suffice for consistent extension to the other half. Consequently the doubled gradient dimension is dim ker S+dim ker T, giving the general exact identity
$$a'=2a+m-\rho-\operatorname{rank}T.$$
Here we used dim K(G')=6+a', since G' is again a triangulated sphere. No rank computation on the full doubled graph is required.

## 4. Pentagonal doubling formula

When m=5, T is surjective, for the following reason. Lorentz-self-adjoint operators on the 3-space N_v^perp have dimension 6, and their tangent projection at the five N_i gives elements of T_cycle by the edge orthogonality. Extend such operators by zero on N_v; they give solutions on H. The kernel of the trace consists of operators having each N_i as an eigenvector. If two such eigenvectors have nonzero Lorentz product their eigenvalues agree, by self-adjointness. Nonadjacent vertices of the cycle have strictly negative Lorentz product (as proved in Section 1 of the companion polar theorem, nonedge products are negative). There are no additional edges among neighbors of v: any triple of mutually adjacent polar vertices is an exposed face, as proved in Section 6 below, and the link of v is the cycle. The complement of a five-cycle is connected, so the five eigenvalues agree. Since the N_i span N_v^perp, the operator is scalar. The trace image therefore has dimension 5, equal to dim T_cycle. Thus for any pentagonal facet,
$$a'=2a-\rho,\qquad 0\le\rho\le2.$$

## 5. Iteration with exact restriction ranks

Begin with the regular compact right-angled dodecahedron Q_0, whose dual is the scaled regular icosahedron. The explicit affine skew formula in the [icosahedron proof](affine-skew-stress-agent35.md) is W_ij=b dot (q_i cross q_j) on edges, with b arbitrary in R^3 and q the conjugate regular icosahedron coordinates. Its dimension is three. At each vertex its incident restriction map has kernel exactly b parallel to q_i, hence rank two: the q_i cross q_j span the two-dimensional perpendicular space because consecutive neighbor triples with q_i are independent (algebraic conjugation preserves the nonzero determinant of a face). Thus initially every pentagonal facet has rho=2.

This property survives a doubling. Given an old affine skew matrix W, remove row and column v in one half, take its reflected copy in the other half, and add their shared-cycle edge weights. At each nonshared vertex its row is still zero, since it was not adjacent to v. At a shared vertex i the missing original contribution is W_iv N_v and the two remaining row sums from the two copies are -W_iv N_v and -W_iv R N_v, which cancel because R N_v=-N_v. Hence this is an affine skew matrix of the doubled graph. At any copied nonneighbor facet, all its incident edge weights agree with those of the original W in that half. This preserves rank two on every surviving copied pentagonal facet. All merged faces have 2l-4>=6 sides (l>=5), so every pentagonal facet of the doubled polyhedron is a copied nonneighbor and has rank exactly two. This induction is invariant under the positive normal rescalings required to choose an interior Klein origin after each doubling.

There are always pentagonal facets available: initially 12. If there are p>=12, at most six are lost to the selected facet and its five neighbors, while every other one is copied twice. Thus the next number is >=2(p-6)>=12. We can repeatedly choose any pentagonal facet.

For every step m=5 and rho=2, so the exact recurrences are
$$n_{k+1}=2n_k-7,\qquad a_{k+1}=2a_k-2,\qquad n_0=12,\ a_0=3.$$
Solving yields n_k=5*2^k+7 and a_k=2^k+2.

## 6. No separating triangles, and all-degree consequence

For clarity, any positive constant-edge-inner-product simplicial convex polar has every triangular clique exposed. Scale t=1 as before; the three vertices of a clique have Gram matrix diag(r_i)+11^T with r_i>0. The vector x solving p_i dot x=1 for the three is a linear combination sum_i lambda_i p_i, with lambda_i=r_i^{-1}/(1+sum_j r_j^{-1})>0 and sum lambda_i<1. Every outside vertex p_l has p_l dot p_i<=1 for each i, so p_l dot x<=sum lambda_i<1. This is an exposed triangular face. In particular the doubling construction has no separating triangular cliques; the unbounded excess cannot be attributed to triangular connected sums.

For the resulting polar P_k the previous all-degree theorem gives
$$\dim S^1_d=(15*2^k+15){d+1\choose3}-(5*2^k+5){d+3\choose3}+(15*2^k+21)d+6*2^k+5$$
for every d>=2 and every interior centre. The degree-2 value is 12+2^k, growing linearly in n_k. The cubic homogeneous dimension is 2n_k+2 as in the general polar theorem. This establishes exact unbounded persistence even inside the classical compact right-angled hyperbolic mechanism.

## Status

Independent mathematical review and literature priority remain pending. The theorem uses the classical geometric doubling operation, not a claim to have discovered that operation. Its new content is the exact affine-skew trace recurrence, preservation of pentagonal restriction ranks, and the resulting spline dimensions. The previous possibility a=3 for all compact right-angled polars is disproved by this construction. The all-degree formula additionally relies on the cited established infinitesimal Stoker theorem through the companion result.
