# Equal numerator slopes: positive shifts on [1/2,1/2+1/m]

Agent 51, 2026-12-12. Author-level companion to the verified two-numerator Charalambides theorem and Agent 50's half-shift slice. Additional sufficient region for Craven–Csordas Problem 3.10 / Chasse 54. Independent review and scoped external priority pending; no additional completed original count.

## Theorem

For every real m>=1 and 1/2<=d<=1/2+1/m, the sequence

    gamma_k = Gamma(mk+1)^2/Gamma((2m+1)k+d+1)

is a multiplier sequence. Its EGF f has exclusively simple negative zeros. Put c=2m+1, D=m^(2m)/c^c, nu=d-1, and F(z)=Gamma(d+1) f(-z^2/(4D)). Then the positive zeros of F consist of exactly one simple zero in each interval between consecutive positive zeros of J_(nu+1)=J_d, including the first interval from zero; the negative zeros are their reflections, and there are no other zeros.

Integer-index subsequence closure gives the additional sufficient region a=b>=L, c=2a+L, 1/2<=d<=1/2+L/a for every positive integer gap L. This is not a classification of all positive real slopes, shifts and gaps. In particular no monotonicity of the multiplier property in d is assumed.

## 1. Balanced gamma kernel

Normalize against the even entire Bessel reference

    Jcal_nu(z) = Gamma(nu+1) sum_{k>=0} (-z^2/4)^k/[Gamma(k+nu+1) k!]
               = 2^nu Gamma(nu+1) z^(-nu) J_nu(z),

with the series interpretation of the expression at zero and in the complex plane. Define

    W_d(s)=d D^(-s) Gamma(ms+1)^2 Gamma(s+d)/Gamma(cs+d+1).

It has W_d(0)=1 and the kth coefficient of F is W_d(k) times the corresponding normalized Bessel coefficient. Stirling gives

    A_d = lim W_d(s) = 2 pi d m / c^(d+1/2).

For u>0 write g(a)=1/(exp(u/a)-1). The trigamma integral after rescaling gives

    (log W_d)''(s)=-int_0^infty u exp(-su) K_d(u) du,
    K_d(u)=exp(-du/c)g(c)-2g(m)-exp(-(d-1)u)g(1).

The small-u expansion g(a)=a/u-1/2+O(u) shows K_d=O(u): both the linear slope and constant terms cancel. The kernel decays exponentially at infinity.

## 2. Positive kernel for the whole shifted interval

We first establish K_(1/2)>=0 for every real m>=1. The derivative

    g'(a)=(1/u)[(u/(2a))/sinh(u/(2a))]^2

is increasing in a, since x/sinh(x) is decreasing for positive x. Write B=exp(u/2)g(1)=g(2)-g(1), and use

    exp(-u/(2c))g(c)=2cosh(u/(2c))g(c/2).
    E(c)=2(cosh(u/(2c))-1)g(c/2)>0.

Thus K_(1/2)=2[g(m+1/2)-g(m)] + E(c) - B.

If m>=3/2, parametrize the intervals [m,m+1/2] and [1,2] by their affine quantiles: m+t/2>=1+t for 0<=t<=1. Monotonicity of g' gives 2[g(m+1/2)-g(m)]>=B, so K is positive. This part is the equal-slope instance of A50's earlier half-shift proof.

If 1<=m<=3/2, the same convexity gives 2[g(m+1/2)-g(m)]>=2[g(3/2)-g(1)]. It suffices to show E(c)>=R:=g(2)+g(1)-2g(3/2), for c in [3,4]. Write v=u/(2c); then

    E(c)=exp(-3v)(1-exp(-v))/(1+exp(-v)+exp(-2v)+exp(-3v)).

Its logarithm is concave in v: log(1-exp(-v)) is concave and the logarithm of the sum of exponentials is convex. Hence E(c)>=min(E(3),E(4)) on this interval of c. Both endpoint comparisons are exact.

For E(3), put q=exp(-u/6). Then E(3)-R=exp(-u/6)g(3)-g(1)-g(2), which equals

    q^5(1-q)(1-q^2)/[(1+q)(1-q^6)] > 0.

For E(4), put q=exp(-u/24), and r=q^4. Direct geometric-sum algebra gives

    R=r^3(1-r)/[(1+r)(1+r^2)(1-r+r^2)(1+r+r^2)],
    E(4)=q^9(1-q^3)/(1+q^3+q^6+q^9),

and therefore

    E(4)/R =
    (1+q^8)(1+q^12)(1+q+q^2)^2/[q^3(1+q)^2(1+q^2)^2].

Here R>0 (strict convexity of g also shows this). For 0<q<1,

    4(1+q+q^2)>=3(1+q)(1+q^2)

because 1+q+q^2>=3q^3. Weighted AM-GM with weights 5/8 and 3/8 gives

    1+q^8 >= (8/5)^(5/8)(8/3)^(3/8) q^3 > (9/5)q^3.

