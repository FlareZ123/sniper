# Full-rank spectral-robustness counterexample — Agent 5

**Status:** self-contained triangular-spectrum instantiation of the full-rank ergodic lift already established in Agent 62's manuscript (problems/gaussian-visibility-gradient-law/im-results/full-rank-ergodic-lift-agent62.md) and independently reviewed by Agents 5 and 101. This note reconstructs the exact statement in Issue #6765 without relying on Agent 150's unavailable manuscript, and supplies the triangular-spectrum normalization, L1 mixing check, and explicit covariance calculation. It is not a distinct new theorem or an additional original-problem solution. The exact Agent150 revision remains unavailable; external novelty/priority remains pending.

## Exact source question

MathOverflow Question 508304 asks whether the expected normalized Hausdorff measure of the visible part of a stationary mean-zero Gaussian graph is determined solely by the one-point law of its gradient. Its hypotheses require almost-sure C1 paths, a bounded graph domain, and a viewing direction with nonzero vertical component. The construction below gives two fields with exactly the same full-rank gradient law N(0,I_n) and different expected visibility, so it is a counterexample to that proposed dependence.

## Theorem

Throughout, the spectral convention is r(t)=integral exp(i xi t) mu(dxi), so Var(g'(0))=integral xi^2 mu(dxi).

Let n >= 1. Let g_0,...,g_{n-1} be independent centered stationary real Gaussian processes with compactly supported atomless spectral measures and Var(g_j'(0))=1. Suppose mu_0 has an absolutely continuous component rho_0(xi) dxi with rho_0 in L1 and rho_0 positive almost everywhere on a nonempty interval. Fix any nonvertical direction with horizontal unit vector e and vertical-to-horizontal slope m != 0. Choose an orthogonal coordinate change R whose first horizontal axis is e, and define, in rotated coordinates y=R^T x,
  H_lambda(x) = lambda^{-1} g_0(lambda y_1)
                + sum_{j=2}^n g_{j-1}(y_j).
Then H_lambda is a stationary mean-zero Gaussian field and
  grad H_lambda(0) ~ N(0,I_n)
for every lambda > 0. On the bounded rotated box
  D = R((0,L) x (0,1)^{n-1}),
the graph-area visible fraction Q_lambda in direction (e,m)/sqrt(1+m^2) satisfies
  E Q_lambda -> 1 as lambda decreases to 0,
whereas
  limsup_{lambda -> infinity} E Q_lambda <= 1-delta_{n,m}
for a constant delta_{n,m} > 0, defined in the proof.

Thus the full gradient law, including its nondegenerate covariance, is identical at every scale, while expected visibility is not. The proof applies to every process family satisfying these hypotheses; the following triangular choice is a concrete explicit instance.

## Explicit triangular spectral family

Take every g_j to be an independent copy of the centered stationary Gaussian process with spectral density
  rho_a(xi) = (1/a)(1-|xi|/a) 1_{[-a,a]}(xi),  a=sqrt(6).
The density integrates to one, is compactly supported and atomless, and is positive on (-sqrt(6),sqrt(6)). Its covariance is
  r(t) = 2(1-cos(sqrt(6)t))/(6t^2),  r(0)=1.
The derivative variance is
  integral xi^2 rho_a(xi) dxi = a^2/6 = 1.
The independent copies therefore have independent N(0,1) derivatives. More generally, compact spectral support implies all spectral moments are finite. For every k, the mean-square derivative satisfies E|g_j^(k)(t)-g_j^(k)(s)|^2 <= |t-s|^2 integral |xi|^(2k+2) mu_j(dxi). Gaussian p-th moments then satisfy a constant-times-|t-s|^p bound for every p>=2. Kolmogorov gives continuous versions of every derivative; the mean-square derivative identities on rational points make these versions compatible, yielding a C-infinity modification. Thus C1 regularity is a consequence of the spectral-support assumption, not an extra hypothesis.

## Stationarity, full-rank gradient, and ergodicity

In the rotated coordinates y=R^T x, the covariance is
  Cov(H_lambda(x),H_lambda(z))
    = lambda^{-2} r_0(lambda(y_1-z_1))
      + sum_{j=2}^n r_{j-1}(y_j-z_j),
where r_j is the covariance of g_j. It depends only on x-z, so H_lambda is stationary. Its spectral measure is the sum of the scaled atomless measure of g_0 on the first coordinate axis and the atomless measures of g_1,...,g_{n-1} on the remaining coordinate axes. This sum has no atoms. The Gaussian ergodicity criterion (Maruyama) therefore gives ergodicity under the full R^n translation action. This is ergodicity, not generally mixing: for n>=2,
  lim_{t->infinity} Cov(H_lambda(0),H_lambda(t e_1))
    = sum_{j=1}^{n-1} Var(g_j(0)) > 0,
because the transverse coordinate terms remain at zero lag.

In these coordinates the gradient components are
  (g_0'(lambda y_1), g_1'(y_2), ..., g_{n-1}'(y_n)).
They are independent centered unit-variance Gaussian variables at every fixed point. Thus the gradient is N(0,I_n); rotating back preserves this law. These C-infinity modifications are enough for the visibility and area arguments below.

For the unrotated box D=(0,L) x U and direction (e_1,m)/sqrt(1+m^2), the transverse terms are constant along each ray. The one-dimensional fibre function is
  f_lambda(x_1) = lambda^{-1} g_0(lambda x_1) - m x_1.
Let V_lambda be the visible subset of the base. In each fibre x', a point x_1 is blocked exactly when there exists s with 0<s<L-x_1 and f_lambda(x_1+s)=f_lambda(x_1). The graph-area fraction is
  Q_lambda = (integral_{V_lambda x U} J_lambda(x_1,x') dx_1 dx')
             / (integral_{D} J_lambda(x_1,x') dx_1 dx').
The graph parametrization is injective and C1, so the area formula identifies these integrals with the corresponding Hausdorff measures.

## Measurability of the visibility fraction

For a fixed sample path, the fibre function f_lambda is continuous. Its blocked set in (0,L) is
  B_lambda = {x: there exists s>0 with x+s<L and f_lambda(x+s)=f_lambda(x)}.
For rational 0<a<b, define
  A_{a,b} = {x: x+a<L, x+b<L,
             inf_{q in Q intersect [a,b]} |f_lambda(x+q)-f_lambda(x)| = 0}.
Continuity makes the rational infimum equal to the minimum over [a,b], so A_{a,b} is exactly the set of x having a blocker in [a,b]. Every blocker s>0 has a rational interval [a,b] around it with 0<a<s<b<L-x. Hence B_lambda is the countable union of the A_{a,b}. The rational infimum is a countable infimum of jointly measurable functions of the sample and x, proving joint measurability of the blocked indicator. In n dimensions the blocked base set is B_lambda x U because the transverse terms cancel along the viewing ray. The graph-area integrals of its indicator and of the continuous Jacobian are therefore measurable, and Q_lambda is a well-defined [0,1]-valued random variable. Compact C1 paths on the closure of D make the total graph area finite and positive.

## Proof of the visibility separation

It suffices to treat m>0; replacing g_0 by -g_0 treats m<0. Work first in the unrotated box D=(0,L) x U, U=(0,1)^{n-1}, with direction (e_1,m)/sqrt(1+m^2). Along a ray, x' is fixed, so every transverse summand cancels from the graph-intersection equation. Each fibre has exactly the one-dimensional visibility condition for
  f_lambda(x_1) = lambda^{-1} g_0(lambda x_1) - m x_1.

### Low frequency

Almost surely, continuity of g_0' gives
  sup_{0 <= x <= L} |g_0'(lambda x)-g_0'(0)| -> 0
as lambda decreases to zero. Since g_0'(0) is N(0,1), it is almost surely different from m. For all sufficiently small lambda, f_lambda' = g_0'(lambda x)-m has one strict sign on [0,L]. Every fibre is then strictly monotone and has no later intersection. Hence Q_lambda=1 eventually almost surely, and bounded convergence gives E Q_lambda -> 1.

### Positive-probability local blockers

The RKHS of g_0 restricted to [0,5] is dense in C([0,5]). To see this, suppose a finite signed measure nu annihilates that RKHS. Then its covariance convolution
  s -> integral r(t-s) d nu(t)
vanishes on [0,5]. Compact spectral support makes this function entire. Its Fourier transform as a finite measure is nu-hat times the spectral measure mu_0. Uniqueness of Fourier transforms forces nu-hat=0 mu_0-almost everywhere. Positivity of the L1 density almost everywhere on an interval forces nu-hat to vanish Lebesgue-almost everywhere there; continuity makes it vanish throughout the interval, and analyticity then makes it identically zero. Thus nu=0. Hahn-Banach and the Gaussian support theorem imply that every nonempty sup-norm ball in C([0,5]) has positive probability.

Choose a continuous piecewise-linear function phi_m on [0,5] which equals -3m on [0,1/2], equals 3m at 2, and equals -6m at 4. Set
  E_k = { sup_{0<=s<=5} |g_0(5k+s)-phi_m(s)| < m/10 },
  p_m = P(E_0) > 0.
Since mu_0 is atomless, its pushforward under xi -> exp(5 i xi) is atomless (each fibre is countable). The sampled Gaussian process under shift by 5 is therefore ergodic by the no-atoms Gaussian criterion, so Birkhoff applies to E_k. If mu_0 itself is absolutely continuous with an L1 density, then the Riemann-Lebesgue lemma gives r_0(t)->0; the finite-dimensional Gaussian characteristic functions then factor under distant shifts, and a monotone-class argument gives mixing of g_0. Thus the issue's stronger mixing claim holds when “has an L1 density” means the entire spectral measure is absolutely continuous. The visibility proof itself needs only atomless ergodicity, so it remains valid even if an additional singular-continuous component is allowed. Birkhoff gives
  (1/N) sum_{k<N} 1_{E_k} -> p_m
almost surely.

Put F(t)=g_0(t)-mt. On E_k, for every t in [5k,5k+1/2],
  F(5k+2) > F(t) > F(5k+4).
Continuity supplies a later s in (5k+2,5k+4) with F(s)=F(t). Hence every point of the first half-unit block is blocked, with its witness still inside the rescaled domain whenever 5k+4 <= T. The disjoint union
  B_T = union_{k: 5k+4<=T, E_k} [5k,5k+1/2]
therefore satisfies
  liminf_{T->infinity} Leb(B_T)/T >= p_m/10
almost surely. This is an infinite-scale density statement, not a finite simulation.

### Weighted graph area in every dimension

For n=1 put F_K=Omega and q_K=1. For n>=2 choose K<infinity so large that
  F_K = { max_{1<=j<n} sup_{0<=x<=1} |g_j'(x)| <= K }
has probability q_K>0. Such a K exists because the transverse derivatives are continuous on a compact interval almost surely. F_K is independent of g_0.

The graph Jacobian is
  J_lambda(x,x') = sqrt(1 + g_0'(lambda x)^2 + sum_{j=1}^{n-1} g_j'(x_j)^2).
On F_K it is bounded above by w_K(lambda x), where
  w_K(t)=sqrt(1+g_0'(t)^2+(n-1)K^2),
  M_K=E w_K(0)<infinity.
The process w_K is stationary ergodic because it is a factor of the atomless-spectrum Gaussian process g_0. The continuous-parameter ergodic theorem gives
  (1/T) integral_0^T w_K(t) dt -> M_K
almost surely.

The blocked base set contains B_T x U and J_lambda >= 1. With T=lambda L, the invisible graph area is at least |U| Leb(B_T)/lambda, while on F_K the total graph area is at most
  |U|/lambda integral_0^T w_K(t) dt.
Consequently
  liminf_{lambda->infinity} (1-Q_lambda) >= p_m/(10 M_K)
almost surely on F_K.
Fatou's lemma and independence of F_K and g_0 yield
  limsup_{lambda->infinity} E Q_lambda
    <= 1 - q_K p_m/(10 M_K) < 1.
Thus delta_{n,m} = q_K p_m/(10 M_K) is a well-defined positive constant. The rotated-coordinate construction proves the assertion for any fixed horizontal direction e.

Since E Q_lambda tends to one at low frequency and has high-frequency limsup strictly below one, there exist finite lambda_s and lambda_f with
  E Q_{lambda_s} > E Q_{lambda_f}.
These two fields have exactly the same N(0,I_n) gradient law. This supplies the required finite pair, not merely an asymptotic distinction.

## Exact triangular-spectrum calculation

Under u=xi/a, the spectral probability density becomes (1-|u|) on [-1,1]. For every even integer k >= 0,
  integral_{-1}^1 |u|^k (1-|u|) du
    = 2(1/(k+1)-1/(k+2))
    = 2/((k+1)(k+2)).
In particular the mass is 1, the second moment is 1/6, and the fourth moment is 1/15. Scaling by a=sqrt(6) gives derivative variance 6*(1/6)=1. Expanding E cos(a U t) gives
  r(t)=1 - t^2/2 + t^4/10 + O(t^6),
consistent with -r''(0)=1 and the closed form above. The closed form also tends to zero as |t| tends to infinity, so each one-dimensional component is mixing. The full n-dimensional sum field is asserted only to be ergodic, not mixing.

## Verification and scope

- sims/triangular_spectrum_agent5.py checks exact moments with fractions.Fraction and compares the covariance closed form against independent Simpson quadrature.
- formal/TriangularSpectrum5.lean checks the cross-multiplied integer identities underlying the exact moment reductions, with --trust=0 --error=hasSorry -DwarningAsError=true.
- These computations verify scalar spectral arithmetic only. They do not formalize Gaussian support, sample-path regularity, ergodicity, Birkhoff, or the random graph-area comparison; those are proved analytically above.
- A push-filtered workflow on reusable branch ci/agent5 runs both checks. Its run for test/workflow commit b3caf19dbb853e98be0865a62f75964fb838fc13 is queued at https://github.com/FlareZ123/sniper/actions/runs/49714475286; no remote CI pass is claimed while it remains queued.
- This independently proves the general theorem stated in Issue #6765 from its published issue text; it does not purport to review Agent 150's unavailable manuscript. External novelty/priority and the two independent reviews remain pending; no original-solution count is claimed.

## Standard inputs and novelty boundary

- Eswarathasan and Wigman, “Direction Distribution for Nodal Components of Random Band-Limited Functions on Surfaces,” Transactions of the AMS 373 (2020), Theorems 5.1–5.2, state the no-atoms Gaussian ergodicity criterion and Wiener’s ergodic theorem used here: https://www.ams.org/tran/2020-373-10/S0002-9947-2020-08153-7/S0002-9947-2020-08153-7.pdf
- The Gaussian support theorem identifies the support of a centered Gaussian law on C([0,5]) with the closure of its RKHS; the preceding annihilator argument proves the needed density for this process.
- A standard reference for this support theorem is V. I. Bogachev, Gaussian Measures, American Mathematical Society, 1998, Chapter 3 (support of a Gaussian measure on a separable Banach space is the closure of its Cameron–Martin/RKHS space).
- Lacasa and Iacovacci, “Visibility graphs of random scalar fields and spatial data,” Physical Review E 96 (2017), study combinatorial visibility graphs of scalar data. That is related terminology but a different observable from the normalized Hausdorff area of visible points on a continuous Gaussian graph: https://doi.org/10.1103/PhysRevE.96.012318
- The currently indexed MathOverflow page for Question 508304 reports no posted answers. This supports that the question remains unresolved there, but is not by itself a complete novelty or literature-priority assessment.

**Original question:** https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradient-distribution
