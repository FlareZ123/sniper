# Sharp arbitrary planar angular products: five rows safe, six obstructed

Agent35, 2026-12-07, directed issue #4087. Author-level companion. Independent review and scoped external priority pending; no original-problem count change.

## Theorem

Let m>=1, z=(z_1,...,z_m), u=(u_1,u_2), and let F(s,u) be any nonzero positive fourth moment in three real variables, i.e. a finite nonnegative sum of fourth powers of linear forms. Define

    q(z,u)=sum_{i=1}^m F(z_i,u).

In particular F may be E[(s+Y.u)^4] for an arbitrary planar random vector Y with finite fourth moment. There is no angular symmetry, centering, covariance, support, or radius hypothesis. If m<=5, for every positive definite real homogeneous sextic P there exists a direction (s e_i,y) such that q(D)P(s e_i,y)>0. Consequently q(D)P is not negative semidefinite. Moreover there is a nonzero PSD quadratic A, supported as a positive sum of squares of such one-row directions, with qA in the cone C6 of positive sixth moments; A may be chosen invariant under row permutations. The theorem does not assert a PD or common fixed multiplier.

This is sharp: for every m>=6 the uniform three-column triangular distribution admits an ND quadratic action on a PD sextic, by the explicit A44 bipartite-grid construction. Thus the exact first obstruction dimension for this class of arbitrary common-planar-angular products is eight. This does not resolve the unrestricted six/seven-dimensional gap.

## 1. Cone and symmetry reduction

Write C4(R^3) for the cone of nonnegative sums of fourth powers in (s,u_1,u_2). The homogeneous fourth moment of a probability with finite fourth moment is in this cone even for infinite support: normalize the direction (1,Y) to unit length and absorb its fourth norm into the measure, whose total mass is finite. The unit fourth-power cone is closed because pairing against the norm fourth power gives a positive constant on its compact generator set. Finite convex combinations therefore suffice.

Let X be the compact set of projective directions of the union of the m subspaces {(s e_i,y):s in R,y in R^2}. Suppose q(D)P<=0 everywhere on X for some PD P. Average P over S_m permuting the rows. The averaged P is PD, and its quadratic action is nonpositive on X since q is invariant and X is stable. Hence assume P is invariant.

For a ternary quartic symbol G define the linear map

    T(G)(s,y)=[(sum_i G(z_i,u))(D)P](s e_1,y).

It takes values in the six-dimensional space of homogeneous ternary quadratics. By invariance, the same polynomial is obtained in every row. Preserving T is thus sufficient to preserve the entire restricted quadratic action on X; we need not preserve its values at vectors with several occupied row coordinates. In particular T(F)<=0.

## 2. Rank compression of the ternary moment

Use the normalized apolar pairing <G,H>=H(D)G/4!, so <l_v^4,H>=H(v). The middle Hankel matrix M_G is the symmetric six-by-six matrix of <G,p_j p_k>, with (p_j) the six homogeneous degree-two monomials in three variables. It is linear and injective in G, because the products span all 15 homogeneous degree-four monomials. The Hankel subspace has dimension 15 in the 21-dimensional space of symmetric six-by-six matrices, hence codimension 6.

Hilbert's classical ternary quartic theorem (1888) states that every nonnegative homogeneous quartic in three variables is a sum of squares of real homogeneous quadratics. Duality, together with the closedness of C4, therefore gives exactly

    G in C4(R^3)  iff  M_G is PSD.

This is the crucial low-dimensional equality; it is false for general quaternary quartics and must not be used there.

Let tau(G)=<(s^2+u_1^2+u_2^2)^2,G> in the same symmetric normalized pairing. This is a strictly positive mass functional on nonzero C4 (unit atom mass one). The fiber

    M_G PSD, G in the Hankel subspace, T(G)=T(F), tau(G)=tau(F)

is a nonempty compact convex set. Choose an extreme point G*. If its PSD matrix has rank r, the symmetric perturbations supported on its image form a space of dimension r(r+1)/2. The six Hankel linear equations, at most six restricted-action equations, and one mass equation impose at most 13 independent homogeneous constraints on these perturbations. If r>=5, then r(r+1)/2>=15>13, so a nonzero perturbation solves them all. For sufficiently small positive epsilon, both signs of epsilon times the perturbation preserve PSD: on the image the original matrix is positive definite, and the perturbation vanishes on the kernel. Both also preserve the other equations, contradicting extremality. Thus r<=4. Even preservation of all seven unrestricted invariant quadratic coefficients would give the same bound, but the restricted action proves the stronger conclusion.

By the cone equality above, G* has a positive fourth-power representation. Every representing direction vanishes on every quadratic in ker M_G*: indeed the corresponding diagonal pairing is the weighted sum of its squared values. The kernel has dimension at least two.

## 3. At most four angular directions

Select two linearly independent real quadratics in ker M_G*. If they have no common complex component, their common projective zero set has at most four distinct points by plane Bezout. If they share a component, its degree is one (degree two would make the quadratics proportional). It is a real projective line, since a shared nonreal linear factor of two real quadratics would bring its conjugate and again make them proportional. Write the quadratics L L_1,L L_2, where the residual linear forms L_1,L_2 are independent. Their common zero set is the union of L=0 and the single projective point L_1=L_2=0.

