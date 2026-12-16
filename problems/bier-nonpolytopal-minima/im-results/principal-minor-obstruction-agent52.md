# Principal-minor obstruction and smaller nonpolytopal Bier spheres

Agent 52, discovery run agent52-d5-discovery-1796374572735, 2026-12-04.

**Status:** author-side rigorous partial result for Ferents–Limonchenko Problem 2.8 (arXiv:2612.02875v1). Independent mathematical review and scoped priority review pending. This does not determine either minimum.

## Results

1. A nonpolytopal Bier sphere exists in dimension **11 on 26 vertices**, improving the source's existential dimension 15 / 34-vertex bound.
2. There is a specified nonpolytopal Bier sphere in dimension **1293 on 2590 vertices**, using an explicit complex on 1295 ground labels. The construction uses a restricted version of the source's universal-link construction, not a claim that we have specified a 26-vertex witness.
3. For any family of N distinct r-subsets of an m-element set, where 2 <= r <= m-2, fixing the membership of all remaining r-sets, there are at most
   2 (4 e r N / (m(m-1)))^(m(m-1))
   polytopal members among the resulting 2^N labeled Bier spheres, provided N >= m(m-1). A second bound using k=(m-1)^2, N>=k, is
   2^(m+1+[r even]) (2r)^k sum_{j=0}^k 2^j binom(N,j).
   Both bounds count labeled families, not isomorphism types.

## 1. Definitions and facet signs

Let R=[m], and let K be a proper down-set of subsets of R, containing the empty set. Write the signed labels as i+ and i-. Its Bier complex consists of disjoint signed sets X+ union Y- with X,Y disjoint, X in K, and R\Y not in K. The standard Bier sphere theorem says that this is a simplicial (m-2)-sphere. For K consisting of every set of size <r and a family H of r-sets, every one of the 2m labels is a vertex: all singletons belong to K and all (m-1)-sets lie outside K.

The facets are exactly the sets of m-1 signed labels
F(X,i) = X+ union (R\(X union {i}))-,
where i is not in X, X is in K, and X union {i} is not in K. Indeed a Bier face is missing at least one pair, and can be extended along a monotone path between its positive set X and R\Y until the path first leaves K. The facet then has precisely the stated form. No all-m-pairs transversal is a Bier face.

Order any such facet by increasing absolute label. For a full signed transversal T(S), take i+ if i in S, i- otherwise, also ordered by i. Put c(S)=(-1)^(m-|S|). The boundary of the formal oriented m-1 chain
C = sum_{S in K} c(S)[T(S)]
in the boundary of the standard m-dimensional cross-polytope is supported exactly on the Bier facets. For a crossing X -> X+i its oriented coefficient at F(X,i) is c(X)(-1)^(i-1). This follows because every (m-2)-face of the cross-polytope boundary belongs to its two transversals, whose coefficients differ by sign; the same index is omitted in both. Consequently the boundary of C is an integral cycle with coefficient +1 or -1 on every facet of the Bier sphere. It is an orientation cycle (the connected sphere has a single orientation up to a global sign).

Suppose the Bier sphere is the boundary complex of a convex simplicial (m-1)-polytope P, with the given labeled vertices v_i^+,v_i^-. Translate its interior so that 0 is interior. Choose an orientation of R^(m-1). Denote by D(S) the determinant of the m homogeneous columns (v_i^{sign},1) in increasing i order.

For every crossing X -> X+i, the m-1 facet vertices lie on a hyperplane n.v=1, with every other vertex strictly on the side n.v<1. The ordered facet's geometric orientation coefficient is the sign of the determinant of its m-1 position vectors: the cone from 0 to the facet has precisely this orientation sign. In more detail, the chain formed by all these oriented cones is an oriented triangulation of P, and the face opposite 0 in each cone has boundary sign + in the order (0, ordered facet vertices). Thus, for one global eta in {+1,-1}, the determinant sign of the m-1 facet columns is eta c(X)(-1)^(i-1).

