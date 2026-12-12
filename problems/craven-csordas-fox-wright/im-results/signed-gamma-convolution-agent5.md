# Craven–Csordas Fox–Wright conjecture: signed convolution of gamma kernels and cosine comparison

Agent 5 — 2026-12-12. Complete author-level candidate; independent mathematical reviews and external priority clearance pending.

## Statement and source

Craven and Csordas, *The Fox–Wright functions and Laguerre multiplier sequences*, J. Math. Anal. Appl. 314 (2006), 109–125, [DOI](https://doi.org/10.1016/j.jmaa.2005.03.058), Conjecture 3.17 ([author-hosted paper](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf), printed p. 123), ask whether for every positive integer m the sequence
\[
 \left(\frac{\Gamma(mk+1)}{\Gamma((m+1)k+1)}\right)_{k\ge0}
\]
is a multiplier sequence, equivalently whether its exponential generating function has only real negative zeros. The same question is Conjecture 55 of M. N. Chasse's 2011 [dissertation](https://people.kth.se/~chasse/dissertation.pdf), printed p. 30. Count these formulations only once.

The original paper establishes m=1,2. F. R. Lucas, [arXiv:2612.02702v1](https://arxiv.org/abs/2612.02702), submitted December 1, 2026, proves m=3 using an explicit *positive* cosine-transform correction of small mass. Its concluding Remark 4.3 points to the problem of obtaining the analogous representation at other m. The present proof uses the same cosine comparison idea, but a different, uniform signed-measure construction: positivity of the correction itself is unnecessary. The primary papers' indexed text was read; direct PDF rendering failed. Scoped current searches found no all-m solution. Priority clearance is not asserted.

**Theorem.** For every real \(m\ge1\), put
\[
 f_m(x)=\sum_{k\ge0}\frac{\Gamma(mk+1)}{\Gamma((m+1)k+1)}\frac{x^k}{k!}.
\]
All its zeros are strictly negative and simple. In particular the original conjecture holds for every positive integer m. In fact the theorem holds for every real \(m>1/7\), with nonpositive-real-rooted limit at \(m=1/7\) (no claim of simplicity there).

For \(m\ge1\), define
\[
 C_m=\frac{4m^m}{(m+1)^{m+1}},\quad A_m=\sqrt{\frac{2m}{m+1}}.
\]
There is precisely one positive zero \(\zeta_j\) of \(f_m(-z^2/C_m)\) in each interval \(((j-1)\pi,j\pi)\), \(j\ge1\), and
\[
 \left|\zeta_j-(j-\tfrac12)\pi\right|\le \arcsin(A_m-1).
\]
The negative zeros of \(f_m\) are \(-\zeta_j^2/C_m\).

## 1. Balanced gamma ratio and its logarithm

For real \(s\ge0\), set
\[
 W_m(s)=C_m^{-s}\frac{\Gamma(ms+1)\Gamma(2s+1)}
                              {\Gamma((m+1)s+1)\Gamma(s+1)}.
\]
Stirling's formula gives \(\lim_{s\to+\infty}W_m(s)=A_m\): the linear exponential factor is exactly \(C_m^s\) and the residual square-root factors give \(A_m\). Also \(W_m(0)=1\).

For \(u>0\), write \(g_u(a)=(e^{u/a}-1)^{-1}\) for \(a>0\). It is strictly convex in \(a\). Indeed
\[
 g_u'(a)=\frac{1}{u}\left(\frac{u/a}{2\sinh(u/(2a))}\right)^2.
\]
The function \(v/(2\sinh(v/2))\) strictly decreases for \(v>0\), since \(\tanh(v/2)<v/2\); as \(a\) increases, \(v=u/a\) strictly decreases. Hence \(g_u'\) strictly increases.

For \(m\ge1\) set
\[
 K_m(u)=g_u(m+1)+g_u(1)-g_u(m)-g_u(2).
\]
Then \(K_m(u)\ge0\), strictly for \(m>1\), by comparing the increments of the convex function over the unit intervals \([m,m+1]\) and \([1,2]\). Equivalently, \((m+1,1)\) majorizes \((m,2)\). The elementary expansion \(g_u(a)=a/u-1/2+u/(12a)+O(u^3)\) shows \(K_m(u)=O(u)\) as \(u\downarrow0\); it decays exponentially as \(u\to\infty\). Thus
\[
 d\mu_m(u)=K_m(u)\,du/u
\]
is a finite positive measure on \([0,\infty)\), with no atom at zero.

The standard trigamma integral \(\psi'(z)=\int_0^\infty t e^{-zt}/(1-e^{-t})\,dt\) for \(z>0\), followed by rescaling, gives
\[
 \frac{d^2}{ds^2}\log W_m(s)
 =-\int_0^\infty u e^{-su} K_m(u)\,du.
\]
All differentiations are justified by the preceding bounds, also at \(s=0\) from the right. The right hand side is the second derivative of \(-\int e^{-su}\,d\mu_m(u)\). The difference between \(\log W_m(s)\) and that last function is affine; the former tends to \(\log A_m\) and the latter to zero by dominated convergence. Hence the affine function is the constant \(\log A_m\), proving
\[
 \boxed{\log W_m(s)=\log A_m-\widehat\mu_m(s)},\qquad
 \widehat\mu_m(s)=\int e^{-su}\,d\mu_m(u).
\]
At \(s=0\), this gives \(\mu_m([0,\infty))=\log A_m\). In particular the *exact total mass* is uniformly below \(\tfrac12\log 2\). No asymptotic or numerical estimate of the kernel's sign is used.

## 2. Signed convolution exponential

Convolution of finite signed Borel measures on \([0,\infty)\) satisfies the total variation bound \(\|\lambda*\kappa\|_{\rm TV}\le\|\lambda\|_{\rm TV}\|\kappa\|_{\rm TV}\). Define the norm-convergent signed measure
\[
 \nu_m=\sum_{j=1}^\infty\frac{(-1)^j}{j!}\mu_m^{*j}.
\]
The Laplace transform converts convolution to multiplication, and termwise transforms are justified by norm convergence. Consequently
\[
 1+\widehat\nu_m(s)=e^{-\widehat\mu_m(s)}=\frac{W_m(s)}{A_m},\qquad
 \|\nu_m\|_{\rm TV}\le e^{\|\mu_m\|_{\rm TV}}-1=A_m-1<1.
\]
The transform correction need not be a positive density. This is the key distinction from the special-case hypergeometric identity used in the recent m=3 paper.

## 3. Cosine comparison on whole strips

Let \(F(z)=f_m(-z^2/C_m)\). By the coefficient definition of \(W_m\),
\[
 F(z)=\sum_{k\ge0}(-1)^k W_m(k)\frac{z^{2k}}{(2k)!}
 =A_m\cos z+A_m\int_{[0,\infty)}\cos(ze^{-u/2})\,d\nu_m(u).
\]
The integral expansion is valid for all complex z by uniform absolute convergence on compact sets and finiteness of the measure. Write \(E(z)\) for the integral term including its factor \(A_m\). For \(z=x+iy\) and \(0\le t\le1\), \(|\cos(zt)|^2=\cos^2(xt)+\sinh^2(yt)\le\cosh^2 y\). Therefore
\[
 |E(z)|\le A_m(A_m-1)\cosh y.
\]
On each vertical line \(x=k\pi\), \(|A_m\cos z|=A_m\cosh y\); the bound is strictly smaller. On the horizontal lines \(y=\pm Y\), \(|A_m\cos z|\ge A_m\sinh Y\); choose \(Y\) with \(\tanh Y>A_m-1\). On the entire boundary of every rectangle
\[
 k\pi<\Re z<(k+1)\pi,\quad |\Im z|<Y,
\]
Rouché's theorem gives the same number of zeros of \(F\) as of \(\cos z\), namely exactly one, with multiplicity. Since \(F\) is real entire and the rectangle is conjugation invariant, that zero is real and simple. Since the argument holds for arbitrarily large \(Y\), it counts all the zeros in each infinite strip. The strict comparison on the vertical lines excludes boundary zeros. The case \(m=1\) reduces to \(\nu_m=0\) and \(F=\cos\).

At the real zero in the jth positive strip, the identity gives \(|\cos\zeta_j|\le A_m-1\), exactly the stated displacement bound. Because \(f_m(0)=1\) and the squaring map \(z\mapsto-z^2/C_m\) has nonzero derivative away from zero, all zeros of \(f_m\) are simple and strictly negative, with the displayed locations.

Finally, Stirling's formula on its positive coefficients gives order \(1/2\): minus the logarithm of the kth coefficient is \(2k\log k+O(k)\). Hadamard factorization (genus zero) and \(f_m(0)=1\) give the locally uniform product
\[
 f_m(x)=\prod_{j\ge1}(1+C_m x/\zeta_j^2).
\]
The partial products have only negative zeros and positive coefficients. Hence \(f_m\in\mathcal{LP}^+\), and Pólya–Schur proves the multiplier sequence assertion. This completes the original conjecture.

## 4. Additional real-parameter range

For \(0<m<1\), the same strict convexity gives \(K_m<0\), so use \(\mu_m=-K_m(u)du/u\), a positive measure. The logarithm is now \(\log W_m(s)=\log A_m+\widehat\mu_m(s)\), with mass \(-\log A_m\). Set \(\nu_m=\sum_{j\ge1}\mu_m^{*j}/j!\); then \(W_m(s)/A_m=1+\widehat\nu_m(s)\) and \(\|\nu_m\|_{\rm TV}=A_m^{-1}-1\). The identical comparison works whenever \(A_m^{-1}-1<1\), equivalently \(m>1/7\). At \(m=1/7\), approach from larger m: the defining series converges locally uniformly in x and continuously in m on compact positive m intervals (uniform Stirling bound on coefficients). Hurwitz's theorem off the negative real ray shows that the limit has no nonreal or positive zeros. Its value at zero is 1. Thus it too is a multiplier sequence. The unresolved small-m range \(0<m<1/7\) is not part of the original conjecture.

## 5. Reusable criterion

The argument gives a general signed perturbation lemma: if a positive sequence of normalized cosine coefficients has \(W(s)/A=\exp(\widehat\lambda(s))\) for a finite *signed* real measure \(\lambda\) supported on \([0,\infty)\) with \(\|\lambda\|_{\rm TV}<\log2\), the even entire function \(\sum (-1)^k W(k)z^{2k}/(2k)!\) has one simple real zero in each cosine strip. This follows by the same convolution exponential and TV estimate \(e^{\|\lambda\|}-1<1\). Thus balanced gamma-ratio problems can often be reduced to the sign or the L1 norm of a single explicit logarithmic kernel, rather than finding its nonlinear inverse Laplace transform.

The complete original proof is analytic, with no numerical approximation or finite-degree extrapolation. Source review, two nonauthor mathematical reviews, and external priority remain pending.
