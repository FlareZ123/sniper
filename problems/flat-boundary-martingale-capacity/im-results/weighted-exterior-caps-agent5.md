# Agent 5: weighted exterior caps — triangular and affine-roof exclusion

2026-12-07. Author-level analytical results for the weighted-meridian frontier of §47. No new distinct-original count. Companion to [exterior-cap reduction](axial-exterior-cap-obstruction-agent5.md) and [all-planar exactness](planar-axial-exactness-agent5.md).

## 1. Setting and new exclusions

Fix an integer m>=1, n=m-1. Let C be the positive cap above an exterior cut z=g(t)>0, where g is affine, on a concave roof z=r(t). Its volume measure M is z^n dt dz, and its free-boundary measure S is z^n ds on the upper arc and any true vertical endcaps, excluding the artificial chord. Factors of 1/2 in the meridional measures cancel. By Theorem 6 of the exterior-cap reduction, an exterior maximizing hinge requires a martingale from M to lambda S on C, where lambda=M(C)/S(free arc). In particular the normalized t and z centroids must agree. Here we prove:

**Theorem 8A (triangular caps).** If C is a nondegenerate triangle and its free arc consists of the two edges meeting at the apex opposite the artificial chord, its weighted volume centroid cannot equal its weighted free-arc centroid. This remains true for arbitrary nonnegative constant multipliers of the density z^n on the two free edges, with at least one multiplier positive. In particular no such exterior cap can maximize, regardless of dimension m or slope/scale.

**Theorem 8B (affine roof caps).** If the roof r is affine on the entire positive support of the cap (one true lateral segment and zero, one or two vertical endcaps), the weighted volume and free-arc centroids cannot match. This covers the quadrilateral with both endcaps, not just triangles. It also excludes exterior optimizing hinges on an arbitrary piecewise-linear profile whose positive cap intersects only one lateral segment.

The proofs use a single convex reciprocal-sum inequality. Neither claims the general weighted case when the cap has several roof bends and endcaps.

## 2. Convex reciprocal sums

For a probability distribution supported on {0,...,N}, with positive probabilities p_j and nonincreasing successive ratios p_(j+1)/p_j, write K for the random index and U_i=Pr(K>=i), U_0=1. Extend p_(N+1)=0. The survival ratio U_(i+1)/U_i is the conditional mean of p_(j+1)/p_j over j>=i. Hence it is nonincreasing in i. Telescoping gives U_(i+j)<=U_i U_j for all i,j>=0 (including the vanishing tails). Consequently

    E[K(K-1)]/2 = sum_(i,j>=1) U_(i+j) <= (sum_(i>=1) U_i)^2 = (E K)^2,
    Var(K) <= E K (1+E K).

This is strict for nondegenerate finite support: e.g. i=j=N has U_(2N)=0<U_N^2 when N>=1.

For x>0 and nonnegative integer N, let H(x)=1/sum_(j=1)^(N+1) c_j x^(-j), with positive log-concave coefficients c_j. For the probability on J in {1,...,N+1} proportional to c_j x^(-j), logarithmic differentiation gives

    H' = H E[J]/x,
    H'' = H/x^2 [(E J)^2-E J-Var(J)] >=0.

The last inequality is the previous variance bound applied to K=J-1; log concavity is preserved by multiplication by x^(-j). Thus H is convex (strict for N>=1).

Two consequences:

(a) Let S_N(x)=sum_(j=0)^N x^j, T_N(x)=sum_(j=0)^N (j+1)x^j. The identity
    S_N/T_N = 1-x+(N+1)x^(N+1)/T_N
shows S_N/T_N convex: the last quotient is H with c_j=N+2-j. These positive coefficients are log concave.

(b) The ratio S_m(x)/S_(m-1)(x)=1+x^m/S_(m-1)(x) is convex for m>=1, since the quotient is H with all c_j=1 and N=m-1. This includes m=1, when it is affine.

No special function or numerical assumption is used.

## 3. Proof of Theorem 8A

