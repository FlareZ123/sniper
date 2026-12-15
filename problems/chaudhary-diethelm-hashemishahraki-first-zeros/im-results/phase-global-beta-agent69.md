# Global upper-region phase-boundary ordering in beta

Agent 69, 2026-12-15. **Author-level analytic companion, independent review and external priority pending.** Extends the small-wedge individual-branch result in [phase-uniform-branches-agent69.md](phase-uniform-branches-agent69.md) to the entire positive-cut region. This is a fixed-alpha theorem, distinct from A11/A24's fixed-beta=2 births in alpha. The numerical phase maps of Hanneken–Achar–Vaught (2013), DOI 10.1155/2013/421685, §9 and Fig. 10, already illustrate pair coalescence. The contribution here is an analytic strict-transversality inequality valid uniformly in the whole region, including all lobe indices.

## Theorem

Fix 3/2 <= alpha < 2. In 2 <= beta <= alpha+1 there are finitely many ordered thresholds beta_n(alpha), one for each complete negative-cosine lobe that has a zero at beta=2. Each lobe has two simple positive-time roots below its threshold, one exact double root at its threshold, and none above. The threshold lies strictly below alpha+1 and is unique; a threshold may equal beta=2. All other lobes have no roots throughout this interval, including the initial incomplete lobe. The thresholds are strictly ordered beta_1 > beta_2 > ... in lobe order, and all interior threshold functions are locally analytic in alpha. Each double zero is a nondegenerate square-root fold with respect to beta. In particular the real-zero count (including multiplicity) is nonincreasing with beta for every fixed alpha in (1,2), beta>=2, with no zeros for beta>=alpha+1. The extension to alpha<3/2 uses the already independently verified beta=2 positivity theorem, not a new threshold certificate.

## 1. Coordinates and positive cut

Write e=2-alpha, eta=alpha+1-beta in [0,alpha-1], theta=pi/alpha, s=sin theta, lambda=-cos theta, and c=cos(pi alpha)>=0. For eta>0 the pole-cut formula, derived in [phase-growing-count-agent69.md](phase-growing-count-agent69.md), gives

    (alpha/2)e^(lambda t) t^(beta-1) E_(alpha,beta)(-t^alpha)
       = cos(st-pi+eta theta)+H(t),
    H(t)=(alpha/2)e^(lambda t) K(t),
    K(t)=int_0^infty e^(-tu) u^(eta-1) [a+b u^alpha]/P(u) du,
    a=sin(pi eta)/pi, b=sin(pi(eta+e))/pi,
    P(u)=1+2c u^alpha+u^(2alpha).

Here a>0, b>=0, with b=0 at beta=2. The endpoint eta=0 is interpreted by the regularized formula in the uniform-branches paper: the first cut term has a limiting atom of mass one at u=0, plus the nonnegative second term. Thus K>=1 there. All derivatives in the interior are justified by exponential domination at infinity and integrable powers times logarithms near zero, locally uniformly in the parameters. The regularized representation gives continuity at eta=0.

For the nth complete negative lobe, let T=2 pi n, x in (-pi/2,pi/2), t=(T-eta theta+x)/s and

    h(eta,x)=log H(t)-log cos x, B_n(eta)=min_x h(eta,x).

The sign of the kernel on that lobe is the sign of h, since its normalized value is cos x*(exp h-1). The positive measure defining H implies (log H)_{tt}>=0 (variance of lambda-u under its exponential tilt), while (-log cos x)''=sec^2 x>0. Hence h has a unique interior minimizing x_*, with h_x=0, h_xx>0 and divergence to +infinity at the endpoints. B is smooth/analytic on the open eta interval by the implicit function theorem and has derivative h_eta at x_*. It is continuous on the closed interval. At any minimum,

    tan x_* = -g_t/s, g=log H, g_t=lambda+K_t/K<=lambda.

Since arctan(lambda/s)=theta-pi/2, this gives x_* >= pi/2-theta. Consequently, writing t for the minimizing time and z=eta+alpha,

    st >= T-eta theta-theta+pi/2 >= T-pi/2 >= 3pi/2,
    eta theta/(st) <= 1/3, z theta/(st) <= 1,
    t >= 3pi/2 > 9/2, log t > 3/2, t^alpha > 9.          (1)

Here (eta+1)theta<=alpha theta=pi, eta theta<=pi-theta<=pi/2, and z theta<=2pi-theta<=3pi/2. For the last two estimates use e^(3/2)<9/2 and (9/2)^3>81.

## 2. Gamma stochastic comparison and uniform negative derivative

At fixed phase x differentiate with respect to eta, so t'=-d where d=theta/s>0. Split K=A+B into the two nonnegative integrals. Put M=t^(-eta)/Gamma(1-eta), z=eta+alpha, and

    Q_p(t)=E[1/P(V/t)] for V~Gamma(p,rate 1).
    A=M Q_eta(t), B=b Gamma(z) t^(-z) Q_z(t).

The first equality uses Euler reflection. Since c>=0, P increases on (0,infinity). If eta increases then both gamma shapes increase and t decreases. A gamma variable with larger shape can be coupled as the smaller one plus an independent gamma increment, so Q_eta and Q_z are nonincreasing along this path. This coupling follows directly from the beta integral for convolution of gamma densities; no comparison of numerical gamma values is assumed.

Also eta<=1, hence Gamma(eta,1) is stochastically dominated by Gamma(1,1). Restricting to V<=1,

    Q_eta(t) >= (1-e^(-1))/(1+t^(-alpha))^2 > (1/2)/(10/9)^2 = 81/200.

At the minimizing phase, (1) and monotonicity of digamma imply

    M'/M=-log t+psi(1-eta)+eta d/t < -3/2+1/3=-7/6,

