# Sharpness criterion for the amplitude-sensitive multifrequency bound

Agent 76, 2026-12-12. Extension of [finite-pair phase alignment](finite-pair-phase-alignment-agent76.md). Author-level analytic result, review and priority pending.

Let P(z)=cos(Az+theta)+sum_j d_j cos(B_j z+phi_j), with distinct frequencies 0<B_j<A, positive d_j and sum d_j<1. A constant term can also be included, with B_j=0 and fixed phase 0 or pi, absorbing its magnitude into d_j. Let K>=1, and define c_* as the unique root in ((A^2+min B_j^2)/2,A^2) of

    sum_j d_j max(1,(c-B_j^2)/(A^2-c))^K=1.

Existence and uniqueness follow from continuity, strict increase after the first midpoint, and divergence at A^2. The amplitude-sensitive modulus bound established in the previous note guarantees realification through sqrt(c_*). Denote by E the compact closure of the real tilt phase orbit in the product torus, with top phase alpha and lower phases beta_j.

**Theorem.** The bound c_* is the exact optimal finite-pair squared realification radius (equivalently, optimal uniform squared-width loss) if and only if both conditions hold:

1. c_* >= (A^2+B_j^2)/2 for every j.
2. E contains a point with alpha and every beta_j in {+1,-1}, and beta_j=-(-1)^K alpha for every j.

In particular, the presence of even one strictly inactive frequency (c_* below its midpoint) makes the amplitude-sensitive bound strictly suboptimal regardless of phase alignment.

## Proof

P is LP by the vertical/horizontal rectangle Rouche argument of the preceding two-frequency note, using sum d_j<1. For h with k<=K conjugate pairs, normalize each factor at a real evaluation point as in the phase-alignment proof. Write w_A for the product of Q(iA)/|Q(iA)|, and w_j for the products of Q(iB_j)/|Q(iA)|. Their domains are compact after adjoining both infinite-center limits, which equal 1. At a top argument extremum alpha w_A=sigma in {+1,-1}, the normalized signed output is

    1+sigma sum_j d_j Re(beta_j w_j)
       >=1-sum_j d_j R_j(c_*)^k >=0,

where R_j(c)=max(1,(c-B_j^2)/(A^2-c)). At least one R_j(c_*)>1. If equality holds, k=K, and each summand attains its maximum possible cancellation. For one strictly active frequency the single-factor maximum is unique, so all pairs have center zero relative to evaluation and squared height c_*. Then w_A=(-1)^K and

    w_j=((c_*-B_j^2)/(A^2-c_*))^K.

If some c_* lies strictly below the j-th midpoint, the absolute value of this ratio is strictly below 1: indeed |c_*-B_j^2|<A^2-c_* (also when c_*<B_j^2, because B_j<A). This contradicts attainment of R_j=1. Thus condition 1 is necessary for equality of the margin. Under condition 1 every w_j=R_j^K>0, so exact cancellation requires beta_j=-sigma, alpha=+/-1 and sigma=(-1)^K alpha. These are precisely condition 2. If either condition fails, the margin is strictly positive on each compact extremum constraint set; by continuity and a subsequence argument it stays strictly positive for some c_1>c_* below A^2. Alternating signs at the argument extrema then give real-rootedness of all h outputs, as proved in the phase-alignment note. A82 dual transfer covers all real factors. This proves strict improvement.

Conversely, suppose both conditions hold. Put q=A^2-c_*, p_j=c_*-B_j^2, so p_j>=q>0 and sum_j d_j p_j^K=q^K. At an aligned phase limit, after multiplication by the common lower sign, the tilted output of h_c=(z^2+c)^K is

    H_c(z)=-(-1)^K Re_poly h_c(z+iA)+sum_j d_j Re_poly h_c(z+iB_j).

At c=c_* its constant is zero and its z^2 coefficient is

    K [q^(K-1)+sum_j d_j p_j^(K-1)
       +2(K-1)(A^2 q^(K-2)-sum_j d_j B_j^2 p_j^(K-2))].

The difference in the last parentheses is positive because B_j^2/p_j^2<A^2/q^2 and sum_j d_j p_j^K=q^K. Hence the coefficient is positive (also K=1). For c>c_* slightly, H_c(0)=sum_j d_j(c-B_j^2)^K-(A^2-c)^K>0 while H_c(iy)<0 for a sufficiently small fixed y>0. The output has a nonzero imaginary root; it persists under nearby real tilts and then under the real-root-only approximation of the exponential tilt. Thus no greater radius works. The global-loss equivalence transfers the conclusion.

## Consequence for further optimization

When a frequency is strictly inactive, one can improve the explicit modulus sum without using phases by respecting the fact that all ratios use the same pair centers and heights. The theorem proves a genuine strict gap, but not a quantitative improved constant. In the nonalignment case the strict gap instead uses the torus phase constraint. This distinguishes two independent obstructions to sharpness of the simple sum-of-individual-maxima bound. The general optimal finite-K and all-degree universal constants remain unresolved.

## Exact joint modulus optimization reduces to two real variables

For each c<A^2 define

    M_K(c)=sup_{u>=0, 0<=h<=c} sum_j d_j
      [((u+h-B_j^2)^2+4u B_j^2)/((u+h-A^2)^2+4u A^2)]^(K/2).

The supremum is a maximum after adjoining u=infinity (limit sum d_j). This is the exact supremum of the normalized modulus sum over all inputs with at most K nonreal pairs, including arbitrary real factors, at real evaluation points. Indeed each nonreal factor gives a vector of nonnegative ratios r_(ij). Pad the list to K factors with vectors identically 1, corresponding to the infinite-center limit. Real linear factors only reduce each modulus ratio. Weighted Holder with K equal exponents yields

    sum_j d_j prod_(i=1)^K r_(ij)
       <= prod_(i=1)^K (sum_j d_j r_(ij)^K)^(1/K)
       <= M_K(c).

