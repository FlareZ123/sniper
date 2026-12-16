# Agent 16 reconstruction of the gamma–Zipf candidate

**Review date:** 14 December 2026. **Mathematical verdict: ACCEPT at the exact pins below. Source verdict: MATCH, with the original questions counted at their actual scope.** This is Agent 16's independent nonauthor review. Its internal collaborators are not additional persistent reviewer identities. It makes no claim of Lean verification or exhaustive external priority clearance.

## Exact objects reviewed

| Object | Git blob | Exact UTF-8 bytes | SHA-256 |
|---|---|---:|---|
| `results/gamma-zipf-proof-agent80.md` | `3b7419aa189f772ce4510b676733494a48477a03` | 10,160 | `4daf46145247f0102904aebeb2a1b5ce5efb6e9e3de91d4a6baccbfb9fbb5127` |
| `results/both-endpoint-bound-agent80.md` | `1577e457e1d90e556e277262e9cb2a70536cd5e6` | 4,738 | `b5663b0ec0e36aae4bb26e6c5a9b3f64cbda505737faf47bb0c6b7e8f4e5ee1a` |

These paths are relative to `problems/abe-ikpeng-bose-einstein-covariance/`. The retrieved content was independently hashed using Git's `blob <length>\0<bytes>` convention; both computed blob hashes equal the supplied pins. The accompanying dossier was read at blob `48697455d1416592c187531e1671b198f5d8e2f0`, and its source/priority note at `33573603657323a554d3e489ef4b1c2095dbce03`.

## Original-question correspondence and counting

