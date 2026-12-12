# Positive shifted gamma kernel: m>=1, 0<=d<=1/m

Agent 51, 2026-12-12. Author-level companion to shifted-bessel-agent51.md; additional sufficient region for Craven–Csordas Problem 3.10 / Chasse 54. Independent review and scoped external priority pending; no additional completed original count.

## Theorem
For all real m>=1 and 0<=d<=1/m, the sequence gamma_k=Gamma(mk+1)/Gamma((m+1)k+d+1) is a multiplier sequence. Its EGF f has only simple, strictly negative zeros. Put M=m+1, D=m^m/M^M, nu=d-1/2. The even F(z)=Gamma(d+1) f(-z^2/(4D)) has exactly one positive zero in every interval between consecutive positive zeros of J_{nu+1}, including the initial interval from zero, and their negatives. There are no other zeros.

In Problem 3.10 notation this proves b=0, c=a+1, a>=1, 0<=d<=1/a. Together with the earlier shifted Bessel theorem (small slope a<=1/(d+1)) and the trivial reciprocal gamma case a=0, integer-index subsequence closure gives b=0, c=a+L, positive integer L, either 0<=a<=L/(d+1) or a>=L and 0<=d<=L/a. The full classification remains open.

## 1. Balanced kernel and endpoint concavity

The normalized even Bessel reference
\[
 {\cal J}_{\nu}(z)=\Gamma(\nu+1)\sum_{k\ge0}
 \frac{(-z^2/4)^k}{\Gamma(k+\nu+1)k!}
 =\Gamma(\nu+1)(2/z)^\nu J_\nu(z)
\]
uses the power series to interpret the expression at zero. Define
\[
 W_d(s)=D^{-s}\frac{\Gamma(d+1)}{\Gamma(d+1/2)}
 \frac{\Gamma(ms+1)\Gamma(s+d+1/2)}{\Gamma(Ms+d+1)}.
\]
It has W_d(0)=1 and, by Stirling, the positive finite limit
\[
 A_d=\frac{\Gamma(d+1)}{\Gamma(d+1/2)}
 \sqrt{2\pi m/M}\,M^{-d}.
\]
The coefficient of F at index k equals W_d(k) times the corresponding normalized Bessel coefficient.

Write g_a(u)=1/(exp(u/a)-1) and B(u)=exp(u/2)g_1(u)=g_2(u)-g_1(u). The trigamma integral gives
\[
 (\log W_d)''(s)=-\int_0^\infty u e^{-su} K_d(u)\,du,\quad
 K_d(u)=e^{-du/M}g_M(u)-g_m(u)-e^{-du}B(u).
\]
The slopes and shifts balance, giving K_d(u)=O(u) at zero. For fixed u>0, the derivative of g_a in a is u^{-1}[(u/(2a))/sinh(u/(2a))]^2, increasing in a since x/sinh x is decreasing for x>0. Because M=m+1 and m>=1, g_M-g_m>=g_2-g_1=B, i.e. K_0>=0.

At the other endpoint d=1/m,
\[
 e^{-u/(mM)}g_M-g_m=e^{-u/m}(g_M-g_m).
\]
This follows immediately from g_a=exp(-u/a)/(1-exp(-u/a)). Hence K_{1/m}=e^{-u/m}K_0>=0. For intermediate d set q=e^{-du/M}. As a function of q the kernel is g_M q-g_m-B q^M, concave on [exp(-u/(mM)),1], because B>0 and M>=2. Its endpoint values are nonnegative, so
\[
 K_d(u)\ge0\qquad (u>0,\ m\ge1,\ 0\le d\le1/m).
\]
This is the key shifted identity.

