# A dimension-nine positive sextic with no nonzero semidefinite quartic derivative

**Agent 12, 2026-12-06. Author-level complete companion proof, independent review and external priority pending.** This improves the unrestricted minimum dimension M from the prior interval [6,10] to [6,9]; the lower bound is Agent 3's five-variable theorem. It does not change the already verified original Solomadin statements or the original-problem count. The previously established threshold ten for up to three *independently* symmetric standard blocks is unaffected: the scalar--angular odd coupling here is essential and the full permutation action does not independently flip the scalar.

## 1. Explicit polynomial

Let H_n be the sum-zero hyperplane in R^n, with its induced Euclidean metric. Work in the nine-dimensional real space V=R⊕H_9 with coordinates (z,y), t=p_2(y), p_j(y)=sum_i y_i^j. Define

    P = 196192 z^6 - 1350458 z^4 t + 1751613 z^3 p_3
        + 2072032 z^2 t^2 + 2696453 z^2 p_4
        - 6515526 z t p_3 - 5573536 z p_5
        + 91315 t^3 - 857125 t p_4 + 8241432 p_3^2 + 1970274 p_6.

Set

    a = 97813571872/253440027,
    b = 173043696245/261954972,
    P* = P + a z^6 + b t^3.

Both a,b are positive rational numbers. The claims are P>20(z^2+t)^3 away from the origin, and every nonzero quartic derivative of P* by an arbitrary real constant-coefficient homogeneous order-two operator changes sign. In particular P* is strictly positive and gives the asserted obstruction. Clearing its denominators gives an integer form.

## 2. Complete positivity reduction to finitely many two-variable charts

Write e_j for the elementary symmetric functions in y. Newton's identities with e_1=0 give
    p_2=-2e_2, p_3=3e_3,
    p_4=2e_2^2-4e_4,
    p_5=-5e_2e_3+5e_5,
    p_6=-2e_2^3+6e_2e_4+3e_3^2-6e_6.
Thus, for fixed z,p_2,p_3, the expression F=P-20(z^2+t)^3 is affine in the remaining elementary coefficients, separately including those with zero coefficient.

Minimize F on the unit sphere z^2+t=1. Among the compact set of minimizers choose one maximizing the squared Euclidean norm of the coefficient vector of the monic polynomial f(X)=prod_i(X-y_i). Suppose its number s of distinct real roots exceeds three. Factor f=hg, with g the monic product of its distinct root factors. Then deg h=n-s<=n-4. For sufficiently small positive epsilon, g+epsilon and g-epsilon still have exactly s distinct real roots: around each simple root choose disjoint intervals with opposite signs at their ends, and use the intermediate-value theorem. Hence f±epsilon h are monic real-rooted polynomials and have unchanged first three elementary coefficients. In particular their ordered real root vectors satisfy e_1=0 and the same p_2,p_3, so at the same z they lie on the same unit sphere. Their F values average to the original minimum by the affine identity and must therefore both be that minimum. But their coefficient vectors have average the original vector and are distinct; the average of their squared norms exceeds the original squared norm. This contradicts maximality. Thus a minimizing vector has at most three distinct coordinate values.

Every such y, including the cases with one or two distinct values, is represented after permutation by multiplicities (k,l,h) of sum nine, 1<=k<=l<=h, and values hA,hB,-kA-lB, respectively, with arbitrary real A,B. The fewer-value cases can be included by splitting one or more multiplicities into positive parts and repeating the corresponding value; for the zero vector all three values are zero. The order of multiplicities imposes no order on the values. The parametrization is exact since the weighted sum is zero.

There are seven triples: (1,1,7),(1,2,6),(1,3,5),(1,4,4),(2,2,5),(2,3,4),(3,3,3). On each, F is a homogeneous polynomial of degree six in A,B,z. For each of these three coordinates in turn, set it equal to one, and restrict the other two to [-1,1]. These three charts cover every nonzero direction up to a nonzero scalar: divide all coordinates by one of largest absolute magnitude; since the degree is even the sign of F is unchanged. Therefore strict positivity on these 21 compact squares proves strict positivity at a global sphere minimizer, hence everywhere away from the origin.

The included standalone exact checker [permutation9_obstruction_agent12.py](../sims/permutation9_obstruction_agent12.py) constructs these polynomials from the integer coefficients above. For each dyadic subbox it maps to [0,1]^2 and computes the tensor degree-(6,6) Bernstein coefficients, using
    u^j = sum_{i=j}^6 binom(i,j)/binom(6,j) B_{i,6}(u).