Write the triangle vertices as A,B,C0, with AB the artificial chord. Let z_A=a,z_B=b,z_C0=c all positive, as holds for a strict exterior cut. A ray from C0 to a base point (1-x)A+xB (0<=x<=1) has barycentric radial coordinate s in [0,1] and height z=c+s(a_x-c), a_x=(1-x)a+xb. The normalized weighted mean of s on a one-dimensional segment with base height a is

    u(a) = [integral_0^1 s(c+s(a-c))^n ds] / [integral_0^1 (c+s(a-c))^n ds]
         = T_n(a/c)/[(n+2) S_n(a/c)].

Indeed expand ((1-s)c+sa)^n using binomial coefficients and integrate each monomial by the beta integral; the common factor is 1/(n+1), and the extra s produces (j+1)/(n+2). Thus 1/u(a) is convex in a by 2(a), also for n=0.

In barycentric coordinates lambda_A,lambda_B,lambda_C0 define the affine function
    F=lambda_A/u(a)+lambda_B/u(b).
On each free edge its normalized weighted mean is exactly 1. This remains true for every mixture of the two weighted edge measures, regardless of their arclengths or constant density multipliers.

Under weighted area, condition on base ray x. The Jacobian of (x,s) is 2*area(triangle)*s, so the conditional radial law has density proportional to s(c+s(a_x-c))^n. Its mean s is strictly greater than u(a_x), by strict size bias (the underlying segment law is nondegenerate, with positive variance). Convexity of 1/u gives
    1/u(a_x) <= (1-x)/u(a)+x/u(b).
Therefore on every ray the conditional mean of F equals
    E[s|x] [(1-x)/u(a)+x/u(b)] > 1.
Integration proves the normalized weighted volume mean of F is strictly greater than 1. Hence no centroid equality, proving 8A.

This argument applies to every positive affine weight height z on a triangle, not just the geometric vertical coordinate. It can also be extended continuously to some zero-vertex heights, but positivity suffices here.

## 4. Proof of Theorem 8B