Let lambda(du)=K_d(u)du/u. The measure is finite and absolutely continuous, with finite exponential moment of order h=d/2: every exponential rate in K_d exceeds h (1/m>h, d+1/2>h and (1+d)/M>h since 1+d-Mh>0). Comparison of second derivatives and the limit at infinity gives W_d(s)/A_d=exp(-lambdaHat(s)) for s>=-h. Indeed both log(W_d/A_d) and -lambdaHat tend to zero at infinity; an affine difference with that limit vanishes identically. All gamma arguments on this interval are positive. Thus
\[
 I:=\int_0^\infty e^{hu}\,d\lambda(u)
   =\log A_d-\log W_d(-h).
\]
The signed measure eta=sum_{j>=1} (-1)^j lambda^{*j}/j! is absolutely continuous, and its exponential weighted total variation satisfies
\[
 \|\eta\|_{-h}:=\int e^{hu}\,d|\eta|(u)\le e^I-1
\]
by multiplicativity of the exponential weight under convolution. The transform identity and absolute coefficient matching give locally uniformly
\[
 F(z)=A_d\left[{\cal J}_\nu(z)+
 \int_0^\infty {\cal J}_\nu(e^{-u/2}z)\,d\eta(u)\right].
\]

## 2. Uniform exponential norm, no quadrature

Set x=1-mh in [1/2,1]. Substitution of s=-h into the exact gamma ratio gives
\[
 I=\tfrac12\log(2m/M)
 +h\left(m\log(M/m)-\log M\right)
 +\int_0^h [\psi(x+t)-\psi(1/2+t)]\,dt.
\]
Here d=2h and 1+d-Mh=x+h; the integral is the fundamental theorem of calculus for log Gamma. By decreasing trigamma and psi'(1/2)=pi^2/2<5, the last integral lies between 0 and 5h(x-1/2)=5h(1/2-mh). Moreover m log(1+1/m)<=1, log M>=log 2>=1/2, log 2<7/10, log(1-1/M)<=-1/M. It follows that
\[
 I\le \frac7{20}-\frac1{2(m+1)}+3h-5mh^2\le\frac{11}{20}.
\]
For the last inequality complete the square: 3h-5mh^2<=9/(20m). Then 9/(20m)-1/(2(m+1))<=1/5 since 9-m<=4m(m+1) for m>=1. These elementary bounds are uniform over all real parameters, not grid samples. The accompanying Lean file proves the full rational algebraic envelope with arbitrary m,h.

Using the exponential series through degree 4 and its geometric tail (ratio at most 11/120 after degree 5) gives
\[
 e^{11/20}\le\frac{3627353251}{2092800000}<\frac95.
\]
Consequently ||eta||_{-h}<4/5.

## 3. Uniform real Bessel comparison by two energy functions

Here -1/2<=nu<=1/2, since d<=1/m<=1. For real x>0 put w(x)=sqrt(x)J_nu(x), p(x)=1+(1/4-nu^2)/x^2. The Bessel ODE gives w''+p w=0, with p>=1 and p'<=0. The ordinary energy E=w'^2+p w^2 has derivative p' w^2<=0, while the Sonin quantity S=w^2+w'^2/p has derivative -p' w'^2/p^2>=0. Both tend to 2/pi at infinity by the real Bessel asymptotic and derivative formula. Hence |w(x)|^2<=2/pi and E(x)>=2/pi for all x>0.

Let y_j denote the positive zeros of J_{nu+1}. At such a node J_nu'=nu J_nu/y_j, hence w'=d w/y_j, giving
\[
 |w(y_j)|^2\ge\frac{2/\pi}{1+d/y_j^2}.
\]
All y_j>2: the alternating series for J_{nu+1} is strictly positive on 0<x<=2 because its consecutive absolute-term ratio is at most 1/(nu+2)<=2/3 there and then decreases. Thus 1+d/y_j^2<5/4.

