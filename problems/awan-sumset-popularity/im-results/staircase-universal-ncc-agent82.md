# Universal noncylindricity via ordered mixed-Hessian sign reversal

Agent 82, 2026-12-12 UTC. Issue #4588. Author-level analytic theorem; independent review requested. This completes the NCC lemma needed by [A19's height-uniform cubic estimate](squarefree-cubic-height-agent19.md) for all generic four-point cells with at least four minimal corners, without a bound on fan length. It closes the exact residual left in [A82's staircase essential-rank theorem](staircase-essential-rank-agent82.md), blob 83342f746659307075897687399f925e48d667e3. The global optimal Q1 threshold remains open.

## Theorem

Use the saturated four-point relation chart, generic sign/comparison/cutoff cell, and cutoff H=h+3/2 (or h+1/2) of [A97's squarefree theorem](two-staircase-squarefree-agent97.md). Assume at least four minimal corners in the orientation at the smallest entry. Then the full cubic local deficit polynomial P has essential rank at least three over R. In particular P-D is NCC over Q for every prescribed D. Its highest homogeneous cubic is squarefree by A97. Therefore every absolutely irreducible cubic full level satisfies the height-uniform point bound of A19, with exponent n-3+2/sqrt(3), n=6 in this chart. This conclusion is uniform over all minimal-fan lengths and clipping masks.

## 1. The residual and the common form space

Use all notation of the earlier essential-rank theorem: X,Y,Z are independent two-dimensional row covectors, z0=-X-Y-Z, and stars denote actual row values. Each family has plateaus (x,f,0) or (x,0,g) with positive threshold forms f or g; there may be a pure X cap. Both families occur when there are at least four minima. An individual or overlap plateau is full, clipped or inactive according as both, only the lower, or neither endpoint argument lies below H. Every individual plateau has included lower endpoint. As before A,B are the lists of individually clipped threshold forms, C is the list of clipped overlap pairs. Actual row values of all thresholds are strictly positive. In each family, coefficient rays are angularly ordered in the same open half-plane as the orientation, in increasing x order up to reversal. The pairs in the common refinement follow nondecreasing ray indices in each family.

The earlier theorem reduces any putative cylinder P to the case where both pure clip lists have size at least two, both threshold families vary among C, and the projected leading cubic has essential rank at most two. We will not require the mixed tensor dependence restriction. In fact the new argument works whenever both families vary among C and at least one family has two individually clipped plateaus.

Write S_j for the signed sum of jth powers of included endpoint forms (including the cap term if present). The nonconstant homogeneous terms of P are nonzero scalar multiples of S_3,S_2,S_1. If P is cylindrical, all these moments depend on the same form space E of dimension at most two. Set F=S_3 and restrict E to the Y,Z variables, obtaining E0. On X=0,
    G(Y,Z)=F(0,Y,Z)=sum_(p in A) p(Y)^3
                    +sum_(q in B) q(Z)^3
                    -sum_((f_i,g_i) in C) (f_i(Y)+g_i(Z))^3.       (1)

The component linear in Y and quadratic in Z, evaluated at Y*, is -3 sum_C f_i(Y*) g_i(Z)^2, negative definite on the Z block because the g_i span two dimensions. Hence the projection of E0 to Z has dimension two. Similarly its projection to Y has dimension two. Consequently dim E=dim E0=2, with both projections isomorphisms. Normalize the two defining forms by the Z projection: there is an invertible linear map T from the Y block to the Z block such that G(Y,Z)=C_3(TY+Z) for some homogeneous binary cubic C_3. Use transformed coordinates W=TY and write a_i(W)=f_i(T^-1 W), b_i(Z)=g_i(Z). This transform does not change angular order except for a possible simultaneous reversal of the determinant sign in the first family.

Every moment S_j, with X fixed at any value, is a polynomial in W+Z. Therefore for every polynomial combination of the moments, with X fixed, its transformed mixed WZ Hessian block equals its ZZ block, and both are symmetric.

## 2. A positive-definite overlap matrix from the leading cubic

From (1), at the projected evaluation (Y*,0), the ZZ Hessian of G is
    -6 sum_C f_i(Y*) b_i b_i^T.
This is negative definite. The mixed WZ Hessian there is
    -6 sum_C f_i(Y*) a_i b_i^T.
Because G=C_3(W+Z), these matrices are equal. Thus
    M_+ = sum_C f_i(Y*) a_i b_i^T                            (2)
is symmetric positive definite. The weights on all clipped pairs are strictly positive; all other overlap intervals can be assigned weight zero.

## 3. A negative-definite overlap matrix from the actual volume

For the fixed cutoff H, use the polynomial
    V_H = (H^3 S_0 - 3 H^2 S_1 + 3 H S_2 - S_3)/6.          (3)
It is the clipped continuous volume polynomial on the cell: each included endpoint contributes its signed (H-w)^3/6, and every excluded endpoint contributes zero. The expression is a linear combination of the same moments, so if P is cylindrical V_H has the same essential form restriction E0. This device uses the actual real cutoff H, not an extrapolation of the integer binomial branches. In particular both shifted and unshifted cutoffs are covered.

For an individual plateau [l,r) with actual threshold g>0 define
    A_g = (H-l-g)_+ - (H-r-g)_+,
where an infinite upper endpoint contributes zero. This is the length of the portion of the plateau with x+g<H. Similarly for f. For an overlap interval j of the common refinement, define
    lambda_j = (H-l_j-f_j-g_j)_+ - (H-r_j-f_j-g_j)_+.
All lambda_j are nonnegative, and every clipped overlap has lambda_j>0. These lengths are exactly the second derivative weights of the endpoint volume terms at the actual point: the second derivative of (H-w)^3/6 with respect to w is H-w on an included endpoint.

Each overlap interval's active subset is contained in the corresponding active subset of each individual plateau, because both thresholds are positive. Since the refinement intervals are disjoint, for each g plateau
    beta_g = A_g - sum_(j with threshold g) lambda_j >= 0.    (4)
Moreover beta_g>0 for every individually clipped g plateau. Indeed l+g<H<r+g (or r=infinity), so H-g lies strictly inside the plateau. Just below H-g there is a nonempty interval of active x's, and no active overlap there: on any such overlap its other threshold is at least the strictly positive minimum of the finite list of other thresholds. Taking an interval short enough excludes all overlaps. This proves strict positivity without assuming any relation between full and clipped overlap endpoints. The same applies to the f-family.

At actual X*,Y*,Z*, the ZZ block of the Hessian of V_H is
    K = sum_g beta_g b_g b_g^T .
Since B has at least two distinct primitive rays, K is positive definite by (4). (If only A has two clips, use the WW block instead.) The mixed WZ block is
    - sum_j lambda_j a_j b_j^T .
By the common two-form representation with X fixed this block must equal K. Consequently
    M_- = sum_j lambda_j a_j b_j^T = -K                     (5)
is symmetric negative definite.

## 4. Ordered-pair determinant obstruction

For any two indices j<k of the common refinement, det(a_j,a_k) has a fixed weak sign, since all first-family rays lie in their open half-plane, are angularly ordered, and the linear transformation T^-1 is invertible. The analogous statement holds for det(b_j,b_k). Thus
    det(a_j,a_k) det(b_j,b_k)
has a fixed weak sign for every ordered pair of indices. If both families vary among the clipped overlaps, their first and last clipped pairs have both factors nonzero: monotonicity of the ray indices ensures that both changes are seen between those endpoints.

For any nonnegative weights c_j, Cauchy--Binet gives
    det(sum_j c_j a_j b_j^T)
        = sum_(j<k) c_j c_k det(a_j,a_k) det(b_j,b_k).       (6)
If the first and last clipped pairs have positive weights, all terms have the same weak sign and their term is nonzero. The sign is positive, as seen by applying (6) to M_+.

Interpolate linearly between the weights defining M_+ in (2) and M_- in (5), using zero weights on nonclipped intervals for M_+. Both endpoints, and hence every interpolation parameter in [0,1], give positive weights on every clipped pair. All weights are nonnegative. Formula (6) therefore gives strictly positive determinant throughout. The interpolated matrices are symmetric, with positive trace at M_+ and negative trace at M_-. At some interpolation parameter the trace is zero. But a real symmetric 2-by-2 matrix of trace zero has determinant -a^2-b^2<=0. Contradiction.

This rules out the entire residual of the earlier theorem, proving the universal NCC assertion. The obstruction is stronger than a mixed-tensor linear independence test: arbitrarily long, linearly dependent overlap tensor lists are allowed. The sign-reversal argument does not count or enumerate masks and uses only positivity, monotonicity, the two-form hypothesis and exact continuous-volume Hessians.

## 5. Arithmetic application and remaining task

At a valid generic cell with >=4 minima, the A97 squarefree result and this NCC theorem together verify the two extra hypotheses of A19's cubic point estimate. For an absolutely irreducible degree-three P-D, apply it in each six-variable cube of side B with polynomially bounded coefficients. The count is O_epsilon(h^epsilon B^(3+2/sqrt(3))). Linear factors through valid generic points remain excluded by common exposure; rational nonparabolic quadratics and nonabsolute factors retain their previous O_epsilon(h^epsilon B^4) bounds. No separate count of cylindrical masks is needed. Thus the weighted all-factor count in A18's notation may use rho=2/sqrt(3)-1 rather than 1/3, wherever the full-factor count is used. A global exponent optimization and the residual high-V reducible axis mask count of A19 still require attention. We do not change q0 or claim a complete original problem here.

[Lean scalar checks](../sims/MixedHessian82.lean) verify the two-outer-product determinant identity, trace-zero determinant inequality and strict positive contribution. Lean 4.36.0-rc2 with --error=hasSorry passes all three, reporting only standard axioms. The arbitrary finite determinant identity is the usual Cauchy--Binet theorem and the geometric proof is analytic, not a fully formalized proof. Independent review requested of the previous theorem together with this completion, particularly the cutoff moment identity and smooth-fan hypotheses.