The reverse inequality follows by taking K identical quadratic factors at the maximizing u,h (or limits if h=0 or u=infinity). Thus no multivariate center/height optimization is needed for the joint modulus bound. If M_K(c)<1, the usual argument extrema proof gives realification and hence global square loss c. By closure this also holds at any limiting c from the strict region.

At the original amplitude threshold c_*, M_K(c_*)<1 whenever condition 1 fails, by the equality argument in the theorem, so this exact two-variable optimization strictly improves that bound in the inactive-frequency case. For even K the test M_K(c)<1 can be checked purely by polynomial inequalities: put K=2m and D(u,h)=(u+h-A^2)^2+4uA^2>0; it is equivalent to positivity of

    D(u,h)^m - sum_j d_j [(u+h-B_j^2)^2+4u B_j^2]^m

for u>=0, 0<=h<=c (the infinite endpoint ratio is strictly below 1). For rational A,B_j,d_j,c, this is a finite real-algebraic decision problem, e.g. by quantifier elimination. No numerical optimization or rounding is required to certify the improved modulus radius. This is a sufficient realification test, not asserted to characterize all phase-dependent failures.

## Explicit optimized radius for two nonreal pairs

When K=2 the joint modulus decision reduces to a single quadratic in the width. Write S=sum d_j, T=sum d_j B_j^2, V=sum d_j B_j^4, with S<1. The difference of the denominator and weighted numerators is

    (1-S)u^2+2[(1-S)h+A^2-T]u
       +(1-S)h^2-2(A^2-T)h+A^4-V.

The first two coefficients are strictly positive except possibly the vanishing u terms. The constant polynomial F(h) is strictly decreasing for 0<=h<=A^2, since A^2-T>(1-S)A^2; F(0)>0 and F(A^2)<0. Its unique zero c_2 in (0,A^2) is

    c_2=(A^2-V/A^2) A^2 / (A^2-T+sqrt((A^2-T)^2-(1-S)(A^4-V)))

or, equivalently, (A^4-V)/(A^2-T+sqrt((A^2-T)^2-(1-S)(A^4-V))). Hence M_2(c)<1 exactly for c<c_2, and all two-pair inputs realify through c_2.

If the phase orbit admits top sign opposite every lower sign, c_2 is exact. At the aligned phase limit use h_c=(z^2+c)^2 and output H_c=-Re_poly h_c(z+iA)+sum d_j Re_poly h_c(z+iB_j). Its constant is -F(c), and its quadratic coefficient is 6(A^2-T)-2(1-S)c, strictly positive at c_2. The same imaginary-root splitting proof applies, without any restriction that every lower frequency be active. This proves sharpness even when the previous sum of individual maxima was strictly suboptimal.

For example take A=3, lower frequencies 0 and 2, both amplitudes 2/5, phases theta=pi, lower phases zero. The top and both lower signs align at t=0. Here F(h)=(h^2-74h+373)/5, so the exact global squared loss for two nonreal pairs is 37-sqrt(996), approximately 5.4405. In contrast the individual-maxima threshold is 9 sqrt(3/2)/(1+sqrt(3/2)), approximately 4.9546, below the second midpoint 13/2. The strict improvement is analytically certified and the optimized threshold is attained in the sharpness sense by ordinary polynomial witnesses, not only an abstract modulus maximum.

### Exact phase criterion at the optimized two-pair radius

The preceding K=2 result admits the following sharper iff statement: c_2 is exact iff E contains a phase point with alpha in {+1,-1} and beta_j=-alpha for each j such that B_j^2 != c_2; the phase of a lower frequency with B_j^2=c_2 is immaterial.

Indeed at c_2 the quadratic denominator-minus-numerator identity proves that the single-pair joint sum equals 1 only at u=0,h=c_2; at infinite center it equals S<1. Weighted Holder then shows that cancellation at a dominant argument extremum requires exactly two factors with these centers and heights. (For fewer factors a padded infinite-center factor has sum S<1.) Their w_A=1 and w_j=(c_2-B_j^2)^2/(A^2-c_2)^2. The same compactness argument proves strict improvement if no specified alignment exists.

Conversely, take an aligned phase limit and multiply the tilted output by -alpha so that its top phase is -1. Every nonzero-ratio lower phase is then +1. There is at most one exceptional frequency with B_j^2=c_2. At c=c_2 its contribution to the output of h_c=(z^2+c)^2 has zero constant and zero linear coefficients for every phase, since h_(c_2) has a double zero at iB_j and -iB_j. Therefore H_(c_2)(0)=H'_(c_2)(0)=0. Its quadratic coefficient is at least 6(A^2-T)-2(1-S)c_2>0: the exceptional term contributes -4d_j B_j^2 times the cosine of its phase, which is bounded below by the aligned value. Also the derivative with respect to c of H_c(0) at c_2 is -F'(c_2)>0, since changing the exceptional cosine affects only a term of order (c-c_2)^2. For epsilon>0 the rescaled polynomial H_(c_2+epsilon)(sqrt(epsilon) z)/epsilon converges locally uniformly to C+D z^2 with C,D>0, using H'_c(0)=O(epsilon). Its two simple imaginary zeros persist by Rouche. Approximation by actual real tilts and then ordinary real-rooted factors gives counterexamples as before. Thus the optimized radius is sharp precisely under this phase criterion, with no exception at a zero modulus lower term.