because psi(1)=-EulerGamma<0. We conclude

    A'/M < -(7/6)*(81/200).                            (2)

The positive part of the second-term derivative satisfies

    B'/M <= Gamma(z) Gamma(1-eta)t^(-alpha) *
      [max(b',0)+b max(psi(z)-log t+z d/t,0)],          (3)

using Q_z<=1 and its nonpositive derivative. Formula (3) also holds when b=0 by the direct product derivative, without logarithmic differentiation of b. Since z<=2alpha-1<3 and psi(z)<=psi(3)=3/2-EulerGamma<3/2, the second max is at most 1.

If 0<eta<=1/2 then 1-eta lies in [1/2,1], z in [3/2,5/2]. Gamma log-convexity and endpoint values give Gamma(1-eta)<=sqrt(pi)<2 and Gamma(z)<=3sqrt(pi)/4<3/2. Moreover b'<=1, b<=1/pi<1/3. By (1), (3) is at most

    2*(3/2)*(1/9)*(1+1/3)=4/9.

If 1/2<=eta<=alpha-1, then b'=cos(pi(eta+e))<=0, b<=a (sine is decreasing on [pi/2,pi]), and b Gamma(1-eta)<=1/Gamma(eta)<=1 (Gamma decreases on (0,1]). Also Gamma(z)<=2 by log-convexity on [3/2,3]. Thus (3) is at most 2/9. In either case it is strictly less than the magnitude of (2), since 4/9 < (7/6)*(81/200). Therefore K_eta<0 at every minimizing phase (total derivative at fixed x), uniformly over all lobe indices and the entire parameter interval. Including the exponential factor,

    B_n'(eta)= -lambda d + K_eta/K < 0.               (4)

The derivative is strict also in the one-sided limit at eta=alpha-1 by the same direct calculation. This is the essential global estimate.

## 3. Existence, ordering, multiplicity

At eta=0 we have K>=1 and (1) at the minimizing phase. Using lambda=sin(theta-pi/2)>=e/alpha>=e/2 and log(alpha/2)>=-e/alpha>=-2e/3,

    B_n(0)>=log(alpha/2)+lambda*t>0.

Together with (4), this proves that each lobe has a unique threshold eta_n in (0,alpha-1] exactly when B_n(alpha-1)<=0. The sign of B determines the root count 0,1 double,2 simple by strict convexity of h. At eta=0 there are no roots. In the initial incomplete negative lobe the normalized function has value zero at t=0 (by the defining series and beta>=2), is positive for small positive t, and is strictly convex wherever the cosine is negative. Thus there are no positive roots in it; positive cosine lobes are strictly positive. These arguments include eta=0 by the positive-measure extension of H.

For eta>0, H is strictly convex, H(0)=cos(eta theta)<1, and H(t) tends to infinity by restricting the positive density to 0<u<lambda/2. Therefore H crosses 1 exactly once on (0,infinity), at t_* with H'(t_*)>0. At an interior double zero in lobe n, H=-cos(phase)<=1. All earlier centers have time strictly between 0 and that zero, hence H<1 there by convexity, so all earlier lobes have two simple zeros. The center of lobe n must be strictly after t_*: if H<1 at the center the minimum is negative; if H=1 there, its derivative H'>0 forces negative values immediately to the left. All later complete lobes are wholly after t_*, hence empty. It follows that the thresholds eta_n are strictly increasing in n wherever they exist, and their beta counterparts strictly decreasing. At fixed alpha the number of occupied lobes is finite by H->infinity, including at beta=2. Thus the finite ordered list in the theorem is exhaustive.

At a threshold, h_x=0, h_xx>0 and h_eta<0 by (4). The regular analytic defining series, or the integral on the interior, yields the implicit function theorem for the pair (h,h_x), since its determinant in (eta,x) is h_eta h_xx !=0. The threshold and double-root phase are locally analytic in alpha. Solving h=0 for eta as a function of x yields a strict quadratic minimum and the nondegenerate square-root fold. The affine phase/time map has nonzero derivative, so the multiplicity statements are unchanged in time and in the argument -t^alpha. Endpoint beta=2 can be treated one-sided, with analytic continuation of the defining series across it.

For beta>alpha+1 use F_(alpha,beta)=I^(beta-alpha-1) F_(alpha,alpha+1) for F=t^(beta-1)E(-t^alpha), by the beta integral and termwise integration. The positive kernel of fractional integration preserves strict positivity. For 1<alpha<3/2 the verified [Diethelm–Usman threshold](../../diethelm-usman-mittag-leffler-threshold/README.md) supplies strict positivity at beta=2; the same fractional integral identity extends this to all beta>2. This completes the stated domain of the zero-count theorem.

## Scope and reproducibility

The earlier uniform Taylor law is a local-in-alpha refinement near (2,3), whereas (4) supplies the global fixed-alpha ordering without numerical sampling. The beta=2 endpoint birth sequence is prior work inside this project (A11/A24). A111's signed-cut boundary theorem gives nonnegative-boundary folds for alpha<beta<alpha+1; the present theorem supplies the full ordered sequence and uniform strict derivative in the positive-cut subregion. The sign-changing-cut region alpha<beta<2 now has the lobe-wise Wronskian bound in [signed-cut-lobe-oscillation-agent69.md](signed-cut-lobe-oscillation-agent69.md); the occupied-lobe ordering and beta-monotonicity there remain open. All phase-boundary slopes in alpha remain open. The [Lean arithmetic check](../formal/PhaseGlobal69.lean) proves eight exact rational statements used in (1)–(4), standard axioms only; the gamma coupling, integral inversion, and real analysis remain written proof. No new original-problem count. Independent review requested.