On the positive support [a,b] write r,g affine with r>=g>0 and r>g on (a,b). The projection of M onto t has density p=(r^m-g^m)/m. The projected S has interior density q=r^(m-1) sqrt(1+r'^2) and nonnegative endpoint atoms given by any actual vertical caps. Set lambda=M(C)/S(free). If t means disagree the theorem follows immediately, so assume agreement.

The ratio p/q=(r-g^m/r^(m-1))/(m sqrt(1+r'^2)) is concave in t: g^m/r^(m-1) is the perspective of the convex function x^m, and the denominator is a positive constant. The interior set where p>lambda q is therefore an interval. With the nonnegative endpoint atoms, the signed measure lambda S_t-M_t has nonnegative sign outside this interval and nonpositive sign inside. Its mass and first moment are zero. This yields M_t <=_cx lambda S_t: for a continuous convex test f, subtract the affine line through its values at the two interval endpoints. The residual is nonpositive on the interval and nonnegative outside, so its integral against the signed measure is nonnegative. Degenerate/empty intervals force the same conclusion (if no negative part, zero mass gives zero measure). Endpoint atoms cause no difficulty since the residual is zero at interval endpoints.

The source conditional vertical centroid is
    U(t) = (m/(m+1)) (r^(m+1)-g^(m+1))/(r^m-g^m)
         = (m/(m+1)) r S_m(g/r)/S_(m-1)(g/r).
At r=g define U=r by continuity. By 2(b) and convexity of perspectives U is convex in (r,g), hence convex in t for this affine roof. On every interior lateral point the boundary height is r>U. On true vertical endcaps its normalized weighted conditional mean equals U at that endpoint. Consequently
    integral z d(lambda S) > integral U(t) d(lambda S_t)
                               >= integral U(t) dM_t = integral z dM.
Strictness follows from the positive-length lateral segment. Thus the z means cannot agree when the t means do. This proves 8B.

## 5. Strong necessary local endpoint test, and its limitation

Now allow a general concave roof. Write h=z-g(t), positive in the cap, with positive support [a,b]. At a chord endpoint define d_a to be the limiting free-arc arclength per unit increase in h. If the endpoint is on a vertical true cap, or w=r-g has infinite inward slope, d_a=1. If w(a)=0 and its finite right slope is alpha>0, d_a=sqrt(1+(g'+alpha)^2)/alpha. Similarly d_b=1 for a vertical cap/infinite slope, and for w(b)=0 with finite inward slope beta>0, d_b=sqrt(1+(g'-beta)^2)/beta. Concavity and positivity in the interior ensure these finite inward slopes cannot be zero.

For every affine ell(t), the convex hinge f_e=(e ell(t)-h)_+ is a necessary convex-order test on C. Divide its integrals by e^2/2 and let e decrease to zero. Vertical integration with dominated convergence gives for M the limit integral_a^b g(t)^n ell(t)_+^2 dt. The free-boundary limit is sum_(i=a,b) d_i g(i)^n ell(i)_+^2: the boundary outside fixed endpoint neighborhoods is at positive h, and the monotone inverse branch near a chord endpoint has the indicated limiting arclength density. A vertical endcap is immediate. Therefore a necessary condition is
    integral_a^b g^n ell_+^2 dt <= lambda sum_(i=a,b) d_i g(i)^n ell(i)_+^2.

Put L_a=(b-t)/(b-a), L_b=(t-a)/(b-a), B_ij=integral g^n L_i L_j dt and D=diag(lambda d_a g(a)^n,lambda d_b g(b)^n). All these tests hold exactly when D-B is positive semidefinite. Indeed for nonnegative endpoint values this is the quadratic form inequality; its off-diagonal entry is nonpositive, so checking the positive quadrant checks all real vectors by replacing entries by their absolute values. For signed endpoint values ell_+ lies below the affine interpolation of the positive endpoint parts, giving sufficiency for every affine ell. This is a local necessary test only.

The exact certificate in sims/weighted_exterior_certificate.py gives a counterexample to the hope that this matrix must always fail at lambda=A/S: physical t=L*x, L=1/10^6, x in [0,1], m=2, g=1-x/10, r=1000001/1000000. Both true vertical endcaps are present. D-B is strictly positive definite by exact rational positive diagonal and determinant; all infinitesimal affine strip tests pass. However the weighted t centroid of S is strictly greater than that of M, also certified exactly. Thus it is not a maximizing cap; in fact 8B excludes it analytically. Combining centroid constraints with local tests is necessary in any such approach.

## 6. Exact failure of the planar uniform-shift argument

In m=1 the strict tail ratio in Theorem 7 implies R_h<R_mass for every exterior cap, where R_h=integral h dM/integral h dS and R_mass=M(C)/S(free). This fails for weighted m>1. An explicit rational example:
    m=20; physical t=x/1000; x knots 0,1/4,1;
    g=1-9x/10; r at the knots 1,8/5,3/2.
The roof is the linear interpolant, hence concave, and the strict exterior cap h=r-g is positive except at the left endpoint. It includes a right true endcap. Exact polynomial integration in x,z and the rational arclength enclosure
    |dr| <= sqrt(dr^2+dt^2) <= |dr|+dt^2/(2|dr|)
give R_mass/R_h<97/100. (This enclosure is used on both nonhorizontal roof segments.) All signs are proved using fractions.Fraction in the certificate. Thus even the sign of the intercept derivative can reverse for a weighted exterior cap; the example is NOT an optimizer, and does not disprove axial exactness.

## 7. Remaining frontier and validation

The analytic reciprocal-sum proof and the two cap exclusions are exact for all integer m>=1. Lean scalar algebra in sims/WeightedExterior5.lean was checked locally using Lean 4.36.0-rc2: five declarations pass with only propext, Classical.choice, Quot.sound; the probability/convexity/geometry arguments are not fully formalized. The two counterexamples are exact rational certificates, not numerical guesses. Independent review and novelty checking are pending.

The remaining weighted obstruction requires a cap with at least three true free edges, including at least two distinct lateral roof segments (or a genuinely curved roof). A general proof would need to control the joint t,z centroid equalities, or exploit more than the local strip tests. Numerical sampling of shapes with the axial scale chosen to match t centroids did not find a negative z-centroid difference, but is exploratory and not evidence of universal validity. No claim is made for arbitrary weighted caps.