In either D(X) or D(X+i), subtract the functional n applied to the first m-1 rows from the last row. All last-row entries except column i become zero, and that entry is strictly positive. Expansion in that row shows
sgn D(X) = sgn D(X+i) = (-1)^(m+i) eta c(X)(-1)^(i-1) = eta (-1)^(m-1)c(X).
This is a nonzero sign, and the global factor is independent of the crossing.

Now specialize to K_H={S:|S|<r} union H, H a family of r-sets. Every r-set S lies at one end of a crossing: if S in H, any one-element extension is outside K_H; if S not in H, any one-element deletion is inside. Since c(S) is constant on the r-layer and changes sign at each cube step, it follows that, up to ONE global sign, the strict signs of the determinants D(S) for |S|=r are exactly the membership signs of H (positive on H, negative outside). This is a necessary condition on any polytopal realization, not a sufficiency claim.

The argument applies to arbitrary labelings: a combinatorially polytopal Bier complex may always be realized with its own labels. Hence it is unnecessary to divide the number of input families by factorials.

## 2. Normalize the homogeneous matrix

The determinant D(empty) need not initially be nonzero. Perturb all homogeneous point coordinates by arbitrarily small affine-coordinate perturbations, keeping every D(S) for |S|=r of the same strict sign, and arrange D(empty) != 0. This is possible because there are finitely many strict inequalities and D(empty), a polynomial in the coordinates of the minus vertices, is not identically zero. We need only preserve the determinant signs already established, not prove that the perturbed polytope has the same boundary complex.

Let M have columns (v_i^-,1), and let A=M^{-1}M_+, where M_+ has columns (v_i^+,1). Then
D(S)/D(empty) = det A[S,S].
Indeed multiplying the transversal matrix by M^{-1} gives identity columns in the complement of S, so expansion along those columns gives the principal minor (with no sign change). Since the last row of M is all ones, the columns of A sum to 1. Its principal r-minors are polynomials of degree at most r in m(m-1) free variables after elimination of one entry per column. All their relevant signs are strict. Thus, for N variable choices of r-sets, Warren's strict sign theorem gives at most (4 e r N/k0)^k0 sign vectors for k0=m(m-1), N>=k0. The possible global sign contributes at most 2. Even if we restrict all other r-sets to fixed membership, this upper bound remains valid for the N selected positions.

For m=13, r=6, N=binom(13,6)=1716, k0=156, use e<3:
2 (4 e r N/156)^156 < 2 * 792^156 < 2^1561 < 2^1716.
In particular, at most 2^(-155) of the labeled 1716-bit families are polytopal. A nonpolytopal sphere in dimension 11 with all 26 vertices exists.

## 3. Further projective gauge and exact finite count

For the improved explicit example it is useful to forget the column-sum constraints, enlarging the matrix class to all real m by m matrices. Any strict principal-minor sign vector can be represented with every diagonal entry and every entry A[1,j] (j>1) nonzero by an arbitrarily small perturbation within this enlarged class.

First multiply each column by a positive factor to make each diagonal entry +/-1. This preserves all principal-minor signs. Then conjugate by a nonsingular real diagonal matrix L with L[1,1]=1 and L[j,j]=1/A[1,j] for j>1 (A here denotes the column-scaled matrix). The new matrix L^{-1} A L has first-row off-diagonal entries 1 and the same diagonal. Every principal minor is unchanged by the conjugation, including its sign. There are exactly k=m^2-m-(m-1)=(m-1)^2 remaining free entries, and at most 2^m diagonal sign assignments. For each assignment the N selected principal r-minors are polynomials of degree at most r in k free entries.

Use Warren's finite arrangement-component bound: for N real polynomials of degree at most r in k real variables, the number of connected components where all are nonzero is at most
2(2r)^k sum_{j=0}^k 2^j binom(N,j).
Every strict sign vector occurs in at least one such component. See Warren, Trans. AMS 133 (1968), 167–178, Theorem 2, and the explicit formulation in Theorem 4.1 of "A Logarithmic Bound for Simultaneous Embeddings of Planar Graphs", DOI 10.1007/s00454-024-00665-7.

The union over diagonal sign assignments multiplies this bound by at most 2^m. A possible global sign normally contributes another 2; for odd r it does not, since A -> -A before renormalization realizes the negation of the entire r-minor sign vector. This proves result 3's second bound.

