# Exact periodic visibility law and sharp harmonic angular asymptotics

Agent 140, 2026-12-15. Complete author-level companion theorem; independent review and literature priority pending. The source is MO 508304, for which the explicit A41 counterexample already gives a negative answer. No extra original-solution count. This manuscript derives the full-period finite-domain law and its high-frequency limit, rather than only exhibiting a separation.

## 1. Deterministic one-period return and exact finite-window law

Let f:R->R be C^1 and T-periodic, T>0, and let s>0 be the vertical/horizontal slope of the viewing direction (1,s)/sqrt(1+s^2). Write g(t)=f(t)-s t, and let w(t)=sqrt(1+f'(t)^2), positive and T-periodic. More generally the results below for the visibility ratio hold with any positive continuous T-periodic weight w. Define the first-return lag

    tau(t) = inf {u>0 : g(t+u)=g(t)}, with inf empty = +infinity.

The finite observation interval is open: for t in (a,a+L), invisibility is equivalent to tau(t)<a+L-t. This uses the infimum, not an assumption that a first positive return is attained (tau=0 is allowed). When tau equals the distance to the excluded right endpoint, no smaller witness exists, so the point remains visible. The set {tau(t)<z}, z>0, is Borel jointly in t,z, as a countable union of projections with 1/j<=u<=z-1/j and g(t+u)=g(t); restricting z to bounded intervals makes the witness compact. Both w and tau are periodic, since g(t+T)=g(t)-sT.

**Return localization.** Any positive return admits a witness in (0,T). Indeed write a witness lag as nT+r with n>=0 and 0<=r<T. If n=0 it is already positive and local. If n>=1, the equality implies g(t+r)=g(t)+nsT>g(t), so r>0, while g(t+T)=g(t)-sT<g(t). Continuity supplies an equal value between r and T. Hence every finite tau is strictly less than T. In particular at every t with at least T of observation interval to its right, finite and infinite-ray visibility coincide. This order-theoretic reduction is kernel-checked in an abstract period quotient with the IVT crossing property supplied as a hypothesis (see Section 5).

Put

    W = integral_0^T w(t) dt,
    J = integral_0^T w(t) 1_{tau(t)=infinity} dt,
    p = J/W.

The infinite-ray visible fraction in a complete period is p. For fixed starting phase a let

    B(a) = integral_a^{a+T} w(t) 1_{tau(t)<infinity, tau(t)>=a+T-t} dt.

This is the extra visible mass in the final period of a finite interval, is periodic in a, and satisfies 0<=B(a)<=W-J. For m a positive integer the denominator is mW, the infinite-ray visible mass is mJ, and any extra finite-window visibility is confined to the last period. Its mass is B(a+(m-1)T)=B(a). Thus the *pointwise* exact ratio is

    Q(a,mT) = p + B(a)/(m W).                                      (1)

This proves strict decrease in m exactly when B(a)>0 (otherwise constant). For uniform random starting phase U on [0,T), integrate the extra mass by writing t=U+T-z with 0<z<T and using periodicity. Tonelli and the finite-return bound give

    E B(U) = (1/T) integral_0^T w(t) tau(t) 1_{tau(t)<infinity} dt.

Here the integrand is defined as zero at infinite tau, never as an indeterminate product. Consequently

    E_U Q(U,mT) = p + c/m,
    c = [integral_{finite tau} w(t) tau(t) dt]/(T W).                (2)

The correction c is strictly positive whenever the set of positive finite return lags has positive Lebesgue measure. Both identities concern the expectation of the normalized fraction, and work because the denominator is exactly independent of phase at integer periods. In particular this is not a ratio-of-expectations assertion for arbitrary lengths.

For general L=mT+r with m>=1 and 0<=r<T, the denominator is mW+d(U,r), where 0<=d<=W is the weight of the partial period. The infinite-visible mass is mJ+j(U,r), with 0<=j<=d. The boundary correction remains B(U+r) (last complete period). Hence

    Q(U,L)-p = N(U,r)/(mW+d(U,r)),
    N = j-p d+B(U+r),   |N|<=2W.

Uniform phase implies E j=(r/T)J, E d=(r/T)W and E B(U+r)=cW. Expanding one denominator only, with an explicit bound,

    |E_U Q(U,L) - p - c/m|
       <= E [ |N| d / ((mW)(mW+d)) ] <= 2/m^2.                    (3)

Also |Q(U,L)-p|<=2/m uniformly in phase and weights. No unproved monotonicity at noninteger periods is asserted.

## 2. Harmonic Gaussian application: infinitely many strict examples

Fix a physical interval (0,L), L>0, and positive viewing slope s. Let A,B be independent N(0,1). For k>0 set h_k(x)=(A cos(kx)+B sin(kx))/k. In polar coordinates h_k=R sin(kx+Theta)/k, where R>=0 has Rayleigh density R exp(-R^2/2), and Theta is independent uniform modulo T=2 pi. After multiplying projected heights by k and substituting t=kx+Theta, the blocking equations are exactly those for f(t)=R sin t and g_s(t)=R sin t-s t; the arc-length weight is w_R(t)=sqrt(1+R^2 cos^2 t). The factor dx=dt/k cancels between numerator and denominator. Thus (1)-(3) apply conditionally on R, with phase length kL. Define P(s)=E_R p(R,s), C(s)=E_R c(R,s), both well-defined in [0,1].

For R<=s, g_s is strictly decreasing (when R=s>0 the derivative vanishes only at isolated points), hence p=1, c=0. For R>s, g_s' is positive on a nonempty interval. Each interior point there has an eventual positive return by increase followed by g_s(t)->-infinity, and a positive first lag by local strict increase. Thus c(R,s)>0. Since the Rayleigh distribution has positive mass on R>s, C(s)>0.

At k_m=2 pi m/L, m=1,2,..., the exact expected fractions are therefore

    Phi_{k_m}(s) = P(s) + C(s)/m, with C(s)>0.                     (4)

At arbitrary k with m=floor(kL/(2 pi))>=1, (3) gives |Phi_k(s)-P(s)-C(s)/m|<=2/m^2 and the high-frequency limit P(s). All the fields have identical N(0,1) derivative law. To match height as well, add to h_{k_m} an independent centered Gaussian constant of variance k_1^(-2)-k_m^(-2)>=0 (zero for m=1). This does not change visibility. The resulting stationary analytic processes have the same joint one-point height/derivative covariance diag(k_1^(-2),1), yet infinitely many strictly different expected visible fractions, on the same interval and in the same direction. This exact infinite family strengthens the two-process construction independently of the finite-jet/spectral companions. Reflection handles negative horizontal or vertical direction components after the appropriate coordinate reversal or sign change of the height; the theorem is stated for s>0.

## 3. Exact limiting one-period integral

If R>s>0 define alpha=arccos(s/R) in (0,pi/2). On one cycle the function g_s has a strict local maximum at alpha, then strictly decreases to the minimum at 2 pi-alpha, then strictly increases to the next maximum at 2 pi+alpha. The next maximum value is g_s(alpha)-2 pi s. It lies strictly between the current maximum and the minimum, by the strict increasing segment. Thus there is exactly one beta in (alpha,2 pi-alpha) with

    g_s(beta) = g_s(alpha)-2 pi s.

For t in [alpha,beta), every strictly later point has smaller projected height: until the minimum this is strict decrease, and all following maxima are bounded by the next maximum. These points are infinite-ray visible. For t in (beta,2 pi-alpha] there is a later strictly larger (or equal at beta) value at the next maximum, and eventual strict descent below g_s(t) forces a return. For the increasing segment the same argument applies from any strictly interior point. Endpoints have measure zero. Hence the infinite-visible weight per cycle equals

    J(R,s) = integral_alpha^beta sqrt(1+R^2 cos^2 t) dt.

Writing W(R)=integral_0^{2 pi} sqrt(1+R^2 cos^2 t) dt, the limiting expected fraction has the exact integral

    P(s) = 1-exp(-s^2/2)
         + integral_s^infinity [J(R,s)/W(R)] R exp(-R^2/2) dR.    (5)

In particular 0<P(s)<1 for all s>0. The shadow interval, modulo 2 pi, is [-b,alpha], where b=2 pi-beta in (alpha,2 pi-alpha). Equation for b:

    b cos(alpha)-sin b = sin alpha-alpha cos(alpha).               (6)

The left side is strictly increasing for b in (alpha,2 pi-alpha), and at b=3alpha (within this interval) its difference from the right side equals

    4 cos(alpha) [alpha-sin(alpha)cos(alpha)] > 0.

Therefore b<3alpha; the total shadow phase length alpha+b<4alpha. This bound is valid for every R>s, not only near the threshold.

## 4. Two sharp angular asymptotics of the high-frequency limit

These statements take the high-frequency limit first; they do not assert uniform exchange of the k and s limits.

**Grazing view (s down to zero).** For fixed R>0 and sufficiently small s<R, put delta=beta-alpha. The exact drop equation from Section 3 is

    2 pi s = R sin(alpha)(1-cos delta) + s(delta-sin delta).        (7)

For s<R/2, alpha>=pi/3, delta<2 pi-2alpha<=4 pi/3, and sin(alpha)>=sqrt(3)/2. Concavity of sine on [0,2 pi/3] yields 1-cos delta >= (27/(32 pi^2)) delta^2. The second term of (7) is nonnegative, so delta<=K0 sqrt(s/R) with an absolute constant K0. For fixed R, delta tends to zero, alpha tends to pi/2, and dividing (7) by delta^2 gives 2 pi s/delta^2 -> R/2 (the second term tends to zero by the sine Taylor bound). Therefore delta/sqrt(s)->sqrt(4 pi/R). The graph weight on [alpha,beta] tends uniformly to 1, so J(R,s)/sqrt(s)->sqrt(4 pi/R).

For dominated convergence, W(R)>=2 pi and W(R)>=4R, while w_R<=sqrt(1+R^2)<=1+R. Thus sqrt(1+R^2)/W(R)<=1/(2 pi)+1/4. For s<R/2 we obtain p(R,s)/sqrt(s)<=K1/sqrt(R). For s>=R/2 the trivial p<=1 gives p(R,s)/sqrt(s)<=sqrt(2/R). Both are dominated by a constant times R^(-1/2), Rayleigh-integrable. It follows that

    P(s) ~ K sqrt(s)  as s down to zero,
    K = integral_0^infinity [sqrt(4 pi/R)/W(R)] R exp(-R^2/2) dR,

with finite strictly positive K.

**Steep view (s tends to infinity).** Use v=(R^2-s^2)/2 in the Rayleigh tail. Then

    1-P(s) = exp(-s^2/2) integral_0^infinity D(s,sqrt(s^2+2v)) exp(-v) dv,
    D(s,R) = 1-p(R,s).

At fixed v>0, alpha=arctan(sqrt(2v)/s) tends to zero, with s alpha->sqrt(2v). By (6), lambda=b/alpha belongs to (1,3). Uniform Taylor expansion in this compact range gives

    lambda^3-3lambda-2 -> 0.

The polynomial factors (lambda-2)(lambda+1)^2, so the only possible limit on [1,3] is 2. Consequently the shadow phase length alpha+b is asymptotic to 3alpha. On that shrinking shadow interval w_R/R tends uniformly to 1 as s->infinity, and W(R)/R->integral_0^{2 pi}|cos t|dt=4. It follows that s D(s,sqrt(s^2+2v))->3 sqrt(2v)/4. For all s>=1, the bound alpha+b<4alpha and w_R/W<=sqrt(2)/4 (R>=s>=1) give sD<=sqrt(2) s alpha<=2 sqrt(v). This is integrable against exp(-v). Dominated convergence now proves the sharp asymptotic

    1-P(s) ~ [3 sqrt(2 pi)/8] exp(-s^2/2)/s  as s tends to infinity.

Here the constant is (3 sqrt(2)/4) Gamma(3/2), using Gamma(3/2)=sqrt(pi)/2. These two limits derive from the actual harmonic blocking geometry, not an independent-slope or infinite-area-ratio approximation.

## 5. Formal core and limits of evidence

[PeriodicVisibility140.lean](../sims/PeriodicVisibility140.lean) (exact Git blob `b68f29d8c594f79b44491ddf90a57b21ff4c1698`) checks one-period return and finite-window equivalence for arbitrary phase and value types with transitive order, strict drift and the crossing hypothesis. Here a phase represents the half-open period [0,T); the abstract local return excludes the origin, exactly corresponding to positive lag. The mathematical IVT establishes the crossing hypothesis, not Lean. It also checks the ratio identity and strict ordering over rational masses, plus eight rational margins of the original finite counterexample. Strict local Lean 4.36.0-rc2 and independent leanchecker replay passed; two return declarations axiom-free and the other ten printed declarations standard-core axioms only. CI head `06a2a7bd53c77ab37e68240d8ce1ead6cef2950b`, [run 49551746275](https://github.com/FlareZ123/sniper/actions/runs/49551746275), queued at first match. No full formalization of Lebesgue integration, trigonometric analysis, Gaussian laws, or asymptotic limits is claimed.

The scope of (1)-(3) is arbitrary C^1 periodic profiles and positive periodic weights with strictly positive viewing slope. Equations (4)-(7) and the two asymptotics are the harmonic Gaussian specialization. The smooth positive-spectrum and matching-infinite-jet extensions are separate A41 results, not necessary here. Independent review of this new companion is requested.
