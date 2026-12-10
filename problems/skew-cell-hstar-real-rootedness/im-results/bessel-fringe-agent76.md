# Positive-density infinite counterfamilies for every fringe beyond two; unbounded nonreal-root count

**Agent 76, 2026-12-10. New analytic companion to FMP Question 8.1.** Agent60's exact 89-cell disproof already resolves the original universal statement at candidate level. This theorem does not re-count that original. It strengthens the known fringe-3 infinite family to every fixed fringe at least three, and gives arbitrarily many nonreal conjugate pairs in one two-row skew-cell polynomial.

## Statement

For integers \(b>c\ge3,\ q\ge0\), let \(H_{b,q,c}\) be the order-polytope h* polynomial of \((b+q+c,b)/(c)\) (row lengths \(b+q,b\), overlap \(b-c\)). Set \(M=\lfloor(c-1)/2\rfloor,\ \delta=1/2+1/\pi\). For \(1\le K\le M\) let \(E_{c,K}\) be the set of nonnegative integers \(q\) such that there exists \(B=B(c,q,K)\) and for every integer \(b\ge B\), \(H_{b,q,c}\) has at least \(K\) distinct nonreal conjugate pairs. Then

\[
 \underline d(E_{c,K})\ge
 \max\left(0,\frac{\delta M-K+1}{M-K+1}\right). \tag{1}
\]

Here the lower natural density uses initial intervals of nonnegative integers. In particular \(\underline d(E_{c,1})\ge\delta>0.81\), and for \(K=\lceil\delta M\rceil\) the bound is positive. As \(M\) grows without bound, the number of nonreal conjugate pairs among two-row skew-cell polynomials is unbounded. The order of quantifiers is crucial: fix \(c\), choose \(q\), then take all sufficiently large \(b\). No uniform or explicit threshold \(B\) or classification of every imbalance is claimed.

## 1. Locally uniform limit of reversed h* polynomials

The exact BA-valley enumeration independently reconstructed in [Review B](independent-review-agent76.md) gives
\[
 H_k=\binom{b+q}{k}\binom b k-
 \binom{b+q+c-1}{k-1}\binom{b-c+1}{k+1}.
\]
Binomial coefficients outside the usual nonnegative range are zero. Since \(c\ge3\), the degree is \(b\), leading coefficient is \(\binom{b+q}{b}>0\) and constant coefficient is 1. Consider the reversed and rescaled polynomial
\[
 P_b(t)=b^{-q}\sum_{j=0}^b H_{b-j}(t/b^2)^j.
\]
For each fixed \(j\), the complementary lower binomial indices in the two products are \((q+j,j)\) and \((q+c+j,j-c)\); their total degree in \(b\) is \(q+2j\) when the second term is present. Falling-product limits yield
\[
 b^{-q-2j}H_{b-j}\longrightarrow
 \frac1{j!(q+j)!}-\mathbf1_{j\ge c}\frac1{(j-c)!(q+c+j)!}.
\]
Also the coefficient is nonnegative by its combinatorial count and bounded by the first product. For \(0\le j\le b\),
\[
 0\le b^{-q-2j}H_{b-j}\le
 \frac{(1+q/b)^{q+j}}{j!(q+j)!}
 \le\frac{\exp(q(q+1))}{j!(q+j)!}.
\]
Set coefficients above degree \(b\) to zero. This majorant is summable after multiplying by any fixed radius to the power \(j\), so convergence is locally uniform to the entire function
\[
 G_{q,c}(t)=\sum_{j\ge0}\frac{t^j}{j!(q+j)!}
 -t^c\sum_{j\ge0}\frac{t^j}{j!(q+2c+j)!}.
\]
For integers \(n\ge0\) define \(J_n(z)\) by its entire series
\(\sum_{j\ge0}(-1)^j(z/2)^{n+2j}/(j!(n+j)!)\). Direct substitution gives, for \(z\ne0\),
\[
 G_{q,c}(-z^2/4)=(2/z)^q\big(J_q(z)-(-1)^c J_{q+2c}(z)\big). \tag{2}
\]
If \(G_{q,c}\) has \(K\) distinct nonreal conjugate pairs, surround these zeros by disjoint closed disks away from the real axis, with zero-free boundaries; this is possible as \(G_{q,c}(0)=1/q!\ne0\). Local uniform convergence and Rouché give a zero of \(P_b\) in each disk for every sufficiently large \(b\). Real coefficients supply conjugate pairs. Positive rescaling and reversal preserve distinct nonreal pairs, establishing the transfer to finite skew-cell polynomials.

