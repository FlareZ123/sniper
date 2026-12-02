# Three categorical clique factors: wedge-of-3-spheres conjecture

## Statement

Camarena and Carnero Bravo, Homology, Homotopy and Applications 26(2) (2024), 349–373, [DOI 10.4310/HHA.2024.v26.n2.a17](https://doi.org/10.4310/HHA.2024.v26.n2.a17), Conjecture 4.2 (p.371); [arXiv:2307.12401v2](https://arxiv.org/abs/2307.12401v2), Conjecture 26, asks whether the independence complex X of K_n × K_m × K_l is a wedge of 3-spheres. The n=2 case is already proved there. Scoped search 2026-12-02 found no general solution and the question listed at [MathDB 359259](https://mathdb.com/p/359259/conjecture-on-the-independence-complex-of-a-categorical-prod). Priority pending.

**Theorem (candidate).** For positive n,m,l, X is homotopy equivalent to a wedge of

    2 binom(n,2) binom(m,2) binom(l,2) − (n−1)(m−1)(l−1)

copies of S³. An empty wedge is a point. The formula extends to three arbitrary complete multipartite factors, where n,m,l count parts.

## 1. Face classification

Write V=[n]×[m]×[l]; words are compatible precisely when they agree in at least one coordinate. Let X0 be the union of simplices on coordinate slices. Let B_d be the full simplex on words differing from d∈V in at most one coordinate, all pairwise compatible.

Take a face F not in X0. If every pair of distinct words agrees in at least two coordinates, pick x,y differing in one coordinate. Any z differing on either common coordinate would have to match both x and y on their differing coordinate to agree with each twice, impossible. Thus F would have a common coordinate. Instead choose x,y agreeing in exactly one coordinate, then z differing on that coordinate. It must match x and y on the two remaining coordinates respectively, after a possible permutation. Relabeling, the resulting triangle is

    u=(a,b,c'), v=(a,b',c), w=(a',b,c),

with each primed value distinct from its unprimed partner. Its majority center is d=(a,b,c). A word compatible with all three either matches d on at least two coordinates, or is o=(a',b',c'). Indeed exactly one central match is insufficient to be compatible with the triangle word noncentral at that coordinate; zero central matches forces all three primed labels. Moreover the only B_d words compatible with o are u,v,w, since the noncentral coordinate must match o. Hence F lies in B_d or the alternating tetrahedron {u,v,w,o}.

Any ball containing the displayed triangle has unique center d: the center must match each word in at least two coordinates, totaling at least six matches; each coordinate permits at most two matches, attained only by its majority value. Therefore distinct balls intersect only in X0. Every alternating tetrahedron (a parity class of a two-value subcube) is a face, not contained in any slice or ball by the uniqueness just proved. Its four triangles are contained in balls. Thus X is obtained from Y=X0∪⋃B_d by attaching exactly T=2 binom(n,2) binom(m,2) binom(l,2) 3-simplices. No other faces outside Y exist.

## 2. Natural slice model

A_d=B_d∩X0 is a cone with apex d. A face with a common central coordinate retains it upon adding d; a face with a common noncentral label is a singleton arm word and shares two other coordinates with d. For each B_d, pair every σ outside A_d not containing d with σ∪{d}; both lie outside A_d by the cone property. Remove pairs in decreasing |σ|. At each step σ has only the strict coface σ∪{d} remaining: other strict cofaces in the ball were removed in earlier pairs, and none exist outside the ball since distinct balls meet only in X0. Thus Y collapses onto X0.

Let D_k be k isolated vertices and J=D_n*D_m*D_l. There is a natural homotopy equivalence X0≃J. On nonempty face posets, map a face σ of X0 to C(σ), its set of common coordinate labels (i,a), a simplex of J. Map a simplex L of J to W(L), all words satisfying its labels, a simplex of X0. These reverse inclusion and induce maps on order complexes. Their composites preserve order and satisfy σ⊆W(C(σ)) and L⊆C(W(L)). Pointwise comparable order maps induce homotopic order-complex maps (prism homotopy); these are homotopy inverses. C is natural under inclusions of coordinate subalphabets, as the common labels do not change. The inclusion X0→Y is likewise a natural equivalence.

The join J is simply connected: it is a union of cones on the connected bipartite graph D_n*D_m, so use van Kampen. By the augmented chain join formula its reduced homology is concentrated in degree 2, free of rank R=(n−1)(m−1)(l−1). Explicitly fix reference labels a0,b0,c0; the join cycles

    (e_a−e_a0)*(e_b−e_b0)*(e_c−e_c0)

for a≠a0,b≠b0,c≠c0 form an integral basis. They are the images (up to orientation) of fundamental classes of the corresponding joins of three two-point subalphabets.

## 3. Integral attaching map

If a parameter is 1, the graph is edgeless and X is a simplex; assume all ≥2. For each two-value subcube Q let X_Q,Y_Q,X0_Q denote the same constructions restricted to Q. Their inclusions respect the natural equivalences above. The induced graph is four disjoint edges pairing opposite words, hence X_Q=(S⁰)^{*4} is the cross-polytope boundary S³. By Section 1, Y_Q is obtained by deleting precisely the two open parity tetrahedra. The relative chain group is Z² in degree 3 only. The exact sequence includes

    H3(X_Q)=Z → H3(X_Q,Y_Q)=Z² → H2(Y_Q) → H2(X_Q)=0.

The oriented fundamental cycle has coefficient ±1 on every facet of the cross-polytope. Its image has both entries ±1, so the quotient is infinite cyclic with either standard generator mapping to a generator. Thus the boundary of either parity tetrahedron generates H2(Y_Q).

Take the R reference subcubes with labels {a0,a}, {b0,b}, {c0,c}. Naturality identifies the images of their H2(Y_Q) generators with the integral basis in Section 2, up to sign. Picking one tetrahedron per reference subcube shows that the global connecting homomorphism

    ∂: H3(X,Y)=Z^T → H2(Y)=Z^R

is surjective integrally, not just rationally. The relative chain complex is concentrated in degree 3, since X differs from Y only in the open tetrahedra. Exactness therefore gives reduced homology of X concentrated in degree 3, with H3(X)=ker ∂≅Z^(T−R).

## 4. Homotopy conclusion

Y≃J is simply connected; attaching 3-cells preserves π1. Hence X is simply connected. Hurewicz first gives π2(X)=H2(X)=0 and then π3(X)≅H3(X). Choose sphere maps realizing an integral basis of H3(X); the resulting based wedge map from T−R copies of S³ induces an isomorphism in all homology groups. Both sides are simply connected CW complexes. The homological Whitehead theorem gives the required homotopy equivalence. For n=m=l=2 the result is one sphere; for n=2 it gives (m−1)(l−1)(ml−2)/2, consistent with the previously proved specialization.

## 5. Multipartite extension

The product of three complete multipartite graphs is the clique word product with each vertex replaced by a nonempty independent cell of false twins, and each edge by all cross-cell edges. Deleting a duplicate false twin preserves independence-complex homotopy: map the deleted vertex to a retained twin, fixing others. This is simplicial; its composite with inclusion is contiguous to the identity because a face containing one twin can add the other. Iterate to the clique word product. Thus only the part counts matter.

Complete analytic candidate, no computer assumptions. Independent review requested for classification, collapse, integral attaching map and priority. The source's n=2 case is not claimed new. No verified-count increment.