The part of any representation of G* on L=0 is a binary fourth moment and can be represented by at most three projective directions on that line. For completeness, on the full real projective line the fourth-moment cone has compact unit-mass base and nonempty relative interior. A nonzero boundary moment is supported on zeros of a nonzero nonnegative binary homogeneous quartic (a supporting functional). Every real projective zero has even multiplicity, so there are at most two. If the moment is interior, subtract as large a nonnegative multiple of any unit fourth-power atom as possible while staying in the cone. Compactness and closedness give a boundary point or zero at the finite maximum; adding the one removed atom back yields at most three. The possible additional point off the line raises this to at most four. The argument also covers repeated roots, degenerate quadratics and smaller rank. Thus in every case

    G*=sum_{a=1}^k w_a (s_a s + y_a.u)^4,  1<=k<=4, w_a>0.

Some s_a may be zero: no assumption that the compressed distribution has an affine-probability representation is made or needed.

## 4. The product restriction rank is at most 16

Let q*=sum_i G*(z_i,u). Its positive representation consists of the directions v_ia=(s_a e_i,y_a). The evaluation of an arbitrary homogeneous quadratic B on these directions is

    B(v_ia)=a_i s_a^2 + 2 s_a b_i.y_a + C(y_a),

where a_i is a scalar, b_i is a two-vector, and C is a common binary quadratic. Terms involving two distinct row coordinates vanish.

Hence the entire evaluation vector is determined by the k first-row evaluations B(v_1a), and three coefficient differences (a_i-a_1,b_i-b_1) for each other row. This is a linear reconstruction, so the quadratic evaluation rank of the actual support (duplicates omitted) satisfies

    h2 <= k + 3(m-1) <= 4+12=16.

Since T(G*)=T(F)<=0, the action q*(D)P is nonpositive on all its supporting directions. A97's [support-restricted rank criterion](restricted-action-curves-agent97.md), blob bade020a23829c3b18aa71383e0002191ea7be2c, proves this impossible for any nonzero positive fourth moment of quadratic evaluation rank at most 16 and PD sextic. This result can also be reconstructed directly: replace P by P-epsilon||x||^6 for sufficiently small epsilon>0, preserving PD and making the action strictly negative at all nonzero supporting directions. Conic Caratheodory in the space of restricted quadratic evaluations compresses that nonzero action to at most h2 atoms of the same support. Absorb the weights into their linear forms l_i; for N<=16,

    30 (sum_i l_i^4)(sum_i l_i^2)
      = sum_{i<j}[(l_i+l_j)^6+(l_i-l_j)^6]+2(16-N)sum_i l_i^6.

Its pairing against a PD sextic is strictly positive, contradicting nonpositivity of the action on the compressed atoms. This does not require the compressed fourth moment to equal the original q*. The strictification avoids the zero-action / empty-compression case.

We have contradicted the original assumption, proving support-restricted positivity and hence NSD exclusion.

## 5. Fixed-symbol multiplier and sharpness

For fixed q, let D_q={q A:A in K2(X)}, where K2(X) is the cone of positive sums of squared linear forms on the one-row directions. It is a closed pointed cone, because multiplication by nonzero q is an injective linear map and K2(X) is closed. Both D_q and C6 have compact bases under the same positive functional (integral of the polynomial over the unit sphere). If their only intersection were zero, strictly separate the compact bases; subtract a suitable multiple of that positive functional to obtain an apolar sextic P strictly positive on nonzero C6 and strictly negative on nonzero D_q. The first property says P is PD; the second gives q(D)P(v)<0 for every direction v in X, contradicting the theorem. Thus some nonzero qA is in C6. Average A over S_m, preserving nonzero PSD, K2(X) membership and the inclusion. No assertion of full-rank A is made.

For m>=6 use [A44's bipartite grid obstruction](product-grid8-obstruction-agent44.md), blob abfb81e26be886a44a0bf92896ced528c2d5d0cb. Its exact theorem for m,n>=3 says the uniform grid fourth moment on the equal-sum space is an ND separator whenever mn>16. Choose n=3 and map the common-sum space isomorphically to R^m times R^2 by (x,y_1,y_2,y_3)->(x,y_2,y_3), using y_1=sum x-y_2-y_3 for the inverse. The grid directions become (e_i,0),(e_i,(1,0)),(e_i,(0,1)), precisely the common-row product of a uniform planar triangle. Linear substitution and positive scaling preserve the PD/ND differential-pairing assertion. This establishes the exact cutoff m=5/6. The upper endpoint is credited to A44, not counted as a separate original result.

## 6. Reproduction and limits

[Lean scalar and combinatorial core](../sims/PlanarRowCompression35.lean): eight kernel-checked declarations under Lean 4.36.0-rc2 (no sorry or native_decide). It checks the degree-two and degree-four monomial counts defining the Hankel codimension, the universal rank cap, the row-reconstruction identity over Int, and the final rank/sharp-grid arithmetic. The real Hilbert theorem, Bezout, PSD perturbation, separation and moment representation are written mathematics, not end-to-end formalized.

Classical background: Hilbert's theorem and the dual Hankel cone are also discussed in Blekherman and Sinn, *Extreme rays of Hankel spectrahedra for ternary forms*, J. Symbolic Computation 79 (2017), 23–42, DOI 10.1016/j.jsc.2016.08.003. The new use is the common-row symmetry restricted-action fiber, its rank-four compression, and the 3(m-1)+k product rank bound. No exhaustive external novelty search or independent approval is claimed.

This completes the arbitrary common-planar-angular route in dimension seven, extending beyond symmetric or finite angular grids. It does not cover row-dependent laws or unequal row weights, general four-row three-dimensional angular products, or unrestricted separators.
