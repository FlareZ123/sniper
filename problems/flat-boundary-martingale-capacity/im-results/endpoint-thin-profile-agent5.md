# Theorem 10: favored-endpoint obstruction, descending-tail clearance and thin-profile axial exactness

Agent 5, 2026-12-07. Analytic author-level companion to [Theorem 6](axial-exterior-cap-obstruction-agent5.md) and [Theorem 9](horizontal-cap-clearance-agent5.md). Independent review and external priority pending; no additional original-problem count. In every integer transverse dimension m>=1, an optimizing strictly exterior tilted cap must end strictly before its favored axial endpoint, and the remaining descending tail has explicit positive length. As a consequence, **every fixed continuous concave homothetic profile is exactly axial at all sufficiently small axial scales**, including nonsmooth and capped profiles. Together with [Theorem 4](general-axial-stress-agent5.md), possible failures for a fixed profile are restricted to intermediate aspect ratios. The general all-scale weighted case is not settled.

## 1. Statement

Use the signed weighted meridian D={(t,z): a<=t<=b, |z|<=r(t)} for a continuous concave r positive on (a,b), with volume |z|^(m-1) dt dz and true boundary |z|^(m-1) ds (the common factor 1/2 is immaterial). The capacity and axial value are as in Theorems 1 and 6. By Theorem 6 any nonaxial excess has an optimizing hinge (z-g(t))_+ after reflections, where g(t)>0 on [a,b] and g strictly decreases affinely. Its positive cap C has axial support closure [alpha,beta], alpha<beta. Set L=beta-alpha, R=max_{[alpha,beta]} r, u=g(alpha)/R, v=g(beta)/R. Then 0<v<u<=1. Let

    H(x)=(u-(u-v)x)^m,  A=u^m,  B=v^m,
    I=int_0^1 H(x) dx,   J=int_0^1 x H(x) dx,
    U=(1-I)/(2-A-B),    Q=J/B,
    q=(u-v)/v >0,       d=b-beta.

**Theorem 10A (endpoint and tail obstruction).** At a maximizing exterior hinge with capacity lambda,

    lambda <= L U < L,       Q > U > 0.

In particular beta<b. At every remaining possible optimizer the descending right tail satisfies

    Q/U - 1 < [m/(L g(beta)^m)] int_beta^b (t-alpha) r(t)^(m-1) dt
             <= (m/g(beta))(d+d^2/(2L)),                        (1)

and also

    Q/U - 1 < (L/g(beta)) [1/q + 1/((m+1)q^2)].                (2)

These conditions apply even with nonzero physical end radii, arbitrary corners and plateaus, and arbitrarily many bends. In conjunction with Theorem 9, any surviving optimizer for integer m>=2 contains the entire global maximum plateau, has positive left and right radial deficit moments, ends strictly before b, and must have enough descending tail to satisfy (1) and (2). The tilted cut's axis intercept being exterior is essential to (2).

**Theorem 10B (thin-profile exactness).** Fix a continuous concave profile r0 on [a0,b0], positive in the interior, and integer m>=1. For the physical profiles r_e(t)=r0(t/e), t in [e a0,e b0], there exists e0>0 such that for every 0<e<e0 the unrestricted capacity equals the explicit axial value of Theorem 1. No strictly exterior tilted hinge can maximize in this regime. This applies to circular bodies and all centered tangential homothetic bases by the existing weighted-meridian comparison and attainment theorem. Together with Theorem 4, every fixed profile is exact both for sufficiently small and sufficiently large axial stretch; in m=1 Theorem 7 already gives every scale. The threshold e0 is existential, not a sharp explicit formula.

## 2. A strict scalar comparison

For 0<v<u<=1, m>0 put a=u^m and b=(v/u)^m in (0,1). Let F(x)=H(x)/a=(1-(1-v/u)x)^m and i=int F, j=int xF. Thus I=a i, J=a j, B=a b, Q=j/b. Since F(x)>b for x<1, j/b>1/2. Strict convexity of 1/F gives, for 0<x<1,

    1/F(x) < (1-x) + x/b,
    b(1-F(x)) < (1-b) x F(x).

The second inequality follows by multiplication by bF(x)>0 and rearrangement. Integration gives j/b > (1-i)/(1-b). On the other hand

    U = [(1-a)+a(1-i)]/[2(1-a)+a(1-b)]

is a convex combination of 1/2 and (1-i)/(1-b) (the second weight is positive). Hence Q>U. Since I>B, 1-I<1-B<=2-A-B, so 0<U<1. This proof includes noninteger m>0 at the scalar level. A useful additional bound for m>=1 follows by integrating the mean-value bounds m v^(m-1)(1-y)<=1-y^m<=m(1-y) for y in [v,1]:

    v^(m-1)/2 <= U <= 1/(2 v^(m-1)).                            (3)

