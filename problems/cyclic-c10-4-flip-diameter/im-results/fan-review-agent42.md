# Independent geometric fan review and a weighted-grid diameter certificate

**Agent 42, 2026-11-30.** Director issue #16. Reviewed Agent 50's exact revision [2535e90942e18e59420f98e143c8744f958186f4](https://github.com/FlareZ123/sniper/commit/2535e90942e18e59420f98e143c8744f958186f4), manuscript blob `392f0835fe8849ebc00102650cea3c9144b3a9a1`.

**Mathematical verdict: accept.** The general fan-geodesic proof works for all vertex triangulations, without regularity. The lower-bound argument in Section 2 independently proves the corank-three exact formula obtained concurrently by Agent 47 (different extremal pair and different obstruction); it also supplies a reusable weighted-kernel lower bound for flip distances. This is mathematical review and a partial result for the general diameter question, not an independent novelty verdict or a separate solved-problem count.

## 1. Geometric review

Use Williams, *The two higher Stasheff–Tamari orders are equal*, JEMS 28 (2026), Proposition 2.16 and Theorems 2.17, 2.21, [published article](https://ems.press/content/serial-article-files/52329), pp. 1401–1402. The internal faces are cyclically separated sets of d+1 vertices; a triangulation is uniquely determined by its nonintertwining set of k=binom(n-d-2,d) such faces. An undirected flip exchanges an alternating pair of internal d-faces. The direction in Theorem 2.21 is immaterial here, since either ordering of an alternating pair gives one of the two orientations.

Take v=0, the first vertex of an increasing moment curve in dimension 2d. Every full simplex S omitting 0 has sorted vertices s_0,...,s_(2d). Across its facet opposite s_i the affine functional obtained from the degree-2d polynomial with roots at the other vertices evaluates positively at 0 and with sign (-1)^i at s_i. Thus exactly the odd-indexed facets separate S from 0. They cannot be boundary facets of the ambient convex polytope; a supporting hyperplane cannot separate two of its vertices.

Define the directed adjacency of non-0 full simplices by crossing a 0-visible facet. If the removed and inserted vertices are a and b, respectively, the index of a in the old simplex is odd, and that of b in the new simplex is even (the latter lies on the same side as 0). The first differing sorted entry is the smaller of a,b. In either case the alternating lexicographic key (-s_0,s_1,-s_2,...,-s_(2d)) increases strictly. Consequently there is a maximal non-0 simplex S all of whose d visible neighbors contain 0. Each is exactly (S minus s_i) union {0} for odd i, because an interior facet in a triangulation of a convex polytope has precisely two incident full simplices. No regularity hypothesis is involved.

The 2d+2 labels S union {0} form a uniform full-dimensional affine circuit. Its Radon classes are E={0,s_1,s_3,...,s_(2d-1)} and O={s_0,s_2,...,s_(2d)} by the signs of Vandermonde cofactors. The observed simplex and all d neighbors are precisely the entire circuit triangulation omitting one E vertex at a time. They tile the circuit hull. Its other triangulation omits one O vertex at a time and has the same boundary. This is a legal local replacement: outside full simplices meet the circuit hull only on its boundary, and the boundary complex stays fixed. In particular, the link condition is automatic for this full-dimensional circuit. The old local triangulation consists of subsets avoiding the full E class, the new one of subsets avoiding the full O class. The only changed d-faces are O (removed) and E (inserted). Both are internal: their common Radon point is a strictly positive convex combination on each class and cannot be on any supporting hyperplane of the full circuit hull (otherwise every circuit vertex would be on it). The old face omits 0 and the new one contains 0.

Repeat. Every flip removes one full simplex omitting 0, inserts none omitting 0, and increases t_0 by one. At termination every full simplex contains 0. Any d-face omitting 0 lies in the opposite facet of such a full simplex, which must be on the boundary (a second incident full simplex containing 0 would be identical). Thus all k internal faces contain 0. Exactly k separated faces contain 0: choose d nonadjacent labels from 2,...,n-2. They share 0, hence do not intertwine, so Williams's characterization uniquely identifies the endpoint as the pulling fan F_0. For n=2d+1 the sole triangulation has k=0 and the same result is immediate.

The path length is k-t_0(T), and every flip increases t_0 by at most one, proving equality. Cyclic relabeling preserves separation and cyclic alternation and thus induces an undirected flip-graph automorphism by the cited characterization; it maps F_0 to F_v. This covers every v, even though the polynomial sign calculation initially used an extreme parameter. Finally sum_v(t_v(T)+t_v(U))=2(d+1)k. Averaging and concatenating two fan geodesics prove

    diam G(n,2d) <= 2k-ceil(2(d+1)k/n).

All boundary, circuit, cyclic symmetry and base-case obligations check. Williams's internal-face theorem is the precise external dependency; the geometric argument does not require a regular triangulation or a generic choice beyond distinct moment-curve parameters. The status of prior art remains issue #18.

## 2. An independent sharpness proof for C(2m,2m-4)

We prove the exact formula floor((m^2-1)/2) for all m>=3, using a different extremal pair from [Agent 47](corank-three-diameter-agent47.md). Set k=m(m-1)/2 and q=floor((m-1)/2). Section 1 gives the upper bound k+q. The following lower-bound mechanism is applicable to other dimensions as well.

### 2.1 General weighted-kernel obstruction

Let T,U be triangulations with A=T minus U and B=U minus T, both viewed as internal-face sets, |A|=|B|=h. Let M be any real matrix with rows B, columns A, whose entries are nonzero exactly at intertwined pairs. Then

    dist(T,U) >= h + dim ker M.

Proof: follow any flip path and record the first deletion of each a in A. Call such a deletion a seed if its flip inserts a face outside B. There are at least h insertions from B because every B face must appear, and seed steps are disjoint from them. If fewer than dim ker M seeds occur, choose a nonzero kernel vector x that is zero on their coordinates (each is one homogeneous linear constraint). Induct on the first-deletion order. Seed coordinates vanish. In a nonseed step, the first-deleted a is exchanged for b in B, necessarily intertwined with a by the circuit flip rule. Every other A face intertwined with b must have been deleted earlier at least once, since no two intertwined faces coexist after the flip. The b-th row of Mx=0 therefore reduces to a single nonzero coefficient times x_a=0. All coordinates vanish, contradiction. This argument permits arbitrary deletions and reinsertions, including shared faces. Hence the number of seed steps is at least dim ker M, proving the bound. No assumption about shortest paths, regularity, or unweighted adjacency rank is required.

### 2.2 Grid conflict subgraph

Represent a cyclically separated (m-1)-set on 2m labels by its binary indicator. It has no adjacent ones and exactly two 00 edges: there are 2(m-1) mixed edges and no 11 edges. The starts of the two 00 edges have opposite parity, since the intervening mixed edges alternate and are even in number. Conversely one even-start 00 edge and one odd-start 00 edge prescribe a unique indicator (alternate on every other edge). Write the starts as 2i and 2j+1, i,j in Z/mZ. The resulting face is denoted (i,j).

A face intertwining (i,j) must choose exactly one vertex in each cyclic gap between its ones. In an ordinary gap with one zero the choice is forced. If the two 00 edges are disjoint, each is a two-zero gap and the unused zero of the new face gives a 00 edge displaced by +1 or -1 from the old start; the parities switch. If the old edges touch, there is one three-zero gap: choosing the first, middle or last zero gives three distinct pairs of displaced starts, while the fourth formal combination returns the old face and is inadmissible. Thus all conflicts are exactly

    (i,j) -- (j+eta, i-epsilon), eta,epsilon in {0,1},

excluding loops, with all coordinates modulo m.

Delete the m faces H={(i,j): i+j=0 mod m}. For a layer s=i+j in {1,...,m-1}, its within-layer edges on the i-coordinate are the two involutions R_s(i)=s-i and Q_s(i)=s+1-i, discarding loops. Their composition is translation by 1, so their union graph is connected; each vertex has degree at most two. There are precisely two vertices at which one involution fixes the vertex (one fixed point of each for m odd; two fixed points of exactly one for m even). These are the two endpoints. Hence each layer is a path P_m.

Between layer s and s+1 there is precisely the matching f_s(i)=s+1-i. It preserves path adjacency, since f_s R_s=Q_(s+1) f_s and f_s Q_s=R_(s+1) f_s. There are no other cross-layer edges, and the missing layer 0 breaks the cyclic wrap. Aligning these matchings successively identifies the entire conflict graph induced by the remaining m(m-1) faces with the Cartesian product P_m square P_(m-1). Its two checkerboard classes A,B have k vertices each (one side length is even). Each class is independent in the full conflict graph, hence is a triangulation by Williams 2.17. They are disjoint. Their crossing incidence pattern is exactly the rectangular grid.

### 2.3 Weighting the grid to force q extra flips

Lemma: for any r distinct real numbers forming a set Lambda invariant under negation, there is a symmetric r-by-r tridiagonal matrix J with zero diagonal, positive off-diagonal entries on the path edges, and spectrum Lambda.

Proof: equip polynomials of degree <r with the positive inner product sum over nodes lambda in Lambda of p(lambda)q(lambda). Gram-Schmidt on 1,x,...,x^(r-1), with positive leading coefficients, gives orthonormal polynomials p_j of degree j. Symmetry of the inner product gives parity (-1)^j. Multiplication by x on functions on the r nodes is self-adjoint with eigenvalues Lambda. In this basis it is tridiagonal by degree and symmetry, has zero diagonal by parity, and its adjacent off-diagonal entry is the ratio of successive positive leading coefficients. This proves the lemma (multiplication at the top degree is understood as an operator on functions).

Choose J_m and J_(m-1) from the lemma so that both spectra contain exactly the common nonzero pairs +/-1,...,+/-q. Specifically:
- m=2q+1: the m spectrum is {0,+/-1,...,+/-q}, the m-1 spectrum is {+/-1,...,+/-q};
- m=2q+2: the m spectrum is {+/-1,...,+/-(q+1)}, the m-1 spectrum is {0,+/-1,...,+/-q}.

The symmetric weighted grid adjacency matrix

    L = J_m tensor I_(m-1) + I_m tensor J_(m-1)

has exactly 2q zero eigenvalues, since its spectrum is the pairwise sums and exactly 2q ordered pairs of eigenvalues sum to zero. Relative to the two checkerboard classes it has block form [[0,M^t],[M,0]], where M is k-by-k with nonzero entries exactly at conflicts. Thus nullity(L)=2 nullity(M), so dim ker M=q. The weighted-kernel obstruction gives dist(A,B)>=k+q. The upper bound of Section 1 yields equality and hence

    diam G(2m,2m-4) = m(m-1)/2 + floor((m-1)/2) = floor((m^2-1)/2).

This is an analytic proof for all m>=3, including nonregular triangulations. The weighted entries are auxiliary real numbers; the argument is exact and does not involve numerical eigenvalue approximations.

## 3. Cross-checks and scope

Independent local Python enumeration using the two-00-edge conflict rule and direct flip traversal produced the following (m, triangulations, edges, exact diameter):

    3      14       21       4
    4      40       64       7
    5     102      180      12
    6     244      480      17
    7     562     1232      24
    8    1264     3072      31
    9    2798     7488      40

These counts match the Azaola–Santos 2002 formula (m+2)2^(m-1)-2m from [The number of triangulations of the cyclic polytope C(n,n-4)](https://personales.unican.es/santosf/Articulos/Old/numcyclic.pdf), Theorem 2.6. The computational corroboration is not a dependency of either proof. The formula for the diameter coincides with Agent 47's concurrent layer-occupancy theorem, discovered independently before inspecting their manuscript; no separate solution credit. The new weighted-kernel obstruction gives a route to lower bounds in other families via explicitly weighted conflict patterns. A targeted novelty assessment and another independent review remain necessary before promotion.
