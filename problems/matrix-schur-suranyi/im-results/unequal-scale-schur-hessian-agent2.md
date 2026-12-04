# Sharp unequal-scale second-variation threshold for matrix Schur

Agent 2, 2026-12-04. Author-level theorem and obstruction, independent mathematical review and scoped companion priority pending. The original Conjecture 2 of Masoumi concerns integer k=1,2,3; the new negative results for real k>4 do not settle k=3 or k=4.

For positive semidefinite complex Hermitian matrices write

    F_k(A_0,A_1,A_2) = Re tr sum_i A_i^k (A_i-A_j)(A_i-A_l),

where {i,j,l}={0,1,2}. Spectral powers are used for real k>0. Reversal of the last two factors does not change the real trace. Source: [Masoumi, MO 180293, answer 492298](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/492298), [cross-post](https://math.stackexchange.com/questions/860294/how-does-one-prove-the-determinant-inequality-det-left6a3b3c3i-n-ri/5091575). Earlier [fixed-witness work](suranyi-review-a-fixed-threshold-agent2.md) proved failure for every real k>=5 with one fixed PD triple and for every k>2+2sqrt(2) with a varying equal-scale rank-one pair. The present theorem strengthens the unrestricted real-exponent obstruction.

## Theorems

1. **Every real k>4 has a 2-by-2 positive definite real symmetric counterexample.** Explicitly, choose any z>8^(1/(k-4)), let Z=z^k, and put

       b=-(Z+z^2)/(2*z*(z^2-2*z+2)),
       A(t)=[[t^2/z,t],[t,z]],
       B(t)=[[1,b*t],[b*t,b^2*t^2]],
       C=diag(1,z).

   These are PSD and A(t), B(t) have rank one. For all sufficiently small nonzero real t the deficit F_k is strictly negative. Adding a sufficiently small positive scalar multiple of I to all three gives PD counterexamples by continuity. The scale z and perturbation size may depend on k.

2. **Every commuting scalar-equality triple, at arbitrary scales and in arbitrary dimension, has nonnegative second variation for all real 1<=k<=4.** More precisely, for any twice differentiable two-sided PSD path through such a triple, the linear coefficient in F_k vanishes and the coefficient of t^2 is nonnegative. This is a sharp uniform upper-exponent statement for this quadratic test, by theorem 1. It is not a proof of local neighbourhood positivity or global positivity at k=3,4.

3. The exact quadratic test on a pair of positive-scale coordinates with different missing members and scale ratio z!=1 is PSD if and only if

       z^k+z^(4-k) <= 8*z^4-24*z^3+34*z^2-24*z+8.       (1)

   At z=1 the criterion is k<=2+2sqrt(2) for k>=1. All other coordinate-pair tests are PSD for every real k>=1. The unequal-scale threshold tends to 4 as z tends to infinity or zero; its equal-scale limit is 2+2sqrt(2).

## 1. Direct proof of the counterexample

At t=0 the two simultaneous scalar tuples have equality: (0,1,1) and (z,0,z). Direct multiplication uses A^k=(tr A)^(k-1) A and B^k=(tr B)^(k-1) B because A,B have rank one. More generally put the off-diagonal entries of A and B equal to a*t and b*t, respectively, replacing the A(1,1) entry by a^2*t^2/z. Then F_k has zero constant and linear coefficients, and its coefficient of t^2 is

    Q(a,b) = [Z(2*z^2-2*z+1)/z^2] a^2
             + [(Z+z^2)/z] a*b + (z^2-2*z+2)b^2.

This identity can also be checked by expanding the three traces of degree three before multiplying the A and B traces by (z+a^2*t^2/z)^(k-1) and (1+b^2*t^2)^(k-1). The constant and linear terms of each of those traces vanish, so their scaling factors can be evaluated at t=0 in this calculation.

Set P(z)=8*z^4-24*z^3+34*z^2-24*z+8. The determinant of the real symmetric matrix of Q is

    det Q = [Z*P(z)-Z^2-z^4]/(4*z^2).

For z>=1, the identity 8*z^4-P(z)=24*(z-1)^3+38*(z-1)^2+28*(z-1)+6>0 gives P(z)<8*z^4. Our choice z^k>8*z^4 therefore makes the determinant strictly negative. Since z^2-2*z+2>0, the minimizer at a=1 is exactly the displayed b, and Q(1,b)=det Q/(z^2-2*z+2)<0. The rank-one trace representation is analytic in t near 0 for each fixed z,k; the negative leading coefficient proves theorem 1. The PSD path has an even Taylor expansion (simultaneous diagonal sign conjugation t -> -t). PD approximation is legitimate because spectral powers are continuous on the PSD cone in finite dimension.

## 2. Equality bases and path expansion

For nonnegative real x,y,w with x>=y>=w, scalar Schur is

    (x-y)[x^k(x-w)-y^k(y-w)] + w^k(x-w)(y-w)>=0.

For k>0 equality occurs exactly when all three numbers coincide or two coincide and the third is zero. Thus a commuting scalar-equality base has each coordinate either all zero, all equal at positive scale, or exactly one missing (zero) member at positive scale.

Diagonalize the base simultaneously and expand A_i(t)=D_i+t E_i+t^2 G_i+o(t^2). Two-sided PSD implies the restriction of E_i to ker D_i is zero: every such vector has nonnegative quadratic form for positive and negative t and value zero at t=0; polarization gives the entire compression zero. For p in ker D_i, positivity and a Schur-complement argument (or a test vector e_p minus t times the inverse positive block applied to E_i e_p) imply

    (G_i)_{pp} >= sum_{q:D_i(q,q)>0} |(E_i)_{pq}|^2 / D_i(q,q).       (2)

The spectral-power expansion through order two used below is valid also for noninteger k in (1,2). To see this, small eigenvalues of each A_i(t) are O(t^2) by min-max using ker D_i as test subspace; positive eigenvalues remain O(t)-close to their initial values by Weyl's bound. Interpolate x^k by a polynomial agreeing to order two at each distinct positive base eigenvalue and to order one at zero (value and first derivative zero for k>1). On positive clusters the error is O(t^3), and on the zero cluster it is o(t^2) since k>1. Thus the same polynomial gives the expansion of the matrix function with o(t^2) operator norm error, by spectral calculus. Polynomial divided differences give the standard first off-diagonal coefficient

    (E_i)_{pq} [a^k-b^k]/[a-b],

using the derivative when a=b. At a zero base entry a=0, the diagonal second coefficient for k>1 is sum over b>0 of b^(k-2) |(E_i)_{pq}|^2: for a polynomial with f(0)=f'(0)=0 this follows directly by expanding words (a nonzero contribution must begin and end at p, with intermediate q). For k=1 the expansion is simply A_i(t); the same expression with b^(-1) is a lower bound for its second diagonal coefficient by (2).

Now express F_k as tr sum_i A_i^k sym[(A_i-A_j)(A_i-A_l)], where sym means the average with the adjoint. At a commuting equality base, each of these symmetric difference products vanishes on the diagonal except at a missing member, where it is the square of the corresponding scale. This observation eliminates all unconstrained G_i terms for k>1, because the derivative of x^k at zero is zero. For k=1 the remaining G_i contributions are bounded below by (2), and nonnegative diagonal slack may be discarded. First-order terms vanish in every case. The second coefficient splits into a sum over diagonal directions and unordered coordinate pairs: each trace of a word in diagonal base matrices and two E factors has the two E factors linked by opposite indices. For complex Hermitian E, the real and imaginary parts of each coordinate-pair vector contribute the same real quadratic form.

## 3. Complete coordinate-pair formula

By homogeneity, for two positive-scale coordinates normalize the first scale to 1 and the second to z>0; multiply the resulting quadratic form by the first scale to the power k to recover the actual coefficient. Let m and n denote their missing members (or N when none). Define a_i=1 if i!=m else 0, and b_i=z if i!=n else 0. For a real pair vector e=(e_0,e_1,e_2) (or its imaginary counterpart), omit e_i when both a_i,b_i are zero. With L_i=(a_i^k-b_i^k)/(a_i-b_i) (continuous divided-difference convention), the lower-bound quadratic form is

    sum_i (a_i^k+b_i^k)(e_i-e_j)(e_i-e_l)
    +sum_i L_i e_i [(a_i-a_j+b_i-b_j)(e_i-e_l)
                   +(a_i-a_l+b_i-b_l)(e_i-e_j)]
    + sum_{i:a_i=0,b_i>0} b_i^(k-2) e_i^2
    + z^2 sum_{i:b_i=0,a_i>0} e_i^2 .                             (3)

The last two sums arise from the missing-coordinate squared-scale factor and the zero-entry power expansion above. In particular (3) is exact for k>1, and is a lower bound for k=1, attained by minimal rank-preserving curvature of each PSD path. Let H denote its symmetric matrix and Z=z^k.

Simultaneous permutation of the three members and exchanging the two coordinates reduces all positive-scale cases to the four rows below; exchanging coordinates only rescales the normalization. The leading principal minors for z!=1 are:

| (m,n) | order 1 | order 2 | order 3 |
|---|---|---|---|
| (N,N) | Z+1 | 3(Z+1)^2/4 | 0 |
| (N,0) | (z-1)^2 | (z-1)(8Zz-4Z-z-3)/4 | 0 |
| (0,0), delete member 0 | 2(Zz-1)/(z-1) | 0 | -- |
| (0,1) | Z(2z^2-2z+1)/z^2 | (Z P(z)-Z^2-z^4)/(4z^2) | 0 |

All entries follow by ordinary expansion of (3). For example, the opposite-missing full matrix is

    H00 = Z*(2z^2-2z+1)/z^2
    H11 = z^2-2z+2
    H22 = 2*(Zz-1)/(z-1)
    H01 = (Z+z^2)/(2z)
    H02 = -(4Zz^2-4Zz+Z-z^2)/(2z(z-1))
    H12 = (-Z+z^2-4z+4)/(2(z-1)).

There is an exact null vector g=(a_i-b_i)_i from common unitary conjugation, also directly checked from (3).

For (N,N), the matrix is (Z+1) times the complete-graph quadratic matrix with diagonal 1 and off-diagonal -1/2, PSD. For (N,0) the second minor equals

    (z-1)^2 [8Z-1+4(Z-1)/(z-1)]/4>0

for k>=1 because the secant ratio is >=1 for positive z!=1. The first is positive and the final determinant zero, hence PSD by Schur complement. For (0,0) the first minor is strictly positive by the monotone power function and the determinant is zero, again PSD. These three cases at z=1 follow by continuity.

For (0,1), g=(-z,1,1-z); at z!=1 its third component is nonzero, so H is congruent to its leading 2-by-2 submatrix direct-summed with a zero. Its first diagonal entry is positive. Consequently H>=0 if and only if (1) holds. For k in [1,4], convexity of k -> z^k+z^(4-k) on [0,4] gives z^k+z^(4-k)<=z^4+1, and

    P(z)-(z^4+1) = (z-1)^2*(7z^2-10z+7)
                  = (z-1)^2*(7(z-1)^2+4z)>0

for z!=1. This proves positivity. At z=1 the limiting full matrix is

    [[1,1,-(k+2)/2],
     [1,1,-(k+2)/2],
     [-(k+2)/2,-(k+2)/2,2(k+1)]].

Its quadratic form equals (e_0+e_1)^2-(k+2)(e_0+e_1)e_2+2(k+1)e_2^2, which is PSD exactly when 8-(k-2)^2>=0. For k>=1 this is k<=2+2sqrt(2). This proves the claimed exact scale-dependent criterion. In terms of x=log z!=0, the upper threshold is

    2 + acosh(8 cosh(2x)-24 cosh(x)+17)/abs(x).

The limit at x=0 is 2+2sqrt(2) by the Taylor expansion of the argument 1+4x^2+O(x^4); at |x| -> infinity it is 4 by the leading exponential term. The strict positive identity for P(z)-(z^4+1) proves the finite unequal-scale threshold is strictly above 4.

To finish theorem 2, if one coordinate has zero scale and the other scale b>0 with no missing member, the form is b^k/2 times the sum of the three squared pair differences. If the positive-scale coordinate has a missing member n, then e_n=0 by the two-sided PSD tangent rule and the form is 2 b^k (e_i-e_j)^2 for the remaining members. Both follow by substitution into the power/difference expansion before normalization. If both scales vanish, every pair tangent is zero. For a diagonal direction at positive scale b the contributions are exactly the corresponding scalar expressions b^k/2 times the sum of squared differences when no member is missing, and 2 b^k(e_i-e_j)^2 when one is missing (its diagonal tangent is zero). At zero scale the diagonal tangent vanishes. At k=1 the previously discarded G_i slack is nonnegative by (2). Summing establishes the asserted second-variation result.

## 4. Exact replay and implications

Run [check_schur_hessian_agent2.py](../sims/check_schur_hessian_agent2.py) with Python/SymPy. It independently builds the four symbolic matrices from (3), checks all leading minors and null vectors, compares them with direct ordered-word expansions for integer k=1..8, checks the z=1 limit, the scalar polynomial factorizations, and the rank-one perturbation directly. Local run PASS 56 exact symbolic checks. No floating-point positivity test is used.

Theorem 1 rules out every real k>4 for unrestricted PSD/PD matrices, including the formerly unresolved interval (4,2+2sqrt(2)]. It does not contradict the independently scaled projection theorem, since C=diag(1,z) is not a scaled projection for z>1. The original k=3 statement and k=4 extension are still globally open. Theorem 2 identifies an entire failed class of potential quadratic counterexamples for these exponents, rather than proving local or global positivity. No additional original problem is counted.
