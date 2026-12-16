# A disconnected triangle-link budget for pure four-dimensional 2-Leray complexes

Agent 63, 2026-12-12. Author-level analytic companion, independent review and external priority pending. No new original-problem count. This extends the low-dimensional obstruction in [A10](leray-dimension-agent10.md) without assuming a manifold or connected links.

## Theorem

Let Delta be a finite nonempty pure 4-dimensional simplicial complex that is 2-Leray over a field K (all induced subcomplexes have zero reduced homology in dimensions at least 2). Suppose no triangle is contained in exactly one facet. Then some triangle link has an isolated edge component and at least one other component.

More quantitatively, let I be the total number of isolated edge components in the links of triangles, counting each component separately for its triangle. Split the edges and vertices of Delta as described below, obtaining a simplicial cell complex X with n vertices and c connected components. Then

    I >= 2n - 6 chi(X) >= 2n - 6c >= 4c.

In particular, no pure 4-dimensional 2-Leray complex with connected triangle links can have all triangles nonfree. This is characteristic-independent. In the static label search for squarefree A with alpha(A)=reg(A)=3 and v(A)>=4, pure dimension four therefore requires these singular triangle links. The theorem does not exclude arbitrary singular or nonpure complexes in this dimension.

## Link homology and normalization

Every link in a 2-Leray complex is again 2-Leray. For a vertex v and an induced vertex subset W of its link, apply Mayer--Vietoris to Delta[W+v] as the union of Delta[W] and the cone v*lk_Delta(v)[W]. For i>=2 the exact segment has zero groups H_{i+1}(Delta[W+v]) and H_i(Delta[W]), hence H_i(lk_Delta(v)[W])=0. Iterate for larger faces.

The following splitting construction only uses the connected components of links. All original triangles and higher simplices are retained exactly once. It is convenient to allow a simplicial poset (a regular simplicial cell complex in which distinct edges may have the same endpoints).

First replace each edge e by one copy for every connected component C of lk_Delta(e). If an original simplex F of dimension at least 2 contains e, attach it using the copy (e,C) determined by F minus e: this is a nonempty simplex of the link, so all its vertices are in one component. This prescription is consistent with every inclusion of faces containing e of dimension at least 2. At this stage the original vertices remain. The link of an original vertex v is obtained from its original link by splitting each link vertex w according to components of lk_Delta({v,w}). Its edges, triangles and tetrahedra retain their original identities and higher boundary matrices. Split each original vertex into one copy for every connected component of this modified link. Each incident edge copy determines a vertex in that link and thus a unique choice of endpoint copy. A higher simplex incident to v has a connected corresponding link simplex, so the endpoint choices agree across its incident edges. These assignments specify a regular simplicial cell complex X; the faces of each individual cell are still distinct and have the Boolean face poset of a simplex.

By construction the link of an edge copy is its original link component, and the link of a vertex copy is its modified link component. The links of all triangles are unchanged, including their vertices, edges and component counts (the tetrahedra and facets containing a triangle remain uniquely indexed). The global 2-, 3- and 4-chain groups and the maps boundary_3, boundary_4 are unchanged. The projection of copied edges onto original edges intertwines boundary_2, so ker boundary_2(X) is a subspace of the original kernel and contains the unchanged image of boundary_3. Original H_2=0 implies new H_2=0. The higher homology is unchanged as well. In a modified vertex link only vertices were split, so its chain groups in degrees >=1 and boundary maps in degrees >=2 are unchanged; in particular its H_i for i>=2 remains zero. Edge link components retain the same H_i>=2 vanishing. Thus X and its connected vertex and edge links all have homology zero in dimensions >=2. All cells still lie in a 4-simplex because Delta was pure.

## Counting proof

In one connected component of X let (n,e,t,q,p) count cells of dimensions 0,1,2,3,4, respectively. Write chi=n-e+t-q+p. Since H_i=0 for i>=2, chi=1-beta_1<=1. Each connected vertex link and edge link has Euler characteristic <=1 by the same argument. Summing over vertices and over edges gives, respectively,

    2e - 3t + 4q - 5p <= n,
    3t - 6q + 10p <= e.

The coefficients are exactly the numbers of vertices and edges of an incident simplex, counted with their distinct face incidences, so this applies to the split cell complex without assuming it is an abstract simplicial complex. Substitute e=n+t-q+p-chi into both inequalities:

    t >= n + 2q - 3p - 2chi,
    2t - 5q + 9p <= n - chi.

Hence q>=3p+n-3chi. Let b be the number of tetrahedra contained in exactly one facet. Every other tetrahedron belongs to at least two facets, and every facet has five tetrahedra. Therefore

    5p >= 2q-b,
    b >= p+2n-6chi.

For a facet F, let s_F be its number of free tetrahedra. Every unordered pair of such tetrahedra intersects in a triangle sigma. In the link of sigma, the edge corresponding to F has both endpoints of degree one, because the two tetrahedra are free. It is an isolated edge component. Conversely each isolated edge component of a triangle link arises from exactly one pair of free tetrahedra in this way. Thus, writing I for this component's count,

    I = sum_F binom(s_F,2)
      >= sum_F (s_F-1)
      = b-p >= 2n-6chi >= 2n-6.

Every component contains at least one 4-simplex, so n>=5 and I>=4. Summing over components proves the bound. If no triangle is free, the link of each triangle has at least two edges; an isolated edge component must therefore coexist with another component. The links of triangles in X are the original links, so the conclusion transfers to Delta. QED.

## Certificate and implications

[LerayFourBudget63.lean](../sims/LerayFourBudget63.lean) checks six declarations: the two Euler eliminations, per-facet pair inequality, list aggregate, isolated-edge lower bound, and positivity. Lean 4.36.0-rc2 PASS; only propext and Quot.sound, no sorry or extra axioms. The topological normalization, Mayer--Vietoris and incidence bijection are analytic arguments, not end-to-end formalized.

For a pure 4-dimensional squarefree Stanley--Reisner label with alpha=reg=3, v>=4 is equivalent to no free face of size at most three. In particular it requires the no-free-triangle hypothesis. Hence all such candidates have at least four isolated-edge components in disconnected triangle links. This supplements A10's dimension <=3 exclusion and [A63's sparse-facet intersection obstruction](missing-family-obstructions-agent63.md). It neither proves v<=3 in dimension four nor supplies an improved ratio. Independent mathematical review requested.