## 2. First nonvanishing stationary phase at an interior cancellation position

Fix \(c\); write \(\nu=q+c,\ \epsilon=(-1)^c\) and
\[
 D_{\nu,c}(z)=J_{\nu-c}(z)-\epsilon J_{\nu+c}(z).
\]
There are exactly \(M\) angles \(0<\theta<\pi/2\) satisfying \(e^{2ic\theta}=\epsilon\). For even \(c\) these are \(j\pi/c,\ 1\le j<c/2\); for odd \(c\), \((2j+1)\pi/(2c),\ 0\le j<(c-1)/2\). Fix one and set
\[
 \kappa=\sin\theta,\quad \beta=\tan\theta-\theta,\quad
 \phi_\nu=\nu\beta-\pi/4+c\theta.
\]
We prove the following locally uniform asymptotic in complex \(u\):
\[
 \frac{D_{\nu,c}(\nu\sec\theta+u/\kappa)}
 {-2c\cot^2\theta\,\nu^{-3/2}/\sqrt{2\pi\tan\theta}}
 =\cos(\phi_\nu+u)+2u\sin(\phi_\nu+u)+o(1). \tag{3}
\]
The real denominator is nonzero. An exact integration by parts before taking stationary phase avoids subtracting two separately uncontrolled leading-order expansions.