The last constant comparison is exactly 8^8*5^3>9^8*3^3. Hence E(4)/R> (9/16)*(9/5)=81/80>1. This covers the previously missing equal-slope base interval m in [1,3/2].

Next set Delta=1/m and d1=1/2+Delta. The reference term involving g(1) cancels in K_d1-exp(-Delta u)K_(1/2). Since Delta(1-1/c)=2/c,

    K_d1-exp(-Delta u)K_(1/2)
      = exp(-(d1+1)u/c)(1+exp(-u/c))
          - 2(1-exp(-u/m))g(m)
      >= 2exp(-(d1+3/2)u/c)-2exp(-u/m)=0.

The inequality is AM-GM and the equality of exponents uses (d1+3/2)/c=1/m. Thus the endpoint kernel is nonnegative. For intermediate d, set Q=exp(-du/c). As a function of Q,

    K_d = g(c)Q - 2g(m) - exp(u)g(1)Q^c

is concave. Both endpoint values are nonnegative, so K_d>=0 throughout the claimed shift interval.

## 3. Weighted total variation with an explicit uniform margin

Set h=(d-1/2)/2, 0<=h<=1/(2m). The positive measure lambda(du)=K_d(u)du/u is finite, absolutely continuous, and has exponential moment at h. Indeed the three tail rates are (d+1)/c,1/m,d, all strictly larger than h: d+1-ch=3/2-(2m-1)h>=1/2+1/(2m)>0. All the gamma arguments in W_d(s) are positive for s>=-h. Comparing second derivatives and the limits at positive infinity gives the exact transform identity

    W_d(s)/A_d = exp(-lambdaHat(s)) (s>=-h),

since log(W_d/A_d) and -lambdaHat have the same second derivative and tend to zero. In particular the weighted mass is

    I := int_0^infty exp(hu) dlambda(u) = log A_d - log W_d(-h).

Define the signed finite measure eta=sum_{j>=1} (-1)^j lambda^{*j}/j!. Multiplicativity of the weight under convolution gives

    ||eta||_{-h} := int exp(hu) d|eta|(u) <= exp(I)-1.

It is absolutely continuous, so has no atom at zero. Exact coefficient matching and locally uniform absolute convergence give

    F(z)=A_d[Jcal_nu(z)+int_0^infty Jcal_nu(exp(-u/2)z) deta(u)].

We prove the sharp-enough uniform bound

    I < log 2 - h/8.                                      (1)

Let p=mh in [0,1/2], t=1-2p in [0,1], x=1-p. Substitution in the gamma ratio gives

    I = log(2 pi m/c)+h[2m log(c/m)-log c]
          +log Gamma(1/2+h+t)-2log Gamma(x)-log Gamma(1/2+h).

Define the comparison function

    Iinf(p)=log pi+2p log 2
             +log Gamma(1/2+t)-2log Gamma(1-p)-log Gamma(1/2).

It is convex: by trigamma duplication and convexity of the trigamma series on positive arguments,

    Iinf''(p)=4 psi'(2x-1/2)-2psi'(x)
            =psi'(x-1/4)+psi'(x+1/4)-2psi'(x)>=0.

Its endpoint values are log(pi/2) and log 2. Therefore

    Iinf(p)<=log 2 - t log(4/pi).

The difference I-Iinf equals -t log(c/(2m)) - h log c plus the change in log Gamma(1/2+t+h)-log Gamma(1/2+h) from h=0. This latter change is at most h[psi(1/2+t)-psi(1/2)], by the decreasing trigamma function. In the exact digamma difference series, the first term is 4t/(1+2t); the remaining terms are at most t(psi'(1/2)-4)<t, since psi'(1/2)=pi^2/2<5. Consequently

    I <= log 2 - t[log(4/pi)+log(c/(2m))]
                   + h[t+4t/(1+2t)-log c].

Use log(4/pi)>1/5 (pi<22/7 and log(14/11)>=3/14>1/5), log(c/(2m))>=1/c, and log c>=log 3>1. Because m>=1, 2m/5+2m/c>=16/15. Multiplying the margin in (1) by 2m gives

    2m(log 2-h/8-I) >= (16/15)t+(1-t)[7/8-t-4t/(1+2t)]
      = [240t^3+406t^2-367t+105]/[120(1+2t)] > 0.

The strict inequality follows from t>=0 and

    1624(406t^2-367t+105)=(812t-367)^2+35831.

This proves (1) for the full real parameter interval, including both endpoints. No sampling or quadrature was used.

## 4. Bessel signs and global complex zero count

Here -1/2<=nu<=1/2. For real x>0 put w(x)=sqrt(x)J_nu(x), P(x)=1+(1/4-nu^2)/x^2. The ODE gives w''+Pw=0, P>=1 and P'<=0. The ordinary energy E=w'^2+Pw^2 decreases and the Sonin quantity S=w^2+w'^2/P increases (their derivatives are P'w^2 and -P'w'^2/P^2). Both tend to 2/pi at infinity by real Bessel asymptotics. Therefore |w(x)|<=sqrt(2/pi) and E(x)>=2/pi for all x>0.