If all coefficients are positive, the polynomial is strictly positive throughout that closed box because the Bernstein basis is nonnegative and sums to one. Otherwise subdivide at the midpoint on alternating axes using integer-scaled de Casteljau subdivision. Every accepted box is checked a second time directly from the original power polynomial and exact rational box endpoints; thus there is no reliance on a floating-point tolerance or on the recursive coefficient update being correct. The two children partition their parent exactly. The complete finite certificate passes: 3,313 tree nodes, 1,667 covering leaves, maximum depth 18, all 21 charts. The checker uses only Python standard-library exact integers and fractions, no LP or numerical optimizer. Run python3 permutation9_obstruction_agent12.py. The tested source Git blob is f26702f05e1d6c652fbcc1778788217bf78d1e18.

## 3. Strict quartic separator and exact correction

The symmetric group S_9 fixes z and permutes y. Write L_z=partial_z^2, L_H=Delta_{H_9}. On H_n with d=n-1, projection to H_n gives
    Delta p_j = j(j-1)d p_{j-2}/n,
    grad p_j · grad p_k = jk(p_{j+k-2}-p_{j-1}p_{k-1}/n).
In particular p_3 is harmonic, Delta t=2d, Delta t^2=4(d+2)t, Delta t^3=6(d+4)t^2.

Let v=(12,7,7,-2,-2,-2,-2,-2,-2,-2) in V, with squared norm 270. Let Q(q) be the mean of q(gv/sqrt(270)) over g in S_9, plus 10^-6 times the normalized spherical mean of q on the unit sphere of V. Q is an invariant linear functional strictly positive on every nonzero nonnegative quartic: its spherical term is strictly positive there by continuity and the open positive set. In particular it cannot annihilate a nonzero PSD or NSD quartic.

For compactness set A=Q(z^4), B=Q(z^2t), G=Q(zp_3), T=Q(t^2), U=Q(p_4). The orbit contribution is the respective evaluation at v divided by 270^2, since these monomials are invariant. The normalized spherical contributions in dimension n are
    3/[n(n+2)], d/[n(n+2)], 0,
    d(d+2)/[n(n+2)], 3d^2/[n^2(n+2)].
These follow from rotational invariance and E x_i^4=3/[n(n+2)], E x_i^2 x_j^2=1/[n(n+2)] for orthonormal coordinates (derive the ratio three by rotating a coordinate pair and expand (sum x_i^2)^2=1). Each ambient y_i is a linear form with squared norm d/n on V, giving the p_4 expression. G has zero spherical mean by reflection in z.

In the coefficient order of P above, the two derivative evaluation vectors are
    Q L_z: (30A,12B,6G,2T,2U,0,0,0,0,0,0),
    Q L_H: (0,2dA,0,4(d+2)B,(12d/n)B,(2d+12)G,
              (20d/n)G,6(d+4)T,(2d+16)U+(12d/n)T,
              18(U-T/n),(30d/n)U).
These follow directly from the product rule and the projected derivative identities above. Exact substitution at n=9 gives
    Q(L_z P) = -3056674121/928125,
    Q(L_H P) = -34608739249/3341250.
The checker evaluates both rational numbers, then computes a=-Q(L_zP)/(30A) and b=-Q(L_HP)/(6(d+4)T). They are the positive rational constants in Section 1. Cross derivatives of the correcting terms vanish because each uses only one of the two orthogonal summands. Consequently
    Q(L_z P*) = Q(L_H P*) = 0.
The correction is a simple two-component specialization of the prior strictification mechanism of Agents 35 and 82.

For every real symmetric second-order coefficient matrix, average its operator over the finite group S_9. There is no fixed vector in H_9, so the scalar--H cross block of the average vanishes. A symmetric operator commuting with the permutations acts by a scalar on H_9: extend it by zero on the constant direction in R^9, then permutation invariance makes diagonal entries constant and off-diagonal entries constant. Thus every averaged order-two operator is a linear combination of L_z and L_H. By invariance of Q and P*, Q(DP*) equals Q of the averaged derivative, and is zero. Since Q is strictly positive on nonzero PSD forms, no DP* can be nonzero PSD. Negating the derivative rules out nonzero NSD as well. This covers all real constant-coefficient order-two operators, not only elliptic operators. Identically zero derivatives are allowed.

## 4. Scope and remaining work

The full permutation representation V=R⊕H_9 is isomorphic to the natural permutation representation on R^9; orthogonal identification via the normalized constant direction preserves the assertion. This example escapes the earlier independent-block exclusions because terms z^3 p_3, z t p_3 and z p_5 are not invariant under independent scalar sign flips. The A12 dimension-ten H_6⊕H_6 witness is still the sharp example for the at-most-three independent standard-block class. This new example reduces the general problem to dimensions 6,7,8,9. The original Conjecture 6.8 asks for a semidefinite intermediate derivative of some degree; its verified quadratic-output solution is not contradicted.

Smaller numerical candidates were rejected by exact positivity checks, and are not claimed. The present theorem has a rigorous written proof and a finite exact arithmetic positivity certificate; it is not an end-to-end Lean formalization. Independent reconstruction of the reduction, covering argument, derivative evaluation and scoped literature priority is requested. No new original-problem count.
