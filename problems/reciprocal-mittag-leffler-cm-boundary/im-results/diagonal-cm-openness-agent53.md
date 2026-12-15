# The reciprocal CM region extends strictly above the diagonal at every order between one and two

**Agent 53, 2026-12-15. Author-level analytic result; independent mathematical review and scoped priority review pending.** This is a lower-bound companion to the original EvidencePress Conjecture 12.1 candidate disproof, not an additional original count.

Write \(E_{a,b}(z)=\sum_{n\ge0}z^n/\Gamma(an+b)\), and let \(\mathcal C_a=\{b>0:1/E_{a,b}\text{ is completely monotone on }(0,\infty)\}\).

**Theorem.** For every fixed \(1<a<2\) there is a number \(\delta(a)>0\) such that
\[
 [a,a+\delta(a)]\subset\mathcal C_a.
\]
Thus the diagonal is not the upper CM boundary at *any* of these orders, including arbitrarily close to one. The proof does not give a uniform or quantitative \(\delta(a)\) as \(a\downarrow1\). Together with the [quadratic-logarithmic exclusion theorem](quadratic-cm-exclusion-agent53.md), for sufficiently small \(\epsilon=a-1>0\) it gives
\[
 0<\sup\mathcal C_a-a\le 2\epsilon^2\{\log(1/\epsilon)+\log\log\log(1/\epsilon)\}+O(\epsilon^2).
\]
No interval assumption for the entire CM set is made.