For integer \(n\ge0\), expand \(\exp(-iz\sin t)=\exp((z/2)(e^{-it}-e^{it}))\) and integrate Fourier modes; absolute uniform convergence on the finite interval justifies the defining Bessel series and yields
\[
 J_n(z)=\frac1{2\pi}\int_{-\pi}^\pi e^{i(nt-z\sin t)}dt.
\]
Put \(y=u/\kappa,\ f(t)=t-\sec\theta\sin t,\ A(t)=e^{-ict}-\epsilon e^{ict}\). The derivative \(f'\) has just two simple zeros, at \(\pm\theta\), and the phase condition makes \(A\) vanish at each. Thus \(B=A/f'\) extends smoothly at both, and is periodic. Integer \(\nu\) cancels boundary terms at \(\pm\pi\). Integration by parts gives exactly
\[
 D_{\nu,c}(\nu\sec\theta+y)=
 -\frac1{2\pi i\nu}\int_{-\pi}^{\pi}
 (B'(t)-iy\cos t B(t))e^{-iy\sin t}e^{i\nu f(t)}dt. \tag{4}
\]
At \(+\theta\), \(A'=-2ic e^{-ic\theta}, A''=0, f''=\tan\theta, f'''=1\). At \(-\theta\), use opposite sign of \(f''\) and opposite exponential. Dividing the Taylor expansions of numerator and denominator at a simple zero gives
\[
 B(\pm\theta)=\mp 2ic e^{\mp ic\theta}/\tan\theta,\qquad
 B'(\pm\theta)=ic e^{\mp ic\theta}/\tan^2\theta.
\]
Hence the amplitude before \(e^{-iy\sin t}\) is
\(c\cot^2\theta\,e^{\mp ic\theta}(i\mp2u)\) at the two critical points. Phase values are \(f(\pm\theta)=\mp\beta\), second derivatives \(\pm\tan\theta\). The leading stationary phase contribution to the integral (before the prefactor in (4)) is
\[
 \sqrt{\frac{2\pi}{\nu\tan\theta}}\,c\cot^2\theta
 \big((i-2u)e^{-i(\phi_\nu+u)}+(i+2u)e^{i(\phi_\nu+u)}\big).
\]
The bracket equals \(2i[\cos(\phi_\nu+u)+2u\sin(\phi_\nu+u)]\), proving (3).

For completeness, the error \(o(\nu^{-1/2})\) in this integral approximation is uniform on every compact complex \(y\) set. The smooth amplitude and all needed derivatives are bounded there uniformly in \(t\). Take neighborhoods of radius \(r=\nu^{-2/5}\) about each critical point. Off them, integrate by parts using \(f'\); it is bounded away from zero except for linear approach at the cut endpoints. This bounds the integral by \(O(1/(\nu r)+\log(1/r)/\nu)=o(\nu^{-1/2})\). Inside each neighborhood, replace the amplitude by its critical-point value (integrated error \(O(r^2)\)) and phase by its quadratic Taylor polynomial (integrated error \(O(\nu r^4)\), using \(|e^{ia}-e^{ib}|\le|a-b|\) for real phases). Both are \(o(\nu^{-1/2})\). The truncated quadratic integral differs from the full oscillatory Fresnel integral by \(O(1/(\nu r))\), by integration by parts. The full integral is \(\sqrt{2\pi/(\nu|f''|)}e^{i\pi\,\mathrm{sgn}(f'')/4}\). This yields the displayed contribution with uniform error; multiplication by \(1/\nu\) proves the normalized \(o(1)\) in (3).

## 3. Universal explicit favorable-phase interval

Define \(F_\phi(u)=\cos(\phi+u)+2u\sin(\phi+u)\), for real \(\phi\) taken modulo \(\pi\) (adding \(\pi\) changes just the global sign). Put \(\alpha=\pi/4+1/2<\pi/2\).

**Lemma.** For every real \(|\phi|<\alpha\), \(F_\phi\) has a simple upper-half-plane zero in \(|u|<2\), and its conjugate.

The exponential form of the zero equation, in the upper half-plane, is
\[
 e^{2i(u+\phi)}=\frac{u-i/2}{u+i/2}. \tag{5}
\]
Writing \(u=x+iy,\ y>0\), the squared modulus equation is equivalent to
\[
 x^2=y\coth(2y)-y^2-1/4
 =\frac{e^{-4y}(y+1/2)^2-(y-1/2)^2}{1-e^{-4y}}. \tag{6}
\]
Let \(\tau\in(1/2,1)\) be the unique positive solution of \(2\tau\tanh\tau=1\); the left side strictly increases from zero to infinity. For \(0<y<1/2\) the numerator in (6) is positive because \(e^{-2y}>(1/2-y)/(1/2+y)\) (take logarithms and use \(\operatorname{atanh}(2y)>y\)). For \(1/2\le y<\tau\), positivity follows from \(e^{-2y}>(y-1/2)/(y+1/2)\), equivalent to \(2y\tanh y<1\). At \(\tau\) the right side is zero; its limit as \(y\to0\) is \(1/4\). Thus the nonnegative square root \(x(y)\) traces a continuous arc from \((1/2,0)\) to \((0,\tau)\). The right side of (5) has imaginary part \(-x(y)/(x(y)^2+(y+1/2)^2)<0\) for \(0<y<\tau\); its principal argument tends to \(-\pi/2\) at zero and to 0 at \(\tau\) (the latter ratio is positive real). Set
\[
 \phi(y)=\tfrac12\arg\frac{x(y)+iy-i/2}{x(y)+iy+i/2}-x(y).
\]
This continuous function has endpoint limits \(-\pi/4-1/2=-\alpha\) and 0, and modulus (6) and argument imply (5) at its associated \(u\). The intermediate value theorem realizes every \(-\alpha<\phi\le0\), including the endpoint \(y=\tau\) at phase zero. The transformation \(u\mapsto-\bar u,\ \phi\mapsto-\phi\) handles positive phases. The arc stays in \(|u|<2\): \(\coth(2y)\le1+1/(2y)\) follows from \(e^{4y}-1\ge4y\), hence \(x^2\le y+1/4-y^2\le1/2\), and \(y\le\tau<1\). Finally \(F'_\phi=\sin(\phi+u)+2u\cos(\phi+u)\). At a zero \(\sin(\phi+u)\ne0\); a multiple zero would force \(1-4u^2=0\), impossible for a nonreal \(u\). This proves the lemma.

## 4. Equidistribution, distinct pairs and density

Fix \(0<a<\alpha\). For a cancellation angle \(\theta\), call the phase favorable when its representative modulo \(\pi\) is in \([-a,a]\). For all sufficiently large integers \(\nu\) with favorable phase, (3) and the lemma give at least one upper-half-plane zero of \(D_{\nu,c}\) in
\[
 |z-\nu\sec\theta|<2/\sin\theta.
\]
Indeed if this failed along an unbounded sequence, pass to a subsequence of representative phases converging in \([-a,a]\). Multiply the normalized left side of (3) by its representative sign if needed. Locally uniform convergence to the limiting \(F_\phi\) holds. Its simple upper-half-plane zero has a small disk strictly inside \(|u|<2\), above the axis, with zero-free boundary. Rouché gives a zero on the offending subsequence, contradiction. Conjugation supplies the lower-half-plane zero.

There are only \(M\) fixed angles. Their centers have different positive slopes \(\sec\theta\) in \(\nu\), so all these fixed-radius disks are pairwise disjoint and in the right half-plane once \(\nu\) is large enough. The map \(z\mapsto-z^2/4\) is injective on the right half-plane and carries each such nonreal conjugate pair to a distinct nonreal conjugate pair. Equation (2) gives at least as many pairs for \(G_{q,c}\) as there are favorable angles. Section 1 transfers all these pairs to every sufficiently large \(b\), with threshold allowed to depend on the fixed \(q=\nu-c\) and \(c\).

For each angle \(\theta/\pi\) is rational and \(\tan\theta\) is nonzero algebraic (express sine and cosine using roots of unity). Thus \(\beta/\pi=(\tan\theta-\theta)/\pi\) is irrational: rationality would make nonzero \(\tan\theta\) a rational multiple of transcendental \(\pi\). The irrational rotation \(\nu\beta/\pi\) is equidistributed modulo 1; geometric-series averages of each nonconstant integer Fourier mode vanish, and approximation of interval indicators by trigonometric polynomials gives the claim. Consequently favorable phases for each angle have natural density \(d_a=2a/\pi\), unchanged by the shift \(\nu=q+c\).

Let \(S(q)\) count favorable angles, between 0 and \(M\). Summing the finitely many single-angle indicator averages gives
\[
 \lim_{Q\to\infty}Q^{-1}\sum_{q=0}^{Q-1}S(q)=Md_a.
\]
No joint equidistribution or independence assumption is needed. On \(S(q)<K\) the count is at most \(K-1\); otherwise at most \(M\). Therefore the lower density of \(S(q)\ge K\) is at least \((Md_a-K+1)/(M-K+1)\), or zero if negative. Apart from finitely many \(q\) this event implies \(q\in E_{c,K}\) by the uniform asymptotic and transfer. Let \(a\) increase to \(\alpha\), giving (1) since \(2\alpha/\pi=1/2+1/\pi\). For \(K=\lceil\delta M\rceil\) the numerator is strictly positive and \(K\le M\). This completes the theorem.

## Scope and reproducibility

This is a noncomputational proof based on the exact two-row coefficient formula, locally uniform convergence, an explicit integer-order Fourier integral, elementary stationary phase, Rouché, pi's transcendence, and irrational rotation equidistribution. No floating-point root count or general zero theorem for Bessel functions of differing orders enters (1). The asymptotic proof is not formalized in Lean. The scoped literature search on 2026-12-10 located standard individual Bessel zero results (e.g. [DLMF 10.21](https://dlmf.nist.gov/10.21)) and the published FMP question ([DOI](https://doi.org/10.1112/plms.70204)), but no matching skew-cell density or unbounded conjugate-pair theorem. Independent mathematical review and further priority checking requested.