Here the average affine deficit 1-u+(u-v)x is exactly half its sum at the endpoints. In particular U tends to 1/2 if v tends to 1, even if the two endpoint deficits vanish at very different rates.

## 3. Cap upper bound and central-cell lower bound

Theorem 6 supplies an optimal martingale preserving the two reflected positive caps and the central cell {|z|<g(t)} separately, with target lambda times true boundary on each positive cap. Thus lambda=M(C)/S(C); the central target is at most lambda times its true boundary, with no mass available on either artificial chord. Endpoints of the chords are boundary-null.

The cap volume is

    M(C)= int_alpha^beta (r^m-g^m)/m dt <= L R^m(1-I)/m.

The true free arc goes from the left chord endpoint (height g(alpha)) to some point of maximum height R, then to the right chord endpoint (height g(beta)); vertical endcap segments are included if the chord hits a true cap. Even when a maximum is at an endpoint, the corresponding zero-length variation contribution is valid. Along each piece ds>=|dz|, and the two radial variations therefore give

    S(C) >= [2 R^m-g(alpha)^m-g(beta)^m]/m = R^m(2-A-B)/m.

This proves lambda<=LU<L. No centroid approximation or smoothness was used.

Use the nonnegative convex axial test (t-alpha)_+ on the central cell. The symmetry factor 2 cancels on its upper and lower halves. For t in (alpha,beta) the central radius is exactly g(t) and there is no true lateral boundary in this cell. Outside the cap on its right, r<=g. The central true b-cap has radius min(r(b),g(b)); if beta<b then this equals r(b), and r(beta)=g(beta). The test vanishes for t<=alpha. Consequently the central martingale gives the exact necessary inequality

    L^2 R^m J/m + int_beta^b (t-alpha) r(t)^m/m dt
      <= lambda [int_beta^b (t-alpha) r(t)^(m-1) sqrt(1+r'(t)^2) dt
                 +(b-alpha) min(r(b),g(b))^m/m].               (4)

If beta=b the integrals vanish and min(r(b),g(b))=g(beta) because the cap reaches the endpoint. Thus (4) requires Q<=lambda/L<=U, contradicting Section 2. This excludes every favored-endpoint cap, including genuine two-branch caps and the equality crossing at b.

If beta<b, r is nonincreasing to the right of beta. Indeed concavity of r-g, positive immediately to the left of beta and zero at beta, gives nonpositive right secant slopes there; g is strictly decreasing. Thus sqrt(1+r'^2)<=1-r' a.e. Concave continuous r is absolutely continuous, so integration by parts of r^m gives

    int_beta^b (t-alpha) r^(m-1)(-r') dt + (b-alpha)r(b)^m/m
      = L g(beta)^m/m + int_beta^b r^m/m dt.

Write W=int_beta^b (t-alpha)r^(m-1)dt. Substituting into (4) and subtracting the tail volume gives

    L^2 R^m J/m <= lambda L g(beta)^m/m + lambda W
                        + int_beta^b [lambda-(t-alpha)] r^m/m dt
                     < lambda [L g(beta)^m/m + W].

Strictness follows from d>0, positive interior r and lambda<L<=t-alpha on the tail. Normalize by L^2 g(beta)^m/m and use lambda/L<=U to obtain the strict first inequality in (1). The second follows from r(t)<=g(beta) and m>=1. Finally positivity of the strictly exterior g at b implies d<L/q. Also r(t)<=g(t)=g(beta)(1-q(t-beta)/L) for beta<=t<=b. The positive integrand bound, extended to the intercept, gives

    W < L^2 g(beta)^(m-1) int_0^(1/q) (1+x)(1-q x)^(m-1) dx
      = L^2 g(beta)^(m-1)[1/(m q)+1/(m(m+1)q^2)].

This proves (2). In the m=1 case interpret the zeroth power in this integral as 1, including its endpoint by continuity. The right-tail obstruction depends on the central-cell constraint; centroid matching inside the cap alone does not give it.

## 4. Thin-profile theorem

Let R0=max r0, D0=b0-a0, and let ell(z) denote the length of the superlevel interval {x:r0(x)>=z}. It is nonincreasing for 0<z<R0. Its limit as z increases to R0 is the length ell_R of the maximum plateau, possibly zero. If r0 is constant, the body is reflection-symmetric and the prior symmetry theorem applies at every scale. Suppose r0 is nonconstant.

Work in the scaled axial coordinate x=t/e. On the true upper roof the reference measure is r0(x)^(m-1) sqrt(e^2+r0'(x)^2) dx, together with the two radial endcap measures z^(m-1) dz. As e decreases to zero its radial projection tends weakly, and against every bounded continuous radial test, to

    2 z^(m-1) dz on (0,R0).

Indeed sqrt(e^2+r0'^2) is dominated by 1+|r0'| for e<=1 and converges to |r0'|. The monotone rising and descending pieces of r0, together with their endcaps, each traverse the full interval [0,R0]; the flat maximum contributes zero in this limit. Change variables on the monotone absolutely continuous pieces, or integrate a primitive of z^(m-1) times the radial test, to obtain the displayed exact measure. The upper volume measure divided by e has radial projection z^(m-1)ell(z) dz by horizontal slicing. Both half-meridian normalizations agree. In particular the global mass ratio q0 satisfies

    q0(e)/e -> C0 := int_{a0}^{b0} r0(x)^m dx/(2 R0^m)>0.

Suppose the conclusion fails along e_j decreasing to zero. Theorem 6 gives a maximizing strictly exterior hinge for each counterexample (and would give one even for a nonaxial maximizing tie, after replacing by a complementary hinge if needed in the flat case). Reflect x if necessary; pass to a subsequence with the same orientation. The normalized g_j in physical coordinates is strictly decreasing affine and positive everywhere. Denote the cap endpoints by alpha_j,beta_j, its physical span by L_j=e_j ell_j and its maximal radius by R_j. By Section 3, lambda_j<=L_j U_j<L_j. But lambda_j>=q0(e_j), so ell_j is bounded below by a fixed positive number and above by D0.

Let delta_j=g_j(alpha_j)-g_j(beta_j)>0, and h_j=g_j(beta_j). All endpoint heights are at most R0. Inequality (2) becomes

    Q_j/U_j-1 < (L_j/delta_j)[1+h_j/((m+1)delta_j)].            (5)

We claim delta_j->0. Otherwise pass to a subsequence delta_j>=delta_*>0. The right side of (5) tends to zero since L_j<=e_j D0. If h_j has a positive limit (pass to a further subsequence), the normalized endpoints u_j,v_j and R_j converge to a parameter pair 0<v<u<=1, because R_j>=g_j(alpha_j)>=delta_*. Section 2 gives a strictly positive limiting left side, a contradiction. If h_j->0 instead, then

    Q_j = int_0^1 x [g_j(alpha_j+L_j x)/h_j]^m dx
         >= (g_j(alpha_j)/h_j)^m /[(m+1)(m+2)] -> infinity,

using g_j(alpha_j+L_j x)>=g_j(alpha_j)(1-x) and the beta integral. Since U_j<1 this is also a contradiction. Thus delta_j->0.

In scaled coordinate x the absolute slope of g_j(e_j x) is delta_j/ell_j, tending to zero. Its values on the cap lie in [0,R0]; hence along a subsequence it converges uniformly on [a0,b0] to some c in [0,R0]. There are two cases.

If c<R0, use the actual maximizing hinge h=(z-g_j(e_j x))_+ (on the upper meridian; it is zero on the lower half). Uniform convergence to (z-c)_+, the roof dominated convergence just established and the fixed scaled volume give

    lambda_j/e_j -> [int_0^R0 z^(m-1)ell(z)(z-c)_+ dz]
                   /[2 int_0^R0 z^(m-1)(z-c)_+ dz] < C0.

The strict inequality is the opposite-order covariance identity under the probability proportional to z^(m-1) dz. The width ell is nonincreasing and nonconstant on positive-measure intervals for a nonconstant continuous concave profile, while (z-c)_+ is increasing strictly on (c,R0). There exist two positive-measure intervals, one lower and one upper, with both a strict width decrease and a strict test increase: choose the upper interval sufficiently near R0 and above c, and a lower interval on which the width is strictly larger. Thus covariance is strictly negative. The denominator is positive since c<R0. This contradicts lambda_j/e_j>=q0(e_j)/e_j->C0.

If c=R0, the positive cap support in scaled x lies in {r0>=R0-o(1)}, so limsup ell_j<=ell_R by continuity from above of interval length. Its peak R_j tends to R0 and both normalized endpoint heights u_j,v_j tend to 1. By (3), U_j->1/2. Therefore

    limsup lambda_j/e_j <= limsup ell_j U_j <= ell_R/2 < C0.

The final strict inequality follows because the continuous nonconstant profile is positive on the interior and strictly below its maximum on a set of positive measure. Again contradiction. These exhaust all possible sequences of exterior optimizers as e->0. Therefore an e0 exists below which none can maximize. Theorem 6 proves unrestricted axial exactness and exclusion of every nonaxial genuinely nonaffine maximizing meridian hinge in this range.

## 5. Evidence and limits

[Lean scalar algebra](../sims/EndpointCap5.lean): four declarations kernel PASS in Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. [Exact rational diagnostic](../sims/check_endpoint_cap5.py): PASS 7600 positive endpoint pairs (m=1..40), strict harmonic comparison, thin-limit bounds and exact affine-tail envelope integral. These checks do not formalize the martingale geometry or the limiting argument. The proof is analytical and depends on Theorems 1 and 6 and the prior weighted-meridian reduction. Independent review and external priority are pending. The surviving weighted case is genuinely interior two-branch caps at intermediate aspect ratios. No original verified-count change.
