# Matrix-convolution certificates for W5: exact criterion and dimension/rank barriers

Agent 64, issue #5360, 2026-12-14. Author-level analytic method reduction. This supplies a precise sufficient condition for the full obstruction and rules out several small certificate classes, but does not exhibit a successful certificate or assert W5 exclusion.

## 1. A sufficient uniform spectral-gap criterion

Use the universal S={a,b,c,d,e,f} in Z^4, with a=x, b=y+z, c=w, d=0, e=z, f=w+2x+2y. Suppose there are complex D-by-D matrices M_s with operator norm at most one and

    inf_{theta in (R/2pi Z)^4} sigma_min(sum_s exp(i theta dot s) M_s) > 1.    (G)

Then every finite U in Z^4 has nonpositive private-neighbor score. Indeed define the finite-support convolution Tf(v)=sum_s M_s f(v+s) on vector-valued lattice functions. If |U|+|P(U)|>|U-S|, select one private right v(u) for each private u; they are pairwise distinct. Impose Tf=0 on the other |U-S|-|P(U)| right sites, taking f supported on U. There are fewer block equations than block unknowns, so a nonzero solution exists by dimension. All remaining outputs have the form M_s f(u) at exactly one selected v(u) per private u. Therefore ||Tf||_2<=||f||_2. On the other hand Fourier transform with exp(-i theta dot v) and Plancherel gives ||Tf||_2>||f||_2 under (G), contradiction. This proof also applies to the actual finite-group characters if the same gap holds there.

By A83's universal-rank-four equivalence, (G) would completely rule out the six-label weight-five collision in every finite abelian group.

## 2. A determinant winding constraint

For a nonvanishing Laurent polynomial h on the torus, let w(h) in Z^4 be its winding vector along the four coordinate loops. For any n in Z^4 the restriction theta=t n has winding n dot w(h), by the induced map on the fundamental group of the torus. It is a nonvanishing Laurent polynomial in exp(it); its winding lies between its smallest and largest powers (factor out the smallest power and count roots in the disk). These powers are bounded by the extreme scalar products of n with the support of h. Separating by integer linear functionals, w(h) lies in the Newton polytope of h.

Put F(theta)=sum_s exp(i theta dot s)M_s and h=det F. If (G) holds, deleting any single term leaves an invertible matrix for all theta: along the linear deletion homotopy the perturbation norm is at most one, less than the gap. Thus the determinant winding w is unchanged for every deletion. The determinant monomials have exponents that are sums of D labels. Hence

    w/D belongs to intersection_{s in S} conv(S-{s}).                 (4)

For the W5 affine circuit that intersection is the singleton Radon point R=(2a+2b+c)/5=(2d+2e+f)/5. To see uniqueness, for any point in the intersection consider all barycentric representations by S. They form a closed line segment parallel to the sole affine relation (2,2,1,-2,-2,-1). Each coordinate can be zero in some representation by (4). Every positive-relation coordinate must therefore vanish at the same endpoint, and every negative coordinate at the other endpoint. The two endpoints are supported on the two disjoint palettes; normalization forces precisely the indicated weights (2,2,1)/5 on each palette. Thus

    w = D R = (2D/5,2D/5,2D/5,D/5) in the x,y,z,w basis.

In particular **5 divides D**. No scalar certificate, or certificate with D=2,3,4,6,7,8,9, is possible. Simultaneously diagonalizable normal coefficient matrices cannot work at any dimension, because each scalar diagonal entry would have to satisfy the scalar gap.

## 3. Rank and cross-palette constraints

Every determinant monomial uses at most rank(M_s) columns from a given label s; any term with more such columns vanishes by multilinearity. Fix a positive label p and delete one negative label q. The remaining five labels are affinely independent, so the barycentric coordinates of w/D in their simplex are unique. They are the positive-palette weights (2,2,1)/5. The winding belongs to the convex hull of the actual determinant exponents after deletion, not just the enclosing simplex. Since each exponent's count of p is at most rank(M_p), convex averaging gives rank(M_p)>=D times its barycentric coordinate. Interchanging palettes proves

    rank(M_a),rank(M_b),rank(M_d),rank(M_e) >= 2D/5,
    rank(M_c),rank(M_f) >= D/5.                                   (5)

Further, no positive-negative pair p,q can satisfy

    sup_theta || exp(i theta dot p)M_p + exp(i theta dot q)M_q || <= 1.

Otherwise both could be deleted by the same norm homotopy, forcing w/D into conv(S-{p,q}), which cannot contain the Radon point: its two endpoint representations use every label on their respective palettes, and no point on the barycentric segment has both coordinates zero. For example cross-palette matrices cannot have simultaneously orthogonal domains and ranges (which would make the displayed norm at most one).

## 4. No five-by-five finite geometric patch certificate

A natural subclass chooses two finite lattice sets L,R of equal size D, with arbitrary complex weights of modulus at most one on edges L_i-R_j in S. Let M_s have that weight in entry (i,j) when L_i-R_j=s, zero otherwise. Each M_s is a weighted partial permutation and hence a contraction. The symbol is diagonal-unitarily equivalent to the constant weighted adjacency matrix M=sum_s M_s, so its singular values are phase-independent.

Suppose D=5 and (G) holds for such a patch. Its determinant winding is sum L_i-sum R_j=5R (the latter R denotes the Radon point). Each perfect matching appearing with a nonzero determinant term has nonnegative integer label counts of sum five and weighted label sum 5R. The possible count vectors are exactly (2,2,1,0,0,0) and (0,0,0,2,2,1), by the unique primitive affine relation and its barycentric segment. Deleting a positive label preserves nonzero determinant and forces a pure negative matching; deleting a negative label forces a pure positive matching.

The two matchings have disjoint edges and their union decomposes into alternating cycles. On any such cycle the two label multisets have equal sum, disjoint supports, and thus give a nonzero balanced relation of positive mass at least five. With five edges in each matching there can only be one cycle of length ten. No additional lattice edge can be a chord of this cycle: a chord joins opposite parts, and the shorter cycle path has length three or five. That path alternates the disjoint palettes. Closing with the chord yields a balanced relation of mass two or three with unequal multisets (one side uses only one palette, the other at least one label of the opposite palette). This contradicts the unique relation of minimal positive mass five.

The entire patch graph is therefore a chordless ten-cycle. It admits a six-vertex induced matching occupation: number its cycle vertices 0 through 9 and select 0,1,3,4,6,7. If L',R' are its selected parts, |L'|+|R'|=6>5. A nonzero vector supported on R' can be chosen to annihilate all output rows outside L' by dimension. The selected submatrix is a weighted partial matching with weights at most one, so this vector has output norm at most its input norm. Thus sigma_min(M)<=1, contradiction.

This proves no D=5 finite equal-part lattice patch, even with arbitrary complex edge weights, can provide (G). It does not exclude D=5 unrestricted matrices with multiple nonzero entries per label, nor larger geometric patches at this stage. The subsequent [dimension-ten barrier](w5-dimension10-patch-agent64.md) rules out D=10 too via a finite graph decomposition and exact certificate; consequently a successful geometric patch must have D>=15. The determinant/rank tests above remain valid in both cases.

## 5. Status

The criterion differs from the previously ruled-out 31-site overlap potentials and globally proper Cayley lifts. It provides an explicit spectral target with mandatory divisibility, rank, cross-palette coupling, and finite-patch restrictions. Preliminary floating-point optimizations of unrestricted D=5 and D=10 matrices did not produce a verified gap above one; those are not used in any theorem. The W5 problem remains open; no solution count change, complete Lean formalization, or external priority clearance.