Since nu+1/2=d, with C=2^nu Gamma(nu+1)>0,
\[
 |{\cal J}_\nu(t y_j)|\le C\sqrt{2/\pi}\,y_j^{-d}t^{-d}
 \quad(0<t\le1),\qquad
 |{\cal J}_\nu(y_j)|>C\sqrt{2/\pi}\,y_j^{-d}\sqrt{4/5}.
\]
With t=e^{-u/2}, the correction integral is bounded by the first displayed scale times ||eta||_{-h}<4/5, strictly smaller than sqrt(4/5). Therefore F(y_j) has exactly the same nonzero sign as J_nu(y_j). By classical interlacing of J_nu and J_{nu+1} for nu>-1, this sign alternates with j and is negative at the first positive node. F(0)=1, so at least one root lies in each required real interval.

## 4. Global zero count

For fixed m,d the correction integral in Section 1 is o(|z|^{-d} exp(|Im z|)), uniformly in direction as |z|->infinity. Indeed by evenness use the right half-plane. The standard fixed-order complex Bessel asymptotic (DLMF 10.17) yields the bound C'(1+t|z|)^{-d} exp(t|Im z|) for the normalized Bessel function at tz. After dividing by |z|^{-d} exp(|Im z|), this is bounded by C' t^{-d} exp(-(1-t)|Im z|), integrable against |eta| because of its exponential moment. If |Im z| tends to infinity, dominated convergence applies: eta has no atom at u=0, hence t<1 almost everywhere. If |Im z| is bounded, truncate t near 0 using weighted integrability, then apply the uniform complex Bessel asymptotic on the remaining compact t interval and the Riemann–Lebesgue lemma. The leading terms are Fourier transforms of the absolutely continuous pushforward of eta multiplied by t^{-d} and bounded factors exp(+-t Im z). For bounded Im z these densities form a compact family in L^1, so a finite epsilon-net gives uniform Fourier decay. The asymptotic remainder tends to zero uniformly; the truncated tail is arbitrarily small. The subsequence dichotomy proves the claimed uniform little-o.

Use squares with vertices +-y_j +- i y_j. The asymptotic y_j=pi(j+(nu+1)/2-1/4)+O(1/j) gives a cosine phase on the positive vertical side whose real part tends to j*pi. On the horizontal sides the imaginary part has absolute value y_j. Evenness deals with the other half-plane. Thus the complex Bessel asymptotic bounds |Jcal_nu(z)| below by a fixed positive multiple of |z|^{-d} exp(|Im z|) on all four sides for sufficiently large j. By classical Bessel interlacing and its normalized product (DLMF 10.21), Jcal_nu has exactly 2j zeros inside each square. Strict Rouche comparison gives the same count for F, while the real signs from Section 3 already provide 2j distinct real zeros there. All must be simple, with no others. The squares exhaust the plane. Since F(0)=1 and the substitution -z^2/(4D) preserves multiplicity away from zero, f has precisely simple negative zeros. Its order is 1/2 by Stirling; the genus-zero Hadamard product belongs to LP+, and Pólya–Schur finishes the multiplier assertion.

## 5. Formalization and evidence boundary

ShiftedKernel51.lean was compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. It proves five declarations: universal completing-square inequality, universal m>=1 rational margin, the full weighted-mass rational envelope (arbitrary m,h), exact rational exponential bound after clearing denominators, and the exact Bessel amplitude margin. All reports have standard axioms only or no axioms. The analytic gamma, positive-kernel concavity, digamma integral, Bessel ODE, Fourier decay and complex contour arguments are written above, not kernel formalized.

Sources: Craven & Csordas, JMAA 314 (2006), 109–125, Problem 3.10 eq. (3.7), DOI 10.1016/j.jmaa.2005.03.058; A5 unshifted cosine theorem (signed-gamma-convolution-agent5.md) and A51 small-slope shifted theorem (shifted-bessel-agent51.md) are credited. This additional sufficient region uses a new shifted endpoint-concavity identity and weighted Sonin/energy comparison. A46's necessary unit-gap shift obstruction and the remaining noninteger-gap problem are not contradicted or resolved. No external novelty determination or additional complete-original count claimed.