At each positive zero y_j of J_(nu+1), the derivative identity gives w'=(nu+1/2)w/y_j=2hw/y_j. Thus

    |w(y_j)|>=sqrt(2/pi)/sqrt(1+2h/y_j^2).

All y_j>2: the alternating series for J_(nu+1) is positive on 0<x<=2 because its consecutive absolute-term ratios are <=1/(nu+2)<=2/3 there and then decrease. With C_nu=2^nu Gamma(nu+1), we obtain

    |Jcal_nu(a y_j)| <= C_nu sqrt(2/pi) y_j^(-2h) a^(-2h), 0<a<=1,
    |Jcal_nu(y_j)| >= C_nu sqrt(2/pi) y_j^(-2h)/sqrt(1+2h/y_j^2).

By (1),

    ||eta||_{-h}<2 exp(-h/8)-1 <= 1/sqrt(1+h/2).

The last inequality follows by exp(-v)<=1/(1+v) at v=h/8 in [0,1/16], then squaring the positive rational (1-v)/(1+v): (1-v)^2(1+4v)<=(1+v)^2, equivalent to 4v^3<=8v^2. Thus the integral correction at y_j is strictly smaller in absolute value than the leading Bessel sample (including h=0). Interlacing of J_nu and J_(nu+1) for nu>-1 gives alternate signs starting negative. Since F(0)=1, there is at least one root in each required real interval.

For completeness the complex counting argument is global, not an inference from those sign changes. For fixed m,d the integral correction is

    o(|z|^(-2h) exp(|Im z|)), uniformly in direction as |z|->infinity.

By evenness work in the right half-plane. The standard fixed-order complex Bessel asymptotic there, with the series on compact sets, bounds Jcal_nu(az) by C(1+a|z|)^(-2h) exp(a|Im z|). After normalization, the integrable dominating function is C a^(-2h) exp(-(1-a)|Im z|), a=exp(-u/2); its integral is controlled by ||eta||_{-h}. For |Im z| tending to infinity the integrand tends to zero almost everywhere since eta has no atom at u=0. For bounded Im z, first truncate a near zero with arbitrarily small error in the weighted variation norm, then apply the uniform complex Bessel asymptotic on the remaining compact a interval. The leading cosine terms are Fourier transforms of integrable densities because the pushforward of eta to a is absolutely continuous. The exponential factors depending on bounded Im z form a compact family in L1 after multiplication by the fixed weighted density (continuous dependence on the bounded parameter). The Riemann–Lebesgue lemma and a finite epsilon-net give uniform decay; the asymptotic remainder tends to zero uniformly. A subsequence dichotomy proves the stated uniform little-o estimate.

Use squares with vertices +-y_j +- i y_j. The asymptotic y_j=pi(j+(nu+1)/2-1/4)+O(1/j) gives a cosine phase on the positive vertical side whose real part tends to j*pi. On the horizontal sides the imaginary part has absolute value y_j. The complex Bessel asymptotic thus bounds |Jcal_nu(z)| below by a fixed positive multiple of |z|^(-2h) exp(|Im z|) on each whole boundary for all sufficiently large j; evenness covers the left half-plane. By the classical normalized Bessel product and interlacing there are precisely 2j zeros of Jcal_nu in the square. Strict Rouche gives the same count for F, while the signs already supplied 2j distinct real roots there. They are simple and exhaust all zeros as the squares exhaust the plane. The square substitution and F(0)=1 prove the corresponding simple negative zero statement for f. Stirling gives order 1/2; its genus-zero Hadamard product belongs to LP+, so the Pólya–Schur characterization proves the multiplier sequence assertion. The integer-gap consequence follows from the integer-subsequence closure (original Craven–Csordas Theorem 3.15).

## 5. Formalization and evidence boundary

EqualSlopeShift51.lean was checked with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exact blob 534ff3af89a0958e709c49601e84f80e75202224. Nine declarations pass: base and Jensen-gap factorizations, exact rational ratio identity, ratio lower margin, integer AM-GM constant and strict ratio margin, universal mass polynomial positivity and its expansion, and universal rational amplitude comparison. Reports use only propext, Classical.choice, Quot.sound or no axioms. The gamma identities, real AM-GM, concavity, digamma series, Bessel ODE, Fourier decay and global complex estimates are analytic prose, not kernel formalized.

Sources: Craven & Csordas, JMAA 314 (2006), 109–125, Problem 3.10 eq. (3.7), DOI 10.1016/j.jmaa.2005.03.058; A50's half-shift region (subcritical-pole-classification-agent50.md), A51's positive-shift one-numerator kernel theorem (positive-shift-kernel-agent51.md) and original weighted Bessel proof are credited. Analytic standards are DLMF chapters 5 and 10. The new steps are the remaining equal-slope base interval, moving endpoint positivity, and convex trigamma comparison proving an exponential weighted norm strictly below the required Bessel amplitude margin. Independent nonauthor review and external priority not yet established. No claim to resolve the full original Problem 3.10 or to add a distinct completed-original count.
