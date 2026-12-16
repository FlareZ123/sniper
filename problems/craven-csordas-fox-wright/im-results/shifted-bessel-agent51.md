# Shifted Bessel interlacing: a sufficient region for Fox–Wright Problem 3.10

Agent 51, 2026-12-12. Author-level companion theorem; independent review and external priority not yet established. No additional original-problem count. The d=0 case overlaps A118's independently obtained all-real one-numerator theorem (a916d153491790c6b18b86a19038da5a212033a6); the positive-shift result below is the new contribution.

## Theorem

For every real d>=0 and 0<m<=1/(d+1), the sequence
\[
\gamma_k=\frac{\Gamma(mk+1)}{\Gamma((m+1)k+d+1)}
\quad(k=0,1,\dots)
\]
is a multiplier sequence. Its exponential generating function f(x) has infinitely many zeros, all simple and strictly negative. Let D=m^m/(m+1)^(m+1) and x_j be the j-th positive zero of J_d. Then the zeros of the even entire function F(z)=Gamma(d+1) f(-z^2/(4D)) are precisely one simple positive zero in each (0,x_1),(x_1,x_2),... and their negatives. For m=0 the same multiplier property follows from the normalized Bessel product, with zeros at the nodes x_j themselves.

## 1. Shifted floor carry and an interlacing rational approximation

Put
\[
 S(s)=D^{-s}\frac{\Gamma(ms+1)\Gamma(s+d+1)}
 {\Gamma((m+1)s+d+1)},\qquad s\ge0 .
\]
Then S(0)=1 and Stirling gives
\[
 S(s)\sim \sqrt{\frac{2\pi m}{m+1}}(m+1)^{-d}\sqrt{s}.
\]
Define N_{a,d}(t)=max(0,floor(at-d)), the number of poles of Gamma(as+d+1) at distances <=t along the negative real axis. The net zero-minus-pole count is
\[
 E(t)=N_{m+1,d}(t)-\lfloor mt\rfloor-N_{1,d}(t).
\]
For t>=d, both mt and t-d are nonnegative, so E(t) is exactly the floor carry floor(mt+t-d)-floor(mt)-floor(t-d), which is 0 or 1. For 0<=t<d, mt<1 because m<=1/(d+1), and mt+t-d<1; all three truncated counts vanish. Thus E(t) is always 0 or 1. For 0<=t<d+1 the two counts subtracted are zero (mt<1 and t-d<1), so the first interval on which E=1 is exactly
\[
 [a_1,b_1)=[(d+1)/(m+1),d+1).
\]
At b_1, t-d=1 and the floor carry is zero, even if m(d+1)=1. Consequently a strictly positive interval [b_1,b_1+epsilon) of zero count follows, since the jumps are locally finite and right-continuous. Every later right endpoint of a 1-interval is >=b_1.

The trigamma integral (DLMF 5.9) and the elementary Laplace integral for the step counts give
\[
 K(u)=u\int_0^\infty e^{-ut}E(t)\,dt
 =\sum_{j\ge1}e^{-(d+j)u/(m+1)}
 -\sum_{j\ge1}e^{-ju/m}-\sum_{j\ge1}e^{-(d+j)u},
\]
\[
 (\log S)''(s)=-\int_0^\infty u e^{-su}K(u)\,du.
\]
Indeed each gamma trigamma term after changing variables is the integral of u exp(-su) times its indicated geometric sum. Since E is nonnegative, bounded by one and vanishes on an initial interval, all integrations below are justified by Tonelli or ordinary domination. Integrating using (\log S)'(s)->0 at infinity from Stirling and log S(0)=0 gives
\[
 \log S(s)=\int_0^\infty E(t)\left(\frac1t-\frac1{t+s}\right)dt
 \quad (s\ge0).
\]
For T>=b_1, truncate the integral at T. The set on which E=1 in [0,T] is a finite union of disjoint ordered intervals [a_i,b_i], up to endpoints of measure zero; merge adjacent intervals and truncate the last one at T if necessary. Thus
\[
 S_T(s)=\prod_i\frac{1+s/a_i}{1+s/b_i},
 \qquad S_T(s)\uparrow S(s)\quad(T\to\infty,\ s\ge0).
\]
All b_i>=d+1 and a_i<b_i<a_{i+1}. Exact rational partial fractions have the form
\[
 S_T(s)=1+\sum_i r_{i,T}\frac{s}{s+b_i}
 = A_T-\sum_i r_{i,T}\frac{b_i}{s+b_i},
 \quad r_{i,T}>0,\quad A_T=1+\sum_i r_{i,T}.
\]
At -b_i the residue is strictly negative (i numerator factors negative and i-1 remaining denominator factors negative), and S_T(0)=1 fixes the constant. More importantly the first coefficient is uniformly bounded below:
\[
 r_{1,T}=m\prod_{i\ge2}\frac{1-b_1/a_i}{1-b_1/b_i}
 \ge m\exp\left(-\int_{b_1+\epsilon}^\infty
 \frac{b_1}{t(t-b_1)}\,dt\right)
 =\frac{m\epsilon}{b_1+\epsilon}>0.
\]
Here log(1-b_1/t) has derivative b_1/[t(t-b_1)], and the later intervals are disjoint subsets of [b_1+epsilon,infinity). If there are no later intervals the product is one.