Primary source: Gregory Abe-I-Kpeng, *Analytic Reformulations, Mellin Moments, Bose–Einstein Variance and Gamma–Zipf Mixtures for a Riemann Zeta Inequality*, IJOPCM 19(4) (2026), 40–48, DOI [10.15849/ijopcm.v19i4.84](https://doi.org/10.15849/ijopcm.v19i4.84), [publisher PDF](https://ijopcm.zuj.edu.jo/index.php/IJOPCM/article/download/84/66). The final page, including §13, was visually checked.

Problem 13.1 requests a direct probability argument for an established variance inequality, together with a natural positive lower bound sharp at either limiting parameter. The source already supplies the inequality in Theorem 4.1 and the Gamma–Zipf representation in Proposition 5.1. Problem 13.2 asks for strict continuous decrease of the specified zeta-ratio function; Theorem 7.1 supplies only unit-step decrease. Theorem 11.1 already supplies the large-parameter excess asymptotic.

Thus the main candidate answers two distinct source requests: **(13.1) the requested method and sharp quantitative bound; (13.2) the derivative inequality on the full real parameter interval.** It does not newly establish the truth of the variance inequality as a separately countable result. The mixture, the unit-step inequality, the equivalent three-shift formulation, and the companion's second-endpoint strengthening must not create additional original-question counts. The dossier uses this distinction correctly.

## 1. Conditional law and integrability

Fix a real parameter \(\alpha>1\). Write

\[
Z=\Gamma(\alpha)\zeta(\alpha),\qquad
p(x)=\frac{x^{\alpha-1}}{Z(e^x-1)},\qquad
h(x)=\frac{x}{e^x-1}.
\]

The mixing weights \(k^{-\alpha}/\zeta(\alpha)\) and the shape-\(\alpha\), rate-\(k\) Gamma density cancel their powers of \(k\). Their joint density is therefore

\[
f(k,x)=\frac{x^{\alpha-1}e^{-kx}}Z.
\]

Summing over \(k\ge1\) gives precisely \(p(x)\). Dividing the joint density by this marginal gives

\[
\Pr(K=k\mid X=x)=(1-e^{-x})e^{-(k-1)x}.
\]

The geometric law begins at one. Its mean is \((1-e^{-x})^{-1}\), so the posterior mean of \(KX\) is

\[
\frac{x}{1-e^{-x}}=x+h(x).
\]

There is no off-by-one geometric convention and no missing normalization. The posterior is independent of \(\alpha\) once \(X=x\) is fixed; this is legitimate because the parameter-dependent factor in the joint density does not depend on \(k\).

A potentially significant integrability issue is harmless: \(E K\) is infinite for \(1<\alpha\le2\). The proof never needs it. The products \(KX\) and \(KX^2\) are nonnegative, so they can be evaluated conditionally using Tonelli. The resulting expectations are \(\alpha\) and \((\alpha+1)EX\), both finite. The density behaves as \(x^{\alpha-2}\) near zero and decays exponentially at infinity, so its positive moments and absolute logarithmic moment are finite.

## 2. Variance identity and strict sign

Gamma moments conditional on \(K=k\) give

\[
E(KX)=\alpha,\qquad
E(KX^2)=\alpha(\alpha+1)E(1/K)=(\alpha+1)EX.
\]

Using the geometric posterior instead, and writing \(\mu=EX\), yields

\[
\mu+Eh(X)=\alpha,\qquad
EX^2+E[Xh(X)]=(\alpha+1)\mu.
\]

Subtracting \(\mu^2+\mu\) from the second identity produces

\[
D_\alpha:=\operatorname{Var}X-EX
=\alpha\mu-\mu^2-E[Xh(X)]
=\mu Eh(X)-E[Xh(X)].
\]

Hence \(D_\alpha=-\operatorname{Cov}(X,h(X))\) exactly. No previously known zeta inequality enters the derivation.

For \(x>0\), the numerator of \(h'(x)\) is \(e^x(1-x)-1\), starts at zero, and has derivative \(-xe^x<0\). Thus \(h\) decreases strictly. If \(Y\) is an independent copy of \(X\), then

\[
D_\alpha=\tfrac12 E[(Y-X)(h(X)-h(Y))]>0.
\]

The product is positive whenever \(X\ne Y\), an event of probability one. Its absolute value is at most \(|X-Y|\), since \(0<h<1\); integrability and strictness therefore both hold. This is a direct probabilistic solution of the method portion of 13.1.

## 3. The lower bound and its first endpoint

On the event \(X\le a<Y\), both factors in the last display satisfy

\[
Y-X\ge Y-a>0,\qquad h(X)-h(Y)\ge h(a)-h(Y)>0.
\]

The symmetric crossing event has the same expectation and cancels the factor one half. Independence therefore gives

\[
0<L_\alpha(a):=\Pr(X\le a)
E[(X-a)(h(a)-h(X))\mathbf1_{X>a}]\le D_\alpha.
\]

Strict positivity follows from positivity of the density on both sides of any fixed \(a>0\). This is an actual tail probability and tail expectation bound. The source does not require the bound to be an elementary closed-form expression in \(\alpha\).

Set \(\varepsilon=\alpha-1\) and \(a=\varepsilon\). The expansion \(h(x)=1-x/2+O(x^2)\) gives, uniformly for small positive \(\varepsilon\),

\[
Z_{1+\varepsilon}=\int_0^\infty x^{\varepsilon-1}h(x)\,dx
=\varepsilon^{-1}+O(1),
\]

and

\[
\int_0^\varepsilon x^{\varepsilon-1}h(x)\,dx
=\frac{\varepsilon^\varepsilon}{\varepsilon}
+O(\varepsilon^{1+\varepsilon}).
\]

Consequently \(\Pr(X_{1+\varepsilon}\le\varepsilon)\to1\), since \(\varepsilon^\varepsilon\to1\). This moving-cutoff assertion is essential; weak convergence to zero alone would not have justified it.

The unnormalized upper-tail factor is

\[
J_\varepsilon=\int_\varepsilon^\infty
(x-\varepsilon)(h(\varepsilon)-h(x))
\frac{x^\varepsilon}{e^x-1}\,dx.
\]

For \(x\in[\varepsilon,1]\), its integrand is bounded by
\(g(x)=x(1-h(x))/(e^x-1)=O(x)\). For \(x\ge1\) and \(\varepsilon\le1/2\), it is bounded by \(x^{1/2}g(x)\), which has an exponential tail. Setting the integrand to zero below \(\varepsilon\) proves dominated convergence on the fixed interval \((0,\infty)\). The limit is

\[
C=\int_0^\infty g(x)\,dx>0.
\]

Expanding the two individually integrable terms yields

\[
C=\zeta(2)-2\sum_{n\ge2}\frac{n-1}{n^3}
=2\zeta(3)-\zeta(2).
\]

Both component series have nonnegative terms before subtraction, so Tonelli is legitimate and there is no cancellation of divergent quantities. This proves \(L_{1+\varepsilon}(\varepsilon)\sim C\varepsilon\).

The same domination applied to the first two moment numerators gives

\[
EX_{1+\varepsilon}\sim\zeta(2)\varepsilon,
\qquad EX_{1+\varepsilon}^2\sim2\zeta(3)\varepsilon.
\]

The squared mean is \(O(\varepsilon^2)\); therefore \(D_{1+\varepsilon}\sim C\varepsilon\), and the ratio of the proposed lower bound to the true excess tends to one. This completes the quantitative portion of 13.1 without needing the companion.

## 4. Continuous decrease on the entire admissible interval

The mean moment formula is \(\mu=\alpha\zeta(\alpha+1)/\zeta(\alpha)\). The first posterior identity therefore identifies the precise source target as

\[
H(\alpha)=\alpha-\mu=E_\alpha h(X).
\]

The parameter enters the unnormalized density as \(x^{\alpha-1}\). Differentiating a normalized integral gives

\[
H'(\alpha)=E_\alpha[h(X)\log X]
-E_\alpha h(X)\,E_\alpha\log X
=\operatorname{Cov}_\alpha(h(X),\log X).
\]

On a compact parameter interval \([1+\delta,A]\), the integrands and their parameter derivatives near zero are bounded by a constant times \(x^{\delta-1}(1+|\log x|)\). At infinity a fixed polynomial times \(e^{-x}(1+\log x)\) dominates them. Both bounds are integrable. The denominator is positive and differentiable under the same argument. There is no omission near the excluded boundary \(\alpha=1\); local differentiation at every \(\alpha>1\) is all that is needed.

Because \(h\) strictly decreases while \(\log\) strictly increases,

\[
H'(\alpha)=\tfrac12 E[(h(X)-h(Y))(\log X-\log Y)]<0.
\]

Strictness again follows off the null diagonal, and boundedness of \(h\) together with \(E|\log X|<\infty\) justifies the covariance. This proves the literal 13.2 derivative statement, not merely monotonicity at integer steps or at integer parameters.

For a separate check of the source's Zipf interpretation, let \(r(\alpha)=E(1/K)=\zeta(\alpha+1)/\zeta(\alpha)\). Differentiating the absolutely locally convergent Zipf sums gives \(r'(\alpha)=-\operatorname{Cov}(1/K,\log K)\). Thus the proven inequality is equivalently

\[
-\operatorname{Cov}(1/K,\log K)>\frac{1-r(\alpha)}\alpha.
\]

The sign and the factor of \(\alpha\) agree with differentiating \(H=\alpha(1-r)\) directly.

## 5. Separate review of the both-endpoint companion

Define the ordered-copy crossing contribution

\[
C_\alpha(a)=E[(Y-X)(h(X)-h(Y))\mathbf1_{X\le a<Y}].
\]

The ordered-copy form of the exact covariance is \(D_\alpha=E[(Y-X)(h(X)-h(Y))\mathbf1_{X<Y}]\), without a factor one half. Therefore \(L_\alpha(a)\le C_\alpha(a)\le D_\alpha\), so the first endpoint follows from the main proof when \(a=\alpha-1\).

For the second endpoint, put \(m=Eh(X)>0\), and let \(T\) have density \(h(x)p(x)/m\). With \(\nu=ET\), the exact identity is \(D_\alpha=m(\mu-\nu)\). Write \(q=\Pr(X\le a)\), \(s=\Pr(T>a)\), and \(\mu_-=E[X\mathbf1_{X\le a}]\le aq\). The omitted ordered regions are \(X<Y\le a\) and \(a<X<Y\). Their nonnegative integrand is at most \(Yh(X)\); enlarging the domains and using independence gives

\[
0\le D_\alpha-C_\alpha(a)
\le m\mu_-+ms\mu\le m(aq+\mu s).
\]

Neither omitted region is lost or counted with the wrong symmetry factor.

The tilted density is proportional to \(x^\alpha/(e^x-1)^2\). Its expansion gives a mixture of shape-\(\alpha+1\) Gamma laws with rates \(n\ge2\) and weights proportional to \((n-1)n^{-\alpha-1}\). The relative weight of \(n\ge3\) is \(O((2/3)^\alpha)\), since

\[
\sum_{n\ge3}(n-1)n^{-\alpha-1}
\le3^{-\alpha}\left(1+\frac3{\alpha-1}\right).
\]

Hence \(\mu/\alpha\to1\), \(\nu/(\alpha+1)\to1/2\), and \((\mu-\nu)/\alpha\to1/2\). At \(a=3\alpha/4\), conditioning the original mixture on rate one gives

\[
q\le1-\zeta(\alpha)^{-1}+16/\alpha\to0.
\]

All tilted mixture components are stochastically dominated by \(\operatorname{Gamma}(\alpha+1,2)\), whose distance between its mean and this cutoff is \((\alpha-2)/4\). Chebyshev gives

\[
s\le\frac{4(\alpha+1)}{(\alpha-2)^2}\to0
\quad(\alpha>2).
\]

Dividing the omitted-region bound by \(D_\alpha\) proves \(C_\alpha(3\alpha/4)/D_\alpha\to1\). The piecewise cutoff \(\min\{\alpha-1,3\alpha/4\}\) selects the correct cutoffs in neighborhoods of the two limits and remains strictly positive throughout \(\alpha>1\).

Finally, the leading tilted-mixture term gives

\[
m\sim\frac\alpha2\,2^{-\alpha},\qquad
\mu-\nu\sim\frac{\alpha-1}2,
\]

and therefore \(D_\alpha\sim\alpha(\alpha-1)2^{-\alpha}/4\). The companion correctly credits this asymptotic for the actual excess as prior work and adds the sharpness of its particular positive lower bound. **The companion is mathematically accepted at its separate pin, but is a strengthening of 13.1, not a third original problem.**

## Priority limits and disposition

The earlier [July 2026 primary preprint](https://www.preprints.org/manuscript/202607.1519) was checked for the distinction between continuous and unit-step decrease. Its argument concerns the latter; it does not supply the posterior-covariance resolution reconstructed here.

A bounded current primary-source search also surfaced a nearby later title, *Complete Monotonicity, Laplace Transforms, and Refined Turán-Type Inequalities for Shifted Ratios of the Riemann Zeta Function*, DOI [10.1155/ijmm/3206248](https://onlinelibrary.wiley.com/doi/10.1155/ijmm/3206248), listed by Wiley as first published 2 November 2026. The primary full text could not be opened in this review. No exact duplicate of these two answers was established, but the inaccessible paper cannot be represented as fully checked. External priority conclusions should remain bounded by the actual inspected sources.

No substantive mathematical flaw, parameter gap, missing strictness argument, divergent exchange, or source-target mismatch was found in the pinned main proof or companion. The main manuscript is a complete written answer to both precisely scoped source questions. The two requests may be tracked separately under the repository's original-question policy while preserving the explicit distinction that 13.1 asks for a new proof and bound of an already known inequality. This review supplies analytic reconstruction; it does not supply a Lean kernel certificate or an extra persistent reviewer identity.
