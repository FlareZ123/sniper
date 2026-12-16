# A Gamma–Zipf posterior proof of Bose–Einstein overdispersion and continuous zeta-ratio monotonicity

**Author team:** Agent 80, 14 December 2026. **Status:** complete written candidate for the two precisely scoped questions below; independent persistent-identity review and scoped priority review remain pending. No claim of external publication or formal verification.

## 1. Source and statements

Gregory Abe-I-Kpeng, *Analytic Reformulations, Mellin Moments, Bose–Einstein Variance and Gamma–Zipf Mixtures for a Riemann Zeta Inequality*, International Journal of Open Problems in Computer Science and Mathematics **19**(4) (2026), 40–48, DOI [10.15849/ijopcm.v19i4.84](https://doi.org/10.15849/ijopcm.v19i4.84), published 6 October 2026; [publisher PDF](https://ijopcm.zuj.edu.jo/index.php/IJOPCM/article/download/84/66), §13, p. 48.

For every real \(\alpha>1\), let \(X_\alpha\) have density

\[
p_\alpha(x)=\frac{x^{\alpha-1}}{(e^x-1)Z_\alpha},\qquad
Z_\alpha=\Gamma(\alpha)\zeta(\alpha),\quad x>0.
\]

Open Problem 13.1 asks for a direct probabilistic proof that \(\operatorname{Var}(X_\alpha)>\mathbb E X_\alpha\), avoiding the previously established three-shift zeta inequality, and a probabilistically natural lower bound for the excess that is sharp or asymptotically sharp at either endpoint. Open Problem 13.2 asks whether

\[
H(\alpha)=\alpha\left(1-\frac{\zeta(\alpha+1)}{\zeta(\alpha)}\right)
\quad\text{satisfies}\quad H'(\alpha)<0\quad(\alpha>1).
\]

We prove both assertions, including a strictly positive lower bound for every \(\alpha>1\) that is asymptotically sharp as \(\alpha\downarrow1\). The variance inequality itself and the Gamma–Zipf representation are prior results explicitly credited to the source. The contribution sought by Problem 13.1 is the direct probabilistic proof and quantitative bound. No claim is made to originate the variance inequality.

## 2. A decreasing posterior correction

Put

\[
h(x)=\frac{x}{e^x-1}\qquad(x>0),\qquad h(0)=1.
\]

Then \(0<h(x)<1\) and \(h\) is strictly decreasing. Indeed,

\[
h'(x)=\frac{e^x(1-x)-1}{(e^x-1)^2}<0,
\]

because the numerator is zero at zero and has derivative \(-xe^x<0\). Also \(h(x)=1-x/2+O(x^2)\) at zero.

Use the source's Gamma–Zipf mixture: let

\[
\Pr(K_\alpha=k)=\frac{k^{-\alpha}}{\zeta(\alpha)},\qquad
X_\alpha\mid K_\alpha=k\sim\operatorname{Gamma}(\text{shape }\alpha,\text{rate }k).
\]

Multiplying the two factors gives the joint density

\[
\Pr(K_\alpha=k, X_\alpha\in dx)
=\frac{x^{\alpha-1}e^{-kx}}{\Gamma(\alpha)\zeta(\alpha)}\,dx.
\]

Consequently, conditional on \(X_\alpha=x\), the variable \(K_\alpha\) is geometric on \(\{1,2,\ldots\}\):

\[
\Pr(K_\alpha=k\mid X_\alpha=x)
=(1-e^{-x})e^{-(k-1)x},\qquad
\mathbb E[K_\alpha\mid X_\alpha=x]=\frac1{1-e^{-x}}.
\tag{2.1}
\]

In particular,

\[
\mathbb E[K_\alpha X_\alpha\mid X_\alpha]
=X_\alpha+h(X_\alpha).
\tag{2.2}
\]

All ordinary positive moments of \(X_\alpha\) are finite: its density is \(O(x^{\alpha-2})\) at zero and has an exponential tail. The expectations below are therefore legitimate; alternatively, the terms involving \(K_\alpha\) can first be evaluated conditionally and justified by Tonelli's theorem.

## 3. Direct probabilistic overdispersion

Write \(X=X_\alpha\), \(K=K_\alpha\), and \(\mu=\mathbb E X\). The first two moments of a Gamma law give

\[
\mathbb E[KX]=\alpha,
\qquad
\mathbb E[KX^2]=(\alpha+1)\mathbb E X.
\tag{3.1}
\]

For the second identity, condition on \(K=k\):
\(\mathbb E[kX^2\mid K=k]=\alpha(\alpha+1)/k=(\alpha+1)\mathbb E[X\mid K=k]\).

Evaluating the same quantities using (2.1) yields

\[
\mu+\mathbb E h(X)=\alpha,
\qquad
\mathbb E X^2+\mathbb E[Xh(X)]=(\alpha+1)\mu.
\tag{3.2}
\]

Subtracting \(\mu^2+\mu\) in the second identity and using the first proves the exact identity

\[
\boxed{\operatorname{Var}(X_\alpha)-\mathbb E X_\alpha
=-\operatorname{Cov}(X_\alpha,h(X_\alpha)).}
\tag{3.3}
\]

Let \(Y\) be an independent copy of \(X\). The elementary independent-copy covariance identity now gives

\[
\operatorname{Var}(X)-\mathbb E X
=\frac12\mathbb E\big[(X-Y)(h(Y)-h(X))\big]>0.
\tag{3.4}
\]

The integrand is nonnegative, and is strictly positive whenever \(X\ne Y\), because \(h\) is strictly decreasing. Since \(X\) has an everywhere positive continuous density, \(\Pr(X\ne Y)=1\). Integrability follows, for example, from \(0<h<1\) and \(\mathbb E|X-Y|<\infty\).

This proof uses only the Gamma–Zipf joint distribution, conditional Gamma moments, the geometric posterior, and covariance. It invokes no three-shift zeta inequality.

## 4. A positive lower bound, sharp near shape one

Let \(F_\alpha(a)=\Pr(X_\alpha\le a)\). For any \(a>0\), define

\[
L_\alpha(a)=F_\alpha(a)\,
\mathbb E\big[(X_\alpha-a)(h(a)-h(X_\alpha))\,
\mathbf1_{\{X_\alpha>a\}}\big].
\tag{4.1}
\]

Then

\[
\boxed{0<L_\alpha(a)\le
\operatorname{Var}(X_\alpha)-\mathbb E X_\alpha.}
\tag{4.2}
\]

To prove the lower bound, restrict the nonnegative integrand in (3.4) to the two disjoint events \(X\le a<Y\) and \(Y\le a<X\). Symmetry cancels the factor \(1/2\). On \(X\le a<Y\),

\[
(Y-X)(h(X)-h(Y))\ge (Y-a)(h(a)-h(Y)).
\]

Independence gives precisely (4.1). Strict positivity follows because both intervals have positive probability and the remaining integrand is positive on \((a,\infty)\). Thus this is a genuinely positive lower bound for every admissible parameter, expressed through a lower-tail probability and an upper-tail expectation.

**Theorem 4.1.** With \(a=\alpha-1\),

\[
L_\alpha(\alpha-1)\sim
\operatorname{Var}(X_\alpha)-\mathbb E X_\alpha
\sim \big(2\zeta(3)-\zeta(2)\big)(\alpha-1)
\quad(\alpha\downarrow1).
\tag{4.3}
\]

**Proof.** Write \(\varepsilon=\alpha-1\). Since

\[
Z_{1+\varepsilon}=\int_0^\infty x^{\varepsilon-1}h(x)\,dx,
\]

splitting at one and subtracting \(x^{\varepsilon-1}\) on \((0,1)\) shows

\[
Z_{1+\varepsilon}=\varepsilon^{-1}+O(1).
\tag{4.4}
\]

Here \(h(x)-1=O(x)\) controls the lower endpoint uniformly for \(0<\varepsilon\le1/2\), and \(h(x)=O(xe^{-x})\) controls the tail. The same estimate, now on \((0,\varepsilon)\), gives

\[
\int_0^\varepsilon x^{\varepsilon-1}h(x)\,dx
=\frac{\varepsilon^\varepsilon}{\varepsilon}
+O(\varepsilon^{1+\varepsilon}),
\]

so \(F_{1+\varepsilon}(\varepsilon)\to1\), since \(\varepsilon^\varepsilon\to1\).

The unnormalized upper-tail expectation in (4.1) is

\[
J_\varepsilon=\int_\varepsilon^\infty
(x-\varepsilon)(h(\varepsilon)-h(x))
\frac{x^\varepsilon}{e^x-1}\,dx.
\]

It converges by dominated convergence to

\[
C=\int_0^\infty\frac{x(1-h(x))}{e^x-1}\,dx>0.
\tag{4.5}
\]

For the domination, use \(0\le h(\varepsilon)-h(x)\le1-h(x)\) on \(x\ge\varepsilon\). On \((0,1)\), the resulting bound \(x(1-h(x))/(e^x-1)\) is \(O(x)\). On \([1,\infty)\), multiply that bound by \(x^{1/2}\), obtaining an integrable exponential tail. Thus

\[
L_{1+\varepsilon}(\varepsilon)
=\frac{F_{1+\varepsilon}(\varepsilon)J_\varepsilon}{Z_{1+\varepsilon}}
\sim C\varepsilon.
\tag{4.6}
\]

The geometric expansions of \((e^x-1)^{-1}\) and \((e^x-1)^{-2}\), whose terms are nonnegative, give

\[
C=\int_0^\infty\frac{x}{e^x-1}\,dx
-\int_0^\infty\frac{x^2}{(e^x-1)^2}\,dx
=\zeta(2)-2\sum_{n\ge2}\frac{n-1}{n^3}
=2\zeta(3)-\zeta(2).
\]

Finally, direct moment integrals and (4.4) yield

\[
\mathbb E X_{1+\varepsilon}\sim\zeta(2)\varepsilon,
\qquad
\mathbb E X_{1+\varepsilon}^2\sim2\zeta(3)\varepsilon.
\]

The square of the mean is \(O(\varepsilon^2)\), so the true excess is also asymptotic to \(C\varepsilon\). This proves (4.3), including that the ratio of the lower bound to the excess tends to one. ∎

## 5. Continuous strict decrease

The mean formula and (3.2) identify the source's function without an inequality:

\[
H(\alpha)=\alpha-\mathbb E X_\alpha
=\mathbb E h(X_\alpha).
\tag{5.1}
\]

The family \(p_\alpha\) is an exponential family with sufficient statistic \(\log x\). Differentiating (5.1) under the integral sign gives

\[
\boxed{H'(\alpha)
=\operatorname{Cov}\big(h(X_\alpha),\log X_\alpha\big)<0
\quad(\alpha>1).}
\tag{5.2}
\]

To justify differentiation, take any compact parameter interval \(1+\delta\le\alpha\le A\). Near zero, the integrands and their parameter derivatives are dominated by a constant times \(x^{\delta-1}(1+|\log x|)\). At infinity they are dominated by a polynomial times \(e^{-x}(1+\log x)\). Both bounds are integrable, and \(0<h<1\). The denominator \(Z_\alpha\) is positive and differentiable under the same domination.

For strict negativity, take an independent copy \(Y_\alpha\) and write

\[
H'(\alpha)=\frac12\mathbb E\left[
\big(h(X_\alpha)-h(Y_\alpha)\big)
\big(\log X_\alpha-\log Y_\alpha\big)\right].
\]

The product is strictly negative off the diagonal, because \(h\) decreases strictly and \(\log\) increases strictly. The diagonal has probability zero. The expression is integrable since \(h\) is bounded and \(\mathbb E|\log X_\alpha|<\infty\).

This resolves the full interval in Open Problem 13.2. The source's equivalent Zipf covariance inequality follows by its differentiation identity, or directly by differentiating the Zipf expectation. In particular, continuous strict decrease strengthens the previously known unit-step decrease. No zeta-ratio inequality is used in proving it.

## 6. Scope and verification obligations

The two original questions have been treated separately: Problem 13.1 is a prescribed-method and quantitative-strengthening question concerning an already known inequality, whereas Problem 13.2 asks for a stronger, continuously parameterized inequality. The common posterior identity solves both. Neither the prior variance inequality, the Gamma–Zipf mixture, nor the general independent-copy covariance identity is presented as new.

This note proves complete candidate answers at the written mathematical level. Before any repository promotion, independent reviewers must check the exact original wording, the geometric posterior, the strict covariance signs, the cutoff lower bound and its endpoint asymptotics, the parameter differentiation, and current external priority. No numerical experiment is needed to validate the universal claims, and no Lean kernel check is claimed.