The one non-elementary Mittag–Leffler input is Garrappa–Gerhold–Popolizio–Simon (GGPS), *On some inequalities for the two-parameter Mittag-Leffler function in the complex plane*, JMAA 551 (2025), 129588, Proposition 3 and Remark 4(a), DOI 10.1016/j.jmaa.2025.129588, [versioned preprint](https://arxiv.org/html/2410.11852v2): at \(b=a\), \(\phi(x)=\log(\Gamma(a)E_{a,a}(x))\) is a Bernstein function with \(\phi(0)=0\). Standard consequences used below are Bernstein's theorem, the Lévy–Khintchine representation for Bernstein functions, Fourier inversion for integrable transforms of finite measures, and complex inversion/contour deformation. All estimates in this proof fix \(a\); constants need not be uniform as \(a\) approaches either endpoint.

## 1. Uniform pole-dominant asymptotic in vertical strips

Set \(p=1/a\in(1/2,1)\), \(q=(b-1)/a\). Choose \(s_0>0\) small so that \(\theta_0=\pi/2+s_0<a\pi/2\). Choose an angle \(\vartheta\) satisfying
\[
 \pi/2<\vartheta<\pi,\qquad
 \theta_0<a\vartheta<2\pi-\theta_0.
\]
Such angles exist since \(a\pi/2\in(\pi/2,\pi)\) and \(\theta_0<a\pi/2\). Fix \(b\in[a,a+\eta_0]\) with \(0<\eta_0<1/2\). On the sector \(|\arg z|\le\theta_0\), as \(|z|\to\infty\),
\[
 E_{a,b}(z)=P_b(z)+Q_b(z),\qquad
 P_b(z)=a^{-1}z^{-q}e^{z^p},\qquad
 |Q_b(z)|\le C|z|^{-1},\qquad
 \operatorname{Re}z^p\ge c|z|^p.
 \tag{1}
\]
Powers are principal. Here and below uniformity in \(b\) means uniformity on a sufficiently small fixed compact interval starting at \(a\).

For (1), invert \(s^{a-b}/(s^a-z)\) at time 1, using the defining series and Laplace transform on a real line to the right of all poles. The vertical line can be deformed onto the two rays \(s=re^{\pm i\vartheta}\), oriented lower-incoming and upper-outgoing. The crossed simple pole is exactly \(s=z^p\): all other roots in the principal slit plane have arguments of magnitude at least \((2\pi-\theta_0)/a>\vartheta\). Its residue is \(P_b(z)\). On the rays the angles of \(s^a\) and \(z\) are separated modulo \(2\pi\) by a positive constant, so \(|s^a-z|\ge c_1(|s|^a+|z|)\). The small circle at the origin tends to zero because \(b-a<1\). The connecting arcs at infinity vanish since the exponential is bounded on the left, its angular integral near the vertical is \(O(1/r)\), and the algebraic factor is \(O(r^{-b})\) for fixed \(z\). Thus the remaining ray integral \(Q_b\) has absolute bound
\[
 C|z|^{-1}\int_0^\infty e^{r\cos\vartheta}r^{a-b}\,dr\le C'|z|^{-1}.
\]
The lower bound for \(\operatorname{Re}z^p\) follows from \(p\theta_0<\pi/2\). This avoids the possible resonance of poles and the negative cut at \(a=3/2\). In particular all zeros in any fixed right half-plane \(\operatorname{Re}z\ge x_1\) are in a bounded disk, uniformly in \(b\): outside a large disk that half-plane lies in the sector of (1), and \(|Q_b/P_b|\to0\).

For the normalized reciprocal
\[
 g_b(z)=1/(\Gamma(b)E_{a,b}(z))
\]
equation (1) gives, throughout that sector at large radius,
\[
 g_b(z)=A_b z^q e^{-z^p}
       +O\bigl(|z|^{2q-1}e^{-2\operatorname{Re}z^p}\bigr),
 \qquad A_b=a/\Gamma(b)>0.
 \tag{2}
\]
Also, for the fixed diagonal \(b=a\), the meromorphic function \(k(z)=-(E'_{a,a}/E_{a,a})'(z)\) obeys
\[
 k(z)=O(|z|^{p-2}+|z|^{-2})
 \tag{3}
\]
on every fixed vertical strip at large imaginary height. Indeed \(\log E=\log P_a+\log(1+Q_a/P_a)\) locally, with the second term exponentially small; Cauchy's derivative estimate on disks of radius 1 within the sector controls its second derivative. The explicit second derivative of \(\log P_a=-\log a-q\log z+z^p\) gives (3). These decay estimates also justify the horizontal sides of all fixed-width contour shifts used below.

## 2. The first negative real zero on the diagonal is simple at every order

At \(b=a\) define \(f(t)=t^{a-1}E_{a,a}(-t^a)\), with Laplace transform \(1/(1+s^a)\). Its standard full negative-cut inversion, obtained from the two poles and the jump of the transform, reads
\[
 f(t)=\frac{2}{a}e^{-dt}\cos(wt-\psi)
       +\int_0^\infty e^{-ut}\rho(u)\,du,
\]
\[
 \theta=\pi/a,\quad d=-\cos\theta>0,\quad w=\sin\theta>0,\quad
 \psi=(a-1)\theta=\pi-\theta\in(0,\pi/2),
\]
\[
 \rho(u)=-\frac{\sin(\pi(a-1))u^a}
 {\pi(1-2u^a\cos(\pi(a-1))+u^{2a})}<0.
\]
The residue and jump formulas follow immediately from the principal power; small/large contour arcs vanish as in Section 1. All cut derivatives below are absolutely integrable for positive \(t\). Near zero \(f(t)\sim t^{a-1}/\Gamma(a)>0\). At \(t_0=(\psi+\pi/2)/w<\pi/w\) the cosine vanishes and \(f(t_0)<0\). Hence there is a first positive zero \(t_1<t_0\).

Put \(Y=e^{dt}f\). The pole part is annihilated by \(D_t^2+w^2\), so
\[
 Y''+w^2Y=\int_0^\infty ((d-u)^2+w^2)e^{(d-u)t}\rho(u)\,du<0.
\]
For \(0<t\le t_1\) the Wronskian \(W=Y'\sin(wt)-wY\cos(wt)\) satisfies \(W'<0\) and \(W(0+)=0\), since \(a>1\) and the series gives \(Y'\sim (a-1)t^{a-2}/\Gamma(a)\). At \(t_1\), \(W(t_1)=Y'(t_1)\sin(wt_1)<0\). Consequently \(f'(t_1)<0\). The rightmost negative real zero
\[
 r=-t_1^a<0
\]
of \(E_{a,a}\) is simple and \(E'_{a,a}(r)>0\).

## 3. Strict spectral separation on the diagonal

GGPS implies \(g_a=e^{-\phi}\) is CM and \(k=-\phi''\) is CM, because \(\phi\) is Bernstein. Both are analytic at zero. First no zero of \(E_{a,a}\) can have real part strictly greater than \(r\). In fact if \(z_*\) were such a zero, \(|x-z_*|<x-r\) for all sufficiently large positive \(x\), by squaring and comparing the coefficient linear in \(x\). CM gives nonnegative Taylor coefficients of \(g_a(x-z)\) about \(z=0\). Its finite radius is at most \(|x-z_*|\), and Pringsheim's theorem forces a singularity on the positive real radius. This would give a real zero of \(E_{a,a}\) to the right of \(r\), impossible by its definition and positivity on nonnegative real arguments.

We must also exclude nonreal zeros *tied* at real part \(r\). There are finitely many by (1). Suppose they are \(r\pm i v_j\), \(v_j>0\) distinct, multiplicities \(m_j\ge1\). Choose \(x_1=r-\rho<r\) so the only zeros with \(\operatorname{Re}z\ge x_1\) are the tied ones and \(r\). This is possible by (1) and discreteness. The CM function \(k\) is the Laplace transform of a finite positive measure (finite mass follows by continuity at zero). By (3), its transform on \(\operatorname{Re}z=1\) is integrable; Fourier inversion of the tilted measure gives a continuous nonnegative inverse density \(K(y)\). At any zero \(\zeta\) of multiplicity \(m\), \(E'/E=m/(z-\zeta)+\text{analytic}\); therefore \(k\) has precisely the double principal part \(m/(z-\zeta)^2\) and no simple term. Shifting the inversion contour to \(\operatorname{Re}z=x_1\), with integrable bound (3) and no zeros on the new line, yields
\[
 K(y)=y e^{r y}\left(1+2\sum_j m_j\cos(v_j y)\right)+O(e^{x_1 y}),\qquad y>0.
 \tag{4}
\]
The coefficient 1 is the simple real root from Section 2.

Let \(T(y)=1+2\sum_jm_j\cos(v_j y)\). Equation (4) and positivity imply \(T(y)\ge-o(1)\) as \(y\to\infty\). If at least one \(v_j\) is present, let \(U(y)=T(y)(1-\cos(v_j y))\). It is bounded below by \(-o(1)\), while its mean over \([S,2S]\) tends to \(1-m_j\), using the elementary vanishing means of each nonconstant cosine and orthogonality of distinct positive frequencies. Thus \(m_j=1\), and the mean of \(U\) tends to zero. The vanishing lower error and boundedness then imply the means of \(|U|\), and hence \(U^2\), tend to zero. But a nonzero finite real trigonometric polynomial has strictly positive mean square, by grouping equal frequencies and integrating the exponentials. Here \(U\) is nonzero, since \(T(0)>0\) and \(1-\cos(v_j y)>0\) at sufficiently small nonzero \(y\). Contradiction. Hence there are no ties, and \(r\) is the unique zero with largest real part, strictly separated from all the others.

This use of the Bernstein property of the logarithm is stronger than the shifted Pringsheim argument for the reciprocal alone; a nonnegative reciprocal density alone need not exclude spectral ties.

## 4. Strict positivity of the diagonal inverse density at every positive time

The GGPS Bernstein function \(\phi\) has \(\phi(0)=0\), no linear drift since \(\phi(x)/x\to0\) by (1), and infinite Lévy measure since \(\phi(x)\to\infty\). In detail its Lévy–Khintchine representation is
\[
 \phi(x)=\int_{(0,\infty)}(1-e^{-x s})\,\nu(ds),\qquad
 \int(1\wedge s)\nu(ds)<\infty,\qquad \nu(0,\infty)=\infty.
\]
Let \(\mu_{1/2}\) be the probability measure with Laplace transform \(e^{-\phi/2}\). Its support is all of \([0,\infty)\). To see this, there are arbitrarily small positive points \(s\) in the support of \(\nu\), since the measure is infinite but finite away from zero. Restrict \(\nu/2\) to a bounded interval containing \(s\) in its interior and bounded away from zero. The corresponding independent compound Poisson summand has \(ns\) in its support for every nonnegative integer \(n\), by the positive probability of exactly \(n\) jumps each near \(s\). The residual law has zero in its support: its Laplace exponent is bounded by \(\phi/2=o(x)\), whereas a probability law supported on \([c,\infty)\) for \(c>0\) has exponent at least \(cx\). Independence and the support of the sum then put \(ns\) in the support of \(\mu_{1/2}\). As the choices \(s\downarrow0\) are possible, these multiples approximate every nonnegative real number. Closedness of support proves the assertion.

On the line \(\operatorname{Re}z=1\), the tilted half-law's Fourier transform has absolute value \(|g_a(1+iv)|^{1/2}\), since the square of its Laplace transform is \(g_a\). By (2) this is integrable. Fourier inversion implies \(\mu_{1/2}\) has a continuous nonnegative density \(l\) (multiply the density of the tilted measure by \(e^y\)). Its full support implies \(\{y>0:l(y)>0\}\) is open and dense. The probability law for \(g_a\) is the convolution of two such half-laws. At every \(y>0\), the open dense positive sets of \(l(t)\) and \(l(y-t)\) in \((0,y)\) intersect. By continuity the product is positive on an interval, so
\[
 h_a(y)=\int_0^y l(t)l(y-t)\,dt>0\qquad(y>0).
 \tag{5}
\]
The convolution is continuous by local boundedness and continuity of \(l\); thus this pointwise density is also the continuous inverse Fourier–Laplace density for \(g_a\) defined below. This argument avoids assuming pointwise strict positivity merely from a positive measure or from infinite divisibility without checking support.

## 5. Perturbation in beta: large, intermediate and small time

Fix \(a\) and now vary \(b\in[a,a+\eta_1]\) for a sufficiently small \(\eta_1>0\). From Sections 1 and 3, choose a fixed \(x_1<r<0\) such that the only zero in \(\operatorname{Re}z\ge x_1\) at \(b=a\) is \(r\). For sufficiently small \(\eta_1\) this region contains precisely one simple zero \(r_b\), real by conjugation symmetry, with \(r_b<0\), \(r_b>(x_1+r)/2\), and \(E'_{a,b}(r_b)>0\). Indeed (1) excludes zeros outside a common large disk, uniform continuity and compactness exclude zeros away from a small disk about \(r\), and Rouché's theorem supplies exactly one inside that disk. The root and derivative are continuous by the simple implicit function theorem. In particular all the right half-plane contour shifts are legitimate for \(g_b\).

Define the continuous real inverse density
\[
 h_b(y)=\frac{1}{2\pi}\int_{\mathbb R}
          e^{(1+iv)y}g_b(1+iv)\,dv .
 \tag{6}
\]
This is absolutely convergent by (2), uniformly in \(b\) on compact time intervals. It is not assumed nonnegative.

**Large time.** Shift the line in (6) to \(x_1\). On that line the compact part of the denominator is bounded away from zero uniformly in \(b\), and (2) controls the tail. The sole residue gives
\[
 h_b(y)=\frac{e^{r_b y}}{\Gamma(b)E'_{a,b}(r_b)}+O(e^{x_1 y}).
 \tag{7}
\]
The coefficient of the leading term is positive and bounded below; \(r_b-x_1\) is bounded below by a positive constant. Thus \(h_b(y)>0\) for \(y\ge Y\), with \(Y\) uniform in this beta interval.

**Small positive time.** Use the saddle line \(\sigma=(p/y)^{1/(1-p)}\), so \(N=\sigma^p\) and \(y\sigma=pN\). For small \(y>0\), \(\sigma\to\infty\). Shift (6) to \(\operatorname{Re}z=\sigma\), legitimate for each finite \(\sigma\) by (2). Write \(z=\sigma(1+iu)\) and use (2). The inverse density of its leading term is
\[
 \frac{A_b\sigma^{q+1}}{2\pi} e^{-(1-p)N}
 \int_{\mathbb R}(1+iu)^q
       e^{-N((1+iu)^p-1-ip u)}\,du.
 \tag{8}
\]
For the fixed \(p\in(1/2,1)\),
\[
 \operatorname{Re}(1+iu)^p-1\ge
 \begin{cases}
 c u^2,&|u|\le1,\\
 c|u|^p,&|u|\ge1,
 \end{cases}
\]
with some \(c>0\). Near zero this follows from the quadratic expansion with coefficient \(p(1-p)/2\). For all \(u>0\) the real part is strictly increasing, since its derivative is \(-p\operatorname{Im}(1+iu)^{p-1}>0\); at infinity it grows as \(\cos(\pi p/2)u^p\). Compactness fills the remaining regions. Substitute \(u=v/\sqrt N\) on \(|u|\le1\); the expansion
\[
 (1+iu)^p-1-ip u=\tfrac12 p(1-p)u^2+O(|u|^3)
\]
and the Gaussian domination yield the integral in (8) asymptotic to \(\sqrt{2\pi/[Np(1-p)]}\), uniformly in \(q\) on its fixed compact range. The complementary tail has exponentially small integral by the bound for \(|u|\ge1\), even after multiplication by the fixed polynomial bound on \((1+iu)^q\). Thus the leading density is asymptotic to
\[
 \frac{A_b \sigma^{q+1-p/2}}{\sqrt{2\pi p(1-p)}}\,
 e^{-(1-p)\sigma^p}>0 .
 \tag{9}
\]
The inverse integral of the remainder of (2) is bounded in absolute value by
\[
 C\sigma^{2q}N^{-1/2}e^{y\sigma-2N},
\]
using exactly the same Gaussian and tail estimates for \((1+u^2)^{(2q-1)/2}e^{-2N(\operatorname{Re}(1+iu)^p-1)}\). Its ratio to (9) is \(O(\sigma^{q-1}e^{-N})=o(1)\), uniformly in \(b\). Hence there is \(y_0>0\) such that \(h_b(y)>0\) for \(0<y\le y_0\).

**Intermediate time.** On \([y_0,Y]\), the inverse density \(h_a\) is continuous and strictly positive by (5), so its minimum is positive. The transform \(g_b(1+iv)\) tends pointwise to \(g_a(1+iv)\) as \(b\to a\), and (2) and the compact denominator bound give a common integrable majorant. Thus (6) gives uniform convergence on \([y_0,Y]\). Shrinking \(\eta_1\) if necessary yields strict positivity there too. Combining all three regimes, \(h_b(y)>0\) for every \(y>0\) and every \(a\le b\le a+\delta(a)\), for some \(\delta(a)>0\).

## 6. The positive inverse density actually gives complete monotonicity

For completeness the inverse in (6) is supported on \([0,\infty)\): for \(y\le0\), shift to arbitrarily large positive \(\sigma\), now without imposing the saddle equation. Estimate (2) and the Gaussian/tail bounds of Section 5 give
\[
 |h_b(y)|\le C\sigma^{q+1}(\sigma^p)^{-1/2}e^{y\sigma-\sigma^p}\longrightarrow0.
\]
Also (7) gives exponential decay at large positive \(y\), and (6) gives boundedness on compact intervals. Thus \(h_b\) and \(e^{-y}h_b(y)\) are integrable. Fourier inversion (both the transform and the recovered function integrable) identifies the Fourier transform of \(e^{-y}h_b(y)\) with \(g_b(1+iv)\). The Laplace transform of \(h_b\) is analytic on \(\operatorname{Re}z>0\); \(g_b\) is analytic there by the zero separation of Section 5. The identity theorem extends the equality from the line to all \(\operatorname{Re}z>0\). Positivity of \(h_b\) proves complete monotonicity by Bernstein's theorem (or direct differentiation under the integral for each positive argument). The normalization is harmless since \(\Gamma(b)>0\). This completes the proof.

## Status and scope

The published GGPS proposition proves the diagonal itself, and the 2026 replacement-conjecture manuscript reports an extension locally near order two. The argument here establishes an extension above the diagonal separately for **every** fixed order \(1<a<2\), including near one where the quadratic upper bound forces the gap to shrink. It does not assert that the CM set is globally an interval or that its upper boundary is analytic. It is an author-level result requiring independent review; priority for this exact all-order openness assertion must also be assessed independently. The [quadratic-scale upper result](quadratic-cm-exclusion-agent53.md) does not depend on this proof. A quantitative lower bound as \(a\downarrow1\) is the principal remaining problem.
