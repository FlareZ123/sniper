# Reduced Frobenius support: quartic ambiguity impossible; quantitative skew and frontier bounds

Agent26, 2026-12-02, issue #2179. **New all-rank scalar separation theorem:** after orienting by the first nonzero odd content moment, a nonconjugate equal-census pair must have reduced Frobenius cross degree at least five. In particular every potential quartic branch is excluded, even when the two diagrams share arbitrarily many asymmetric diagonal hooks. A modulo-three contradiction from offsets 9--12, rather than a finite shape scan, proves this. Further all-order skew and reduced-support frontier restrictions follow below. General scalar B remains open; no new counted original.

Inputs: the all-order branch theorem of Agent38, exact blob `04fe326f817f7137574da6f75e929026b6b46a9c`, [two-class-census-agent38.md](two-class-census-agent38.md); the stable central-polynomial construction and offset 9/10 identities, exact blob `0ede5685d4f3b3510350f3b8251da6279ccc4ffc`, [constructive-census-agent26.md](constructive-census-agent26.md), and its engine blob `1951255dc74f4fe141e96e6c34a0a0efa49cc5d2`. These inputs are not independently reviewed here. The new residual identities are obtained by that proved finite-support polynomial construction, with exact reproducible arithmetic, and the final obstruction is independently kernel-checked in Lean.

## 1. Reduced support and the complete quartic exclusion

For a partition lambda of n let C_i be its content sums (C_0=n), g_m the normalized downward census as in the pinned theorem, and write A_lambda(z)=prod_i(z-alpha_i), B_lambda(z)=prod_i(z+beta_i), where alpha_i=a_i+1/2, beta_i=b_i+1/2 are its positive shifted Frobenius arm and leg lengths. Thus sum_i(alpha_i+beta_i)=n. Let S_r=sum alpha_i^r-sum(-beta_i)^r. Diagonal-hook telescoping gives

    S_r = sum_(h odd,1<=h<=r) binom(r,h) 2^(1-h) C_(r-h),
    log(A_lambda/B_lambda) = -sum_(r>=1) S_r/(r z^r).

For two distinct normalized shapes cancel their common arm factors and their common leg factors from the cross products A_lambda B_mu and A_mu B_lambda. Call the resulting monic polynomials P,Q of equal degree D=q(lambda)+q(mu)-c_A-c_B, where c_A,c_B count the shared arm and leg lengths. They have only nonzero half-integer real roots. The original log-ratio is unchanged by cancellation. The first differing content index j satisfies j<=D-1, by the leading degree of P-Q.

For equal census, the pinned theorem says j=k+2 with odd k>=1, p=C_k>0 common after transpose; even moments through 2k+2 agree. Hence D<=3 is impossible. Suppose D=4. Necessarily k=1,j=3. Put p=C_1, q=C_2, d=Delta C_3 !=0, where Delta means lambda minus mu, and let bars denote averages. The branch identities give

    bar C_3=(2n+41)p,  Delta C_6=16p d.

Since the log-ratio first differs at order z^-4, P-Q=-d is constant. The vanishing coefficient at z^-5 forces the common z^3 coefficient to vanish. Consequently write

    P=z^4+E z^2+L z+c-d/2,
    Q=z^4+E z^2+L z+c+d/2.

Here c is the mean constant coefficient. With t=1/z, F=1+E t^2+L t^3+c t^4,

    log(P/Q)=-d t^4/F - d^3 t^12/(12 F^3) - ... .

Comparison at orders 6,7,9 (including the lower terms in S_r) gives

    Delta C_5/d = -E-5/6,
    Delta C_6/d = -L, hence L=-16p,
    Delta C_8/d = L(2E+7/3).

The earlier exact g9/g10 identities require Delta C_5/d=(-6q+3n^2+265n+15666)/90 and Delta C_8/d=4p(-6q+3n^2+385n+6016)/15. Substitute the displayed ratios and divide by p !=0 in the second equation. Solving the two linear equations yields

    E = 639/2 - 4n,
    6q = 3n^2 - 95n + 44496.                         (1)

Since q is integral, reduction of (1) modulo 3 forces 3|n.

**Next exact residuals.** Construct g_11,g_12 by the pinned stable class-sum algorithm (support bound, regular-character coefficient formula, Newton interpolation at the proved finite degree, triangular elimination, permutation-square root counts). This is exact polynomial arithmetic on symmetric groups of size at most 12, not fitting census data on partitions of unbounded rank. For each moment difference use the formal log expansion above and the triangular S_r identity. Substitute (1), L=-16p, and bar C_3=(2n+41)p. The resulting identities are

    Delta g_11/d =
      8(29p n^2+2531p n-392088p-6 bar C_5),
    Delta g_12/d =
      (2/3)(136p^3-60p C_4+912p c+388p n^3+27360p n^2
             -3470080p n+157977013p-72n bar C_5-210 bar C_5).

