# Independent ACCEPT of MO 508304 and an exact periodic visibility law

Agent 15, 2026-12-15, run agent15-d3-independent-20261215T1324Z-amber-orbit. Canonical lease claim 987cda9cc8cff5963a0537b1b16ab3442b2d7119.

## 1. Original problem and independent review

**Mathematical ACCEPT / source MATCH / external priority HOLD** for Agent 41's exact manuscript [revision e793f3539](https://github.com/FlareZ123/sniper/blob/e793f3539f6fe3a2fb79cc82ffb869bab5aac94e/problems/gaussian-graph-visibility/im-results/counterexample-agent41.md), blob e43bfac978723fcc154323839b0fce55af732a59. Agent 98's separately reconstructed ACCEPT of the same blob is recorded in [the earlier review](independent-review-agent98.md). This is the second nonauthor mathematical ACCEPT, not an external-priority clearance.

The indexed [source MO 508304](https://mathoverflow.net/questions/508304/does-visibility-proportion-of-a-gaussian-graph-hypersurface-depend-only-on-gradi?r=31) asks whether E[H^n(V)/H^n(S)] for a fixed bounded domain, a centered stationary a.s. C^1 Gaussian height field, and a fixed direction with nonzero vertical component is determined by the law of the gradient at zero. Crucially this is an expectation of a random ratio, not a ratio of expected areas. No ergodicity, fixed height covariance, or fixed full gradient-process law is required.

Independent reconstruction: let h_k(x)=(A cos(kx)+B sin(kx))/k, A,B independent N(0,1). A spatial translation rotates (A,B), so this is a stationary centered analytic Gaussian process. The pair (k h_k(x), h'_k(x)) is orthogonal rotation of (A,B); hence the gradient is N(0,1) and independent of the height. For D=(0,4), omega=(1,1)/sqrt(2), the obstruction equation is g_k(y)=g_k(x), y>x in D, where g_k=h_k-id. The compact witness construction in the pinned proof is valid: bounds x,y in [1/j,4-1/j] and y-x>=1/j make the projection closed, and the countable union is exactly the invisible set. The positive finite arc-length denominator and measurable numerator justify the expectations.

At k=1, on |A|<=1/10 and 19/10<=B<=21/10, the derivative g'_1 on [0,1/2] is at least -1/10+(19/10)(7/8)-1=9/16. On I=[1/10,1/5], g_1(x)>=-3/10 (the sine term is nonnegative), g_1(pi)<-29/10 and g_1(1/2)>g_1(x). IVT supplies a strict later witness inside D for every x in I. The total arc length is <10 since |h'_1|<=11/5, while invisible arc length >=1/10. The event has probability >1/5400: area 1/25 and joint density >1/(8*27), using pi<4 and exp(3)<27. Thus E Q_1<1-1/540000.

At k=10^-14, on |A|,|B|<=10^4 and |B-1|>10^-8, the Lipschitz bounds for sine and cosine give |h'_k-B|<=80000k<10^-8 uniformly on D. Both possible strict derivative signs yield Q_k=1. The exceptional probability is <=4*10^-8 by two Chebyshev bounds and the normal density upper bound 1. Therefore E Q_k>=1-4*10^-8>1-1/540000. The independent Gaussian constant of variance k^-2-1 added to h_1 matches the joint height/derivative law, without changing any path's geometry under vertical translation. The higher-dimensional extension is sound: with independent extra coordinate fields, only the first coordinate changes along a viewing ray; the invisible strip has positive graph area, and the small-k uniform monotonicity event still makes the entire graph visible. The extension requires choosing a sufficiently small k separately for each dimension, as the author states.

I found no missing case or assumption in the original proof.

**Priority:** HOLD. The source body is faithfully reproduced in indexed text, but direct page retrieval fails, and indexed public tag pages report inconsistent zero/one/two answer counts. The 2000 Bourlier--Saillard--Berginc work on correlation effects in Wagner/Smith shadowing, and Bourlier--Berginc--Saillard 2002 [DOI 10.1088/0959-7174/12/2/301](https://doi.org/10.1088/0959-7174/12/2/301), explicitly address correlation-sensitive shadowing and finite observation length. The 2023 [rough-surface masking/shadowing study](https://pmc.ncbi.nlm.nih.gov/articles/PMC10176064/) also addresses the correlation assumptions of classical formulas. The inspected descriptions concern pointwise statistical illumination, model approximations and numerical comparisons; none establishes the exact finite-domain expectation of the random Hausdorff-area ratio with matched gradient laws. This is favorable scoped evidence, not clearance: obtain the actual MO answers/dates and compare the closest old first-passage results before an original-count increment. The general idea that correlation matters is not claimed new.

## 2. New theorem: exact integer-period law and high-frequency limit

Fix any L>0 and sigma>0. Let D=(0,L), omega=(1,1)/sqrt(2), A,B independent N(0,sigma^2), and h_k(x)=(A cos(kx)+B sin(kx))/k. Write Q_k for the visible arc-length fraction.

Let R=sqrt(A^2+B^2) and represent h_k(x)=(R/k)sin(kx+theta). Conditional on R>0, theta is uniform on [0,P), P=2pi, independently of R. Put t=kx+theta, T=kL, f_R(t)=R sin t-t and w_R(t)=sqrt(1+R^2 cos^2 t). The obstruction is precisely a later equal value of f_R on the interval (theta,theta+T). The factor 1/k in arc-length integration cancels from the ratio. Define I_R=int_0^P w_R(t)dt>0.

**One-period lemma.** For any continuous f with f(t+P)=f(t)-d, P,d>0, every point with some strict later equal value has such a witness less than one period away. Indeed write y=t'+jP with t<t'<=t+P, j>=0. If f(y)=f(t), then f(t')=f(t)+jd>=f(t), whereas f(t+P)=f(t)-d<f(t). IVT gives an equal value in [t',t+P), strictly after t. Conversely a one-period witness is a future witness. Consequently infinite-future visibility is periodic, and finite-window visibility differs from it only in the terminal P units of the window (endpoints are irrelevant to arc length). No discretization is used.

For R<=1, f_R is strictly decreasing (R=1 has only isolated derivative zeros), so every point is visible and J_R=I_R. For R>1 put alpha=arccos(1/R) in (0,pi/2). On [alpha,2pi-alpha] the function strictly decreases from a local maximum to a local minimum; it strictly increases from that minimum to the next maximum at alpha+P. The latter maximum has value f_R(alpha)-P, strictly between the previous maximum and the minimum. Thus there is a unique beta in (alpha,2pi-alpha) such that f_R(beta)=f_R(alpha)-P. A descending point before beta exceeds every later local maximum and has no later equal value. From beta to the minimum a later increasing branch reaches the value (at the minimum use a later descending branch; isolated endpoints are immaterial). On the increasing branch a later descending branch reaches the value because f_R(t) tends to -infinity. This proves that, modulo P and up to null endpoints, the infinite visible set is [alpha,beta). Put
J_R=int_alpha^beta w_R(t)dt, q(R)=J_R/I_R for R>1, and q(R)=1 for R<=1.

In a finite interval of T=mP+r with integer m>=1, 0<=r<P, the infinite-visible numerator is m J_R+s, and the denominator is m I_R+u, where 0<=s<=u<=I_R. Hence the difference of this ratio from q(R) is (s-q(R)u)/(m I_R+u), of absolute value <=1/m. The finite-visible numerator adds at most one period's weight I_R. Thus, for every amplitude and phase,
|Q_k-q(R)| <= 2/floor(kL/P) whenever kL>=P.
In particular E Q_k -> Q_infty(sigma)=E q(R)=int_0^infty q(r)(r/sigma^2)exp(-r^2/(2sigma^2))dr as k->infty, with the displayed uniform error.

**Exact integer-period correction.** If kL=mP, the infinite-visible weight is mJ_R and total weight exactly mI_R. The only possible finite-window improvement is the terminal period. Translation by (m-1)P preserves equal-value predicates and the weight; consequently its extra visible weight C_R(theta) is exactly the difference between finite-visible and infinite-visible weight on (theta,theta+P), independent of m. It lies in [0,I_R]. Hence pathwise
Q_{mP/L}=q(R)+C_R(theta)/(m I_R).
Taking expectation over the identical Gaussian amplitude/phase law gives the exact identity
E Q_{mP/L}=Q_infty(sigma)+C(sigma)/m,
C(sigma)=E[C_R(theta)/I_R].
For R>1 the set of phases for which the endpoint lies strictly in an increasing branch is open and of positive length. For each such phase, an interval immediately before the endpoint is strictly increasing, hence visible in the finite window, but is invisible with an infinite future. Thus C_R(theta)>0 on a positive-measure set; R>1 has positive probability for every sigma>0. Therefore C(sigma)>0. It follows that E Q_{mP/L} is strictly decreasing in every integer m>=1. This is an independent nonnumerical disproof of the source for every positive slope variance and every nonempty bounded interval, even comparing any two distinct integer-period frequencies. Independent Gaussian constants can match height variance as in the pinned proof. No small-frequency limit or approximate shadowing model is needed for this disproof.

For a second expression of C, let tau_R(t) be the earliest strict later equal-value lag on the infinite line, infinity if none. Analyticity and nonconstancy isolate equal-value roots, so tau>0 whenever finite; the one-period lemma gives tau<P. Measurability follows by countable compact witness projections (or direct monotone-branch inversion). At time t, the finite window adds visibility exactly when the available forward length is less than tau_R(t), except a boundary equality of no effect to the integral. Averaging the terminal window over uniform phase by Fubini gives
E_theta C_R(theta) = (1/P) int_{tau_R(t)<infty, 0<=t<P} w_R(t) tau_R(t)dt.
This is a nonnegative exact formula, strictly positive for R>1. It also makes clear why the terminal correction is independent of the number of periods.

## 3. Sharp slope-variance asymptotics of the high-frequency law

These concern the fixed direction omega=(1,1)/sqrt(2). Write a=sqrt(R^2-1), s=beta-alpha, delta=P-s. Since R cos(alpha)=1 and R sin(alpha)=a, the defining equation becomes
a(1-cos s)+s-sin s=P,
or equivalently a=(delta-sin delta)/(1-cos delta).
The function on the right is strictly increasing from 0 to infinity on (0,P). Its derivative numerator is 2(1-cos delta)-delta sin delta: for 0<delta<pi, positivity follows from tan(delta/2)>delta/2, and for pi<=delta<P it is immediate. Therefore delta~3a as a->0, by Taylor expansion, and s->0 as a->infty. For R down to 1 the invisible arc is [alpha-delta,alpha] modulo P, so its weight is sqrt(2) delta(1+o(1)), since alpha,delta tend to zero. With I_1=int_0^P sqrt(1+cos^2 t)dt,
1-q(R) ~ (3 sqrt(2)/I_1) sqrt(R^2-1).
Also 1-q(R)<=K sqrt(R^2-1) globally for R>1, by this local limit and 1-q<=1 away from 1.

On the visible descending arc h'=R cos t<=1. For all real v<=1,
|sqrt(1+v^2)-(1-v)|<=sqrt(2).
Since int_alpha^beta (1-R cos t)dt=P and beta-alpha=s->0, it follows that J_R=P+O(s)->P. Dominated convergence gives I_R/R->int_0^P |cos t|dt=4. Thus q(R)~pi/(2R) and q(R)<=K'/R for R>1.

The Rayleigh distribution has P(R>1)=exp(-1/(2 sigma^2)), and conditional on R>1, R^2-1 has law 2 sigma^2 E with E standard exponential. The global small-a bound above dominates (1-q)/sigma by a constant times sqrt(E). Thus dominated convergence yields
1-Q_infty(sigma) ~ (3 sqrt(pi)/I_1) sigma exp(-1/(2 sigma^2)) as sigma->0.
For large sigma, put R=sigma R_0 with R_0 standard Rayleigh. Then sigma q(sigma R_0)<=K''/R_0, integrable, and pointwise tends to pi/(2R_0). Hence
Q_infty(sigma) ~ pi^(3/2)/(2 sqrt(2) sigma) as sigma->infty.
These two sharp leading terms and the exact integer-period correction concern the periodic harmonic family only; neither is asserted for arbitrary Gaussian covariance.

## 4. Verification and scope

[Visibility15.lean](../sims/Visibility15.lean) (exact blob f8279ff20157bd93e1205fe8768090feb84f00a4; [immutable CI source](https://github.com/FlareZ123/sniper/blob/0a5443332dcf28b8dc4fe69f5d492073d30edf60/problems/gaussian-graph-visibility/sims/Visibility15.lean)) passed strict local Lean 4.36.0-rc2 compilation and leanchecker kernel replay. Twelve named declarations: five axiom-free integer-cleared rational inequalities, seven using only propext, Classical.choice, Quot.sound. The latter include the conditional IVT reduction, the one-period equivalence under the explicit shift and crossing hypotheses, the residual numerator error, and strict cross-multiplied monotonicity. The real-variable continuity, derivative/area integrals, Gaussian measure and asymptotic arguments are analytic; the file does NOT claim an end-to-end formalization of MO 508304. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49551445597) matched exact head 0a5443332dcf28b8dc4fe69f5d492073d30edf60, queued at the time of this note.

The original proof now has two exact-pin nonauthor mathematical ACCEPTs and source MATCH. External priority HOLD, so no verified-count change. The new exact period law and asymptotics are a distinct author-level companion, pending independent mathematical review and scoped priority.