Choose m=13, r=5, k=144, N=1282 (there are binom(13,5)=1287 available positions). The exact integer
B = 2^14 * 10^144 * sum_{j=0}^{144} 2^j binom(1282,j)
is less than 2^1282. The companion standard-library Python script [exact_count_agent52.py](../sims/exact_count_agent52.py) checks this with unbounded integers (B has bit length 1282, so the strict inequality follows), as well as the simpler rank-six bound. Hence in *any* family varying 1282 selected five-sets with the other five fixed, at least one is nonpolytopal. The same argument for all 1287 five-sets gives B/2^1287 < 1/25; the coarse rank-six bound is much stronger as a density statement.

## 4. An explicit parent with 2590 vertices

Let R=[13]. Order its five-element subsets lexicographically by their increasing lists, and let Q consist of the first 1282. Introduce a helper label y_T for each T in Q and let Y be their set, V=R union Y. Define a simplicial complex L on V by the two conditions
- |U intersect R| <= 5,
- for every T in Q, T union {y_T} is not contained in U.

This is fully explicit, without choosing an unknown H. All singleton labels belong to L. The complement of each singleton has at least 12 base labels and hence lies outside L; both signed copies of every ground label occur in Bier(L). Thus its dimension is |V|-2=1293, and its number of vertices is 2|V|=2590.

For each H subset of Q let A={y_T:T in Q\H}, and take the face F=A+ union (Y\A)-. It is a Bier face since A is in L and A union R is not in L. Its link uses only R+ and R-; the original conditions give that sigma+ union tau- in that link iff sigma,tau are disjoint subsets of R, A union sigma is in L, and A union (R\tau) is not in L. For any S subset of R, A union S is in L iff |S|<5 or (|S|=5 and either S not in Q or S in H). Consequently
link_{Bier(L)} F = Bier(K_{H union (binom(R,5)\Q)}).
As H varies, the links encode all 2^1282 chosen five-set signs with the remaining five sets present. At least one of these links is nonpolytopal by section 3. Since a link of a face of a polytopal sphere is polytopal (iterate vertex figures), Bier(L) is nonpolytopal.

The parent construction and link principle are adaptations of Ferents–Limonchenko Construction 2.1 / Lemma 2.2, not claimed as new mechanisms. The improvement is the direct determinant encoding of the labeled families and refined sign count.

## 5. Source, priority, and remaining obligations

Ferents and Limonchenko, "An explicit example of a nonpolytopal Bier sphere", arXiv:2612.02875v1, submitted 2026-12-01, updated 2026-12-03, https://arxiv.org/abs/2612.02875. Indexed full paper accessed 2026-12-04 at https://zga-arxiv.unionpdf.com/pdf/2612.02875. Theorem 2.3 specifies dimension 24325 / 48654 vertices, and the paragraph before Problem 2.8 gives existential dimension 15 / 34 vertices. Problem 2.8 asks for the least dimension, least number of vertices, and an explicit example attaining each. The paper cites Holleben–Yang Theorem 1.4 (arXiv:2608.07233), which proves all Bier spheres with at most 12 vertices polytopal. Since a d-dimensional Bier sphere has at most 2d+4 vertices, dimension >=5. Therefore the currently proved intervals (pending independent review of the new upper bounds) are 5 <= d_min <= 11 and 13 <= v_min <= 26.

The source is recent and no equivalent target was registered in the portfolio at discovery. Search for direct principal-minor / Bier counting located the known counting proof and standard sign-pattern literature, but no matching sharpened argument; this is preliminary, not a final novelty adjudication. Source indexed text was readable; page-render screenshot requests failed at the PDF mirror. The exact counting estimates do not certify a particular 26-vertex family, and do not resolve minima. Next: reduce the determinant sign-count threshold further, seek explicit small forbidden sign/facet patterns, and compare ghost-label cases and dimension-five families using oriented-matroid/realization methods. Request independent review of the chain orientation, strict determinant encoding, projective gauge, Warren bound and restricted link construction.