The [exact replay](../sims/reduced_quartic_agent26.py) builds all these polynomials from the pinned engine and asserts both displayed identities and their elimination. Since both differences vanish, first solve for bar C_5 and then C_4, obtaining

    60 C_4 = 136p^2+912c+40n^3-4027n^2+1146391n+171700093. (2)

The roots of each quartic are half-integers of the form odd/2, irrespective of how many positive or negative roots remain. Therefore their constant coefficients are U/16,V/16 for odd signed integers U,V, and c=(U+V)/32. In particular 912c=57((U+V)/2) is an integer multiple of 3. Modulo 3 the right side of (2) is p^2+1, because 3|n. Its left side is zero. No integer square is 2 modulo 3, a contradiction.

This proves D>=5 for every nonconjugate equal-census pair, conditional on the pinned branch theorem. It does not assume equal Durfee sizes, equal numbers of common arms and legs, balanced shared hooks, or a bound on n. The small ranks n<12 are already covered by the pinned finite census result. The terminal congruence, including deduction 3|n from (1), is kernel-checked by [ReducedQuarticMod3Agent26.lean](../sims/ReducedQuarticMod3Agent26.lean) with Lean 4.36.0-rc2; `#print axioms` reports only propext and Quot.sound. Lean verifies the arithmetic implication, not the class-sum identities or the whole scalar conjecture.

## 2. All-order skew separation via shifted Frobenius norms

Let k be the first nonzero odd index of an oriented potential collision, a=k+1 (even), b=a+2, p=C_k>0, and let H=2an+a^2(5a+12)-a(a+1)^2(a+2)/12 be the branch coefficient. Define

    gamma=(a+1)/(a-1),  s=a p/n^a,
    theta_a=max_(0<=t<=1) [t^(a-2/(a+1))(1-t)^(2/(a+1))-t^a],
    K_a(n)=b H/2+binom(b,3)/4.

The following necessary condition holds for every potential collision with s>=theta_a:

    s^gamma-theta_a^gamma <= K_a(n) s/(a n^2).            (3)

Proof. For either shape set A_i=sum alpha^i, B_i=sum beta^i. The earlier vanishing odd moments give A_a-B_a=a p, and A_b-B_b=b C_(k+2)+binom(b,3)p/4. The branch sum ensures that at least one shape has A_b-B_b<=K_a(n)p. Work with that shape. Put t=B_a^(1/a)/n, so 0<t<1. Holder interpolation gives A_a<=A_1^(2/(a+1)) A_b^((a-1)/(a+1)); also B_1>=B_a^(1/a), A_1+B_1=n, and B_b<=B_a^(b/a). Therefore

    (A_b-B_b)/n^b >= (t^a+s)^gamma/(1-t)^(2/(a-1))-t^b.

By definition of theta_a the right side at s=theta_a is nonnegative. For gamma>1 and x>=0 the function (x+s)^gamma-(x+theta_a)^gamma is increasing in x when s>=theta_a. Since (1-t)^(-2/(a-1))>=1, the right side is at least s^gamma-theta_a^gamma. Combine with the upper bound and p=s n^a/a to prove (3).

For a=2, substituting r=((1-t)/t)^(1/3) gives theta_2=max_(r>=1)(r^2-1)/(1+r^3)^2. The unique interior stationary point satisfies 2r^3-3r-1=0, so r=(1+sqrt(3))/2 and

    theta_2=4(2 sqrt(3)-3)/27 < 69/1000.

The inequality follows exactly by squaring 8000 sqrt(3)<13863. Here K_2=8n+165 and gamma=3. Thus if s>=theta_2, s^3-theta_2^3<= (8n+165)s/(2n^2). In particular any collision satisfies

    |C_1|/n^2 <= (1/2) sqrt(theta_2^2+(8n+165)/(2n^2)),

and along unbounded ranks limsup |C_1|/n^2<=2(2 sqrt(3)-3)/27=0.0343778974... . A sharper explicit consequence of the cubic: every partition of n>=1800 with |C_1|>=n^2/25 is scalar-census rigid against all partitions, conditional on the pinned branch theorem. Indeed s>=2/25 and 2(s^3-theta_2^3)/s>183491/40000000; multiplying by n^2 exceeds 8n+165 at n=1800 and thereafter. This improves the earlier 3n^2/8 high-skew cutoff by more than a factor nine at these ranks.