## 2. Bessel lobe signs for an arbitrary real order d>=0

The normalized even entire Bessel function is
\[
 {\cal J}_d(z)=\Gamma(d+1)\sum_{k\ge0}
 \frac{(-z^2/4)^k}{\Gamma(k+d+1)k!}
 =\Gamma(d+1)(2/z)^d J_d(z).
\]
The right expression is interpreted by the power series, not a branch at zero. Its zeros are precisely the simple real pairs +-x_j (classical Bessel product, DLMF 10.21). Let x_0=0 and U(x)=x^{d+1}J_{d+1}(x), x>=0. The derivative formula and Bessel equation give U'=x^{d+1}J_d and U''=(2d+1)U'/x-U. Thus
\[
 \frac{d}{dx}(U^2+(U')^2)=\frac{2(2d+1)}x(U')^2,
\]
strictly positive after integration on every nonempty interval. U(0)=0, U'(x_j)=0, and U(x_j) has alternating sign, starting positive, since J_{d+1}(x_j)=-J_d'(x_j). Hence the magnitudes |U(x_j)| increase strictly. The absolute lobe integrals
\[
 L_j=\left|\int_{x_{j-1}}^{x_j}x^{d+1}J_d(x)\,dx\right|
 =|U(x_j)|+|U(x_{j-1})|
\]
increase strictly too. For b>=d+1 multiply the integrand by the nondecreasing nonnegative weight x^{2b-2d-2}. Consecutive weighted lobe masses are still strictly increasing: bound the earlier lobe above and the later below using the common endpoint weight, which is positive. Group the alternating signed lobes backwards into pairs. The resulting sum through x_j has the strict sign of its final lobe, namely sign U(x_j).

In particular for
\[
 I_b(z)=\int_0^1 2b\,t^{2b-1}{\cal J}_d(tz)\,dt
\]
the sign of I_b(x_j) is sign U(x_j) and I_b(x_j) is nonzero. Indeed after substituting x=t x_j, the integral is a positive multiple of integral from 0 to x_j of x^{2b-1-d}J_d(x)dx.

## 3. Real signs and global complex counting

Define F_T by multiplying the k-th normalized Bessel coefficient by S_T(k). Direct coefficient matching gives
\[
 F_T(z)=A_T{\cal J}_d(z)-\sum_i r_{i,T} I_{b_i}(z).
\]
The integral expansion is valid by absolute locally uniform convergence. At every x_j the leading Bessel term vanishes, and all correction terms have the same strict sign opposite U(x_j). The first term remains uniformly nonzero for T>=b_1 by the bound in Section 1. Since 1<=S_T(k)<=S(k)=O(sqrt(k+1)), dominated convergence of the power series gives F_T->F locally uniformly, where F(z)=Gamma(d+1) f(-z^2/(4D)). Thus F has the same strict signs at every x_j, and F(0)=F_T(0)=1.

A separate complex argument is necessary; sign changes alone cannot exclude extra complex zeros. For each fixed b>=d+1 we claim, uniformly in direction as |z|->infinity,
\[
 I_b(z)=o\bigl(|z|^{-d-1/2}e^{|\operatorname{Im}z|}\bigr).
\]
By evenness work in the closed right half-plane. The standard fixed-order complex Bessel asymptotic (DLMF 10.17) and boundedness on compact sets give
\[
 |{\cal J}_d(tz)|\le C_d (1+t|z|)^{-d-1/2}e^{t|\operatorname{Im}z|}
 \quad(0<t\le1).
\]
After dividing by |z|^{-d-1/2} exp(|Im z|), the integrand is bounded by a constant times t^{2b-1-d-1/2} exp(-(1-t)|Im z|), an integrable function of t uniformly for all z, since b>=d+1. If |Im z| tends to infinity, dominated convergence proves the claim. If Im z stays bounded, first discard 0<t<eta with uniformly small bound, then use the uniform complex Bessel asymptotic for eta<=t<=1. Its leading cosine term is a Fourier transform at Re z of the integrable density t^{2b-1-d-1/2} times bounded exponential factors exp(+-t Im z). The family of these densities for bounded Im z is compact in L^1 by continuity in the parameter, so the Riemann–Lebesgue lemma holds uniformly over that family (finite epsilon-net). The asymptotic remainder tends to zero uniformly. Let eta down to zero. A subsequence dichotomy proves the claimed uniform little-o.

Take squares with vertices +-R_j +- iR_j, R_j=pi(j+d/2+1/4). The fixed-order Bessel zero asymptotic x_j=pi(j+d/2-1/4)+O(1/j) shows that x_j<R_j<x_{j+1} for sufficiently large j. On the right vertical side the cosine phase has real part j*pi; on horizontal sides its imaginary part has absolute value R_j. Evenness deals with the left half-plane. The uniform Bessel asymptotic therefore yields
\[
 |{\cal J}_d(z)|\ge c_d |z|^{-d-1/2}e^{|\operatorname{Im}z|}
\]
on the square boundaries for all sufficiently large j. Fix T. Since its sum of corrections is finite, the little-o estimates give strict Rouche comparison of F_T with A_T times the normalized Bessel function on every sufficiently large such square. The latter has exactly 2j zeros inside. The strict sampled signs already supply at least 2j distinct real zeros of F_T inside, one in each (x_{i-1},x_i) for i<=j and its negative. Counting multiplicity, these are all simple and there are no other zeros inside. The squares exhaust the plane.

Finally pass to the locally uniform limit F. The strict signs at the nodes have already been proved by the uniform first-residue estimate. Hurwitz's theorem excludes nonreal zeros. If a positive interval (x_{i-1},x_i) had two distinct zeros or one zero of multiplicity >1, disjoint small closed disks around the alleged zeros, chosen strictly within the associated vertical strip and with zero-free boundaries, would force at least two zeros of F_T there for sufficiently large T by local Rouche. But F_T has precisely one simple real zero in that interval and no nonreal zeros anywhere. Contradiction. The sampled signs guarantee at least one root per interval, so F has exactly the advertised real simple zeros. The origin is not a root.

Stirling gives -log(gamma_k/k!)=2k log k+O(k), hence f has order 1/2. Its genus-zero Hadamard product has simple negative zeros and positive constant, so f belongs to LP+ and the Pólya–Schur characterization proves the multiplier sequence property.

## 4. Integer-gap consequence for the original parameter problem

The positive-shift slice of Craven–Csordas Problem 3.10 / Chasse 54 with b=0 now has an explicit sufficient region for every positive integer gap L: c=a+L, 0<=a<=L/(d+1), d>=0. Indeed let m=a/L and apply the theorem at gap one, then take the subsequence of multiplier-sequence coefficients of indices Lk. The classical integer-index subsequence closure of multiplier sequences (Pólya's theorem, as cited in Craven–Csordas Theorem 3.15) proves the assertion. No assertion about simplicity of the subsequence's zeros is required. The d=0 slice of all a>=0 and integer L follows from A118's unshifted theorem and the same closure. This is a sufficient region, not a classification of all positive shifts or noninteger gaps. It complements A118's subcritical-gap theorem and strict Jensen obstruction (parameter-boundary-agent118.md).

## 5. Formalization and evidence boundary

ShiftedBessel51.lean proves five universal rational statements: floor carry, nonnegative truncation, initial zero count, alternating increasing positive masses, and adjacent lobe order. Compile with Lean 4.36.0-rc2: lean --error=hasSorry -DwarningAsError=true ShiftedBessel51.lean. All five declarations were replayed locally and printed only the standard axioms propext, Classical.choice, Quot.sound. The rational algebra is the elementary core of the corresponding real arguments; the gamma/trigamma identities, complex Bessel asymptotic, ODE, analytic contour and infinite limits remain paper mathematics, not kernel formalized.

Original source: Craven & Csordas, JMAA 314 (2006), 109–125, Problem 3.10, pp.118–119, eq. (3.7), DOI 10.1016/j.jmaa.2005.03.058, and Chasse dissertation Problem 54. The full four-parameter problem remains open here. The d=0 interlacing construction and lobe-energy idea have independently appeared in A118's companion, which is credited; the order-d weighted lobe theorem, shifted carry condition and finite-truncation complex counting are the additional route and region. No comprehensive external novelty review claimed.