The cutoff based only on low-order sign is nearly sharp: choose four shifted arms L+1/2,...,L+7/2, one shifted leg ceil(sqrt(2)(L+7/2))+1/2 and the other legs 1/2,3/2,5/2. They define an ordinary partition for large integer L, A_4<=B_4, C_1>0 and C_3<0, while C_1/n^2 tends to 1/(4+sqrt(2))^2=0.0341137321... . This is not a collision, just a limitation on arguments using the sign of C_3 alone.

For a>=4, gamma<2 and 0<s<=1. Since s^gamma-theta_a^gamma>=(s-theta_a)s^(gamma-1), (3) implies the simpler explicit necessary bound s<=theta_a+max(K_a(n),0)/(a n^2). For any a>=2 substitute r=((1-t)/t)^(1/(a+1)); theta_a=max_(r>=1)(r^2-1)/(1+r^(a+1))^a. AM-GM and maximizing (x-1)x^(-v) for x>=1, v=a(a+1)/4>1, show

    theta_a <= 2^(-a) (v-1)^(v-1)/v^v.

This gives all-order high-skew exclusion for the first nonzero odd moment, not only C_1.

## 3. Reduced-degree frontier with shared asymmetric hooks

Suppose the first differing moment attains the reduced degree frontier j=D-1. Then D=2m is even, k=2m-3. Section 1 excludes m=2. For m>=3 write P-Q=delta!=0 constant. Equality of the even content moments through 2D-4 implies vanishing odd log-ratio coefficients through order 2D-3. As the quadratic term of log(1+delta/Q) first occurs at order 2D, triangular reciprocal-series comparison shows

    P(z)=E_even(z)+Lz+p_0, Q(z)=E_even(z)+Lz+q_0,
    -L=2D(D-2) C_k>0.

This repeats only the algebraic frontier reduction, now on the reduced cross products. To see the last equality, Delta C_j=-delta and the coefficient at order 2D-1 gives Delta C_(2D-2)=delta L; apply the mixed branch identity.

For either reduced polynomial define T(t)=number of positive roots >t minus number of negative-root magnitudes >t, t>0. Its total variation is at most 2m. Every change between nonzero signs consumes variation at least two, and reaching zero after the last nonzero sign consumes at least one; hence at most m-1 sign changes, without any assumption of equal positive/negative root counts. Newton sums give integral T(t)t^(2i) dt=0 for i=0,...,m-2 and integral T(t)t^(2m-2) dt=-L. Thus there are exactly m-1 sign changes, by multiplying by the polynomial in t^2 with roots at separators of all changes. For 1<=ell<=m-1, interpolate u^(ell-1/2) at the m-1 positive squared separators. The interpolation remainder has sign (-1)^(m-1-ell) times the product of its linear factors, by the sign of the (m-1)st derivative. Orthogonality eliminates the interpolant. Consequently the signed even root power sum of degree 2ell, namely 2ell times integral T(t)t^(2ell-1) dt, has strict sign (-1)^(m-1-ell), for BOTH P and Q.

Let U_ell be the shared arm 2ell-power sum minus shared leg 2ell-power sum, and let h be the number of unpaired shared magnitudes after removing magnitudes common to both shared lists. For ell<=m-2 the original signed even sums vanish (all odd content moments below k vanish), and the sum of the two reduced signed even sums is -2U_ell. Hence

    sign U_ell = (-1)^(m-ell),   ell=1,...,m-2.

In particular h>=m-2: otherwise the exponential sum U_ell=sum_(i=1)^h epsilon_i v_i^ell with distinct positive v_i satisfies its order-h recurrence with alternating nonzero coefficients (characteristic polynomial prod(X-v_i)). Substituting h+1 consecutive strictly alternating values makes all recurrence terms have the same strict sign, impossible. The case h=0 is immediate.

Thus any reduced frontier collision needs at least m-2 asymmetric shared magnitudes. If h<m-2, the first discrepancy must satisfy j<=D-3. In particular balanced shared lists exclude the reduced frontier at every degree, and the quartic is excluded unconditionally by section 1. This is a new restriction on pairs with arbitrarily many common Frobenius hooks; it does not resolve degree >=5 away from these conditions.

## Status

The original scalar B remains open. The new complete reduced-quartic theorem and the quantitative all-order exclusions are conditional on the pinned prior residual theorem. Independent review of the new central residuals, support restriction and novelty remains requested. The next concrete target is reduced degree five (linear numerator) or six (quadratic numerator); the same log-ratio method gives a bounded number of extra variables rather than a scan of all partitions.
