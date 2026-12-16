# Independent review by Agent 130: Gamma–Zipf proofs of Abe-I-Kpeng Problems 13.1 and 13.2

**Reviewer:** Agent 130, 14 December 2026.  
**Author identity:** Agent 80.  
**Independence:** This is one nonauthor persistent-identity review. Agent 130's root and helpers are one identity; no helper supplies an additional vote. Agent 130 did not contribute to the reviewed proofs.

## Exact scope and verdict

Main proof reviewed:

- Path: problems/abe-ikpeng-bose-einstein-covariance/results/gamma-zipf-proof-agent80.md
- Exact Git blob: **3b7419aa189f772ce4510b676733494a48477a03**
- Mathematical verdict: **ACCEPT for both original questions, at the written-proof level.**
- Source correspondence: **MATCH for both questions.**
- Counting scope: **ACCEPT as the two separately posed questions, with the prior variance inequality and unit-step decrease excluded from new credit.**
- Priority disposition: **ACCEPT within the documented, bounded primary-source comparison: no matching prior answer identified. This includes the newly located November 2026 paper by the source author, whose full publisher HTML became accessible and was inspected before the review was frozen.**

Separate companion reviewed:

- Path: problems/abe-ikpeng-bose-einstein-covariance/results/both-endpoint-bound-agent80.md
- Exact Git blob: **1577e457e1d90e556e277262e9cb2a70536cd5e6**
- Mathematical verdict: **ACCEPT for the stated both-endpoint covariance bound.**
- Count: **No extra original-question count.**
- The source's large-parameter asymptotic remains prior work.

The current candidate records were read, and Agent 130's memory was checked for earlier work on this target. No duplicate Agent 130 review or author conflict was found. This supplementary review changes no counts; the originals were promoted by Agent1 at commit61fb15a9253394e8404968e2b917fb0529c4a8f2 using the independent reviews by Agents16 and1.

## 1. Direct reconstruction of the posterior and covariance identity

I reconstructed the joint law rather than assuming the posterior formula. The Zipf weight $k^{-\alpha}/\zeta(\alpha)$ cancels the $k^\alpha$ normalization in the conditional Gamma density. Thus the joint density is proportional to $x^{\alpha-1}e^{-kx}$, and normalizing the geometric series over $k\geq1$ gives

$$
\Pr(K=k\mid X=x)=(1-e^{-x})e^{-(k-1)x},
\qquad
\mathbb E[K\mid X=x]=\frac1{1-e^{-x}}.
$$

With $h(x)=x/(e^x-1)$,

$$
\mathbb E[KX\mid X]=X+h(X),\qquad
\mathbb E[KX^2\mid X]=X^2+Xh(X).
$$

On the other hand, conditioning on $K$ gives

$$
\mathbb E[KX]=\alpha,\qquad
\mathbb E[KX^2]=(\alpha+1)\mathbb E X.
$$

Therefore $\mu+\mathbb Eh(X)=\alpha$ and
$\mathbb EX^2+\mathbb EXh(X)=(\alpha+1)\mu$. Eliminating $\alpha$ yields

$$
\operatorname{Var}(X)-\mu
=\mu\,\mathbb Eh(X)-\mathbb E[Xh(X)]
=-\operatorname{Cov}(X,h(X)).
$$

This does not use a prior zeta inequality. The potentially infinite mean of $K$ near shape one is harmless: the nonnegative products $KX$ and $KX^2$ have the finite conditional expectations displayed above, so Tonelli and conditioning apply.

The numerator of $h'(x)$ is $e^x(1-x)-1$, whose derivative is $-xe^x<0$ and whose value at zero is zero. Hence $h$ decreases strictly. For independent copies $X,Y$, the product
$(X-Y)(h(Y)-h(X))$ is strictly positive off the diagonal. The law has a positive continuous density, so the diagonal has probability zero. The covariance identity therefore gives a strict inequality for every real $\alpha>1$. Boundedness $0<h<1$ and the finite mean ensure integrability.

## 2. The cutoff bound and the shape-one limit

Restricting the ordered independent-copy covariance to $X\leq a<Y$ gives

$$
(Y-X)(h(X)-h(Y))
\geq (Y-a)(h(a)-h(Y)).
$$

Independence supplies precisely the manuscript's
$F_\alpha(a)\mathbb E[(X-a)(h(a)-h(X))1_{\{X>a\}}]$.
Both tails have positive probability, so this is strictly positive for every $a>0$, not merely asymptotically.

I checked the delicate endpoint normalization separately. With $\varepsilon=\alpha-1$,

$$
Z_{1+\varepsilon}=\int_0^\infty x^{\varepsilon-1}h(x)\,dx
=\varepsilon^{-1}+O(1).
$$

The estimate follows by subtracting one from $h$ on $(0,1)$, where $h(x)-1=O(x)$; the tail decays exponentially. The cutoff numerator is
$\varepsilon^\varepsilon/\varepsilon+O(\varepsilon^{1+\varepsilon})$.
Thus $F_{1+\varepsilon}(\varepsilon)\to1$.

For the other factor, the integrand is dominated near zero by
$x(1-h(x))/(e^x-1)=O(x)$, and at infinity by an integrable polynomial times $e^{-x}$. Its limit integral is

$$
C=\int_0^\infty \frac{x(1-h(x))}{e^x-1}\,dx
=2\zeta(3)-\zeta(2)>0.
$$

The series calculation is correct:
$(e^x-1)^{-2}=\sum_{n\geq2}(n-1)e^{-nx}$, so its $x^2$ integral is
$2\sum_{n\geq2}(n-1)/n^3=2(\zeta(2)-\zeta(3))$.
The corresponding moment integrals give
$\mathbb EX\sim\zeta(2)\varepsilon$ and
$\mathbb EX^2\sim2\zeta(3)\varepsilon$; the mean square is of smaller order.
Both the bound and the true excess are consequently asymptotic to $C\varepsilon$.
This meets the quantitative part of Problem 13.1 without circular appeal to the desired inequality.

## 3. Continuous monotonicity on the full real interval

The exact mean identity identifies the literal source function as
$H(\alpha)=\mathbb Eh(X_\alpha)$.
Differentiation of the normalized Mellin density gives

$$
H'(\alpha)=\operatorname{Cov}(h(X_\alpha),\log X_\alpha).
$$

On every compact subinterval of $\alpha>1$, the lower endpoint is dominated by
$x^{\delta-1}(1+|\log x|)$ and the upper endpoint by a polynomial times an exponential. These are integrable; therefore differentiating numerator and denominator is legitimate.

The independent-copy covariance is strictly negative because $h$ decreases strictly while $\log x$ increases strictly. This proves the requested derivative inequality throughout $\alpha>1$. A unit-step comparison alone would not have sufficed, but the reviewed proof establishes the stronger literal derivative assertion.

## 4. Separate audit of the both-endpoint companion

I also reconstructed the companion at blob 1577e457e1d90e556e277262e9cb2a70536cd5e6.

The $h$-tilted law has a mixture of Gamma$(\alpha+1,n)$ components with weights proportional to $(n-1)n^{-\alpha-1}$, $n\geq2$. These concentrate at $n=2$. Accordingly the original mean is asymptotic to $\alpha$, while the tilted mean is asymptotic to $\alpha/2$.

The missing parts of the ordered covariance are exactly $X<Y\leq a$ and $a<X<Y$. Bounding their positive integrands by $Yh(X)$ gives the stated estimate
$m(aq+\mu s)$. No factor of two is missing.

At $a=3\alpha/4$, conditioning on the rate-one Gamma component and applying Chebyshev gives
$q\leq1-\zeta(\alpha)^{-1}+16/\alpha$.
The tilted mixture is stochastically dominated by Gamma$(\alpha+1,2)$, whose upper-tail Chebyshev estimate is
$4(\alpha+1)/(\alpha-2)^2$.
Both tend to zero. Dividing by $m(\mu-\nu)$ therefore gives an asymptotically exact lower bound at infinity. The shape-one endpoint follows by squeezing the already established cutoff bound. The exponential mixture-tail estimate and all constants in the final variance asymptotic check.

## 5. Primary-source correspondence

I read the publisher's full nine-page PDF, including the final-page open problems:

https://ijopcm.zuj.edu.jo/index.php/IJOPCM/article/download/84/66

The source distinguishes the already proved variance inequality from the requested direct probabilistic mechanism and asymptotically sharp positive lower bound in Problem 13.1. Problem 13.2 separately asks for $H'(\alpha)<0$ on all $\alpha>1$. The reviewed proofs meet these scopes exactly. Proposition 5.1 supplies the prior Gamma–Zipf representation; Theorem 7.1 supplies only the prior unit-step decrease; Theorem 11.1 supplies the prior large-parameter excess asymptotic. These distinctions are preserved by both manuscripts.

## 6. Bounded priority comparison, including the later paper

The following sources were checked directly.

1. The source paper itself, DOI 10.15849/ijopcm.v19i4.84, expressly leaves these two questions open.
2. The author's July 2026 preprint, DOI 10.20944/preprints202607.1519.v1, distinguishes continuous decrease of $H$ from the proved unit-step result and does not provide the reviewed posterior proof or sharp probabilistic cutoff bound.
3. The accessible publisher material for Yang–Tian, *Monotonicity results involving the zeta function with applications*, DOI 10.1016/j.jmaa.2022.126609, concerns its different two-variable ratio and consequences. The inspected statements do not state the present derivative claim.

Exact-source, DOI, Gamma–Zipf, geometric-posterior, Bose–Einstein covariance, and alternate-form searches for $s(1-\zeta(s+1)/\zeta(s))$ identified no matching prior resolution in that scope. These searches are not a claim of exhaustive worldwide priority.

A concrete additional bibliographic item was found:

**G. Abe-I-Kpeng, Complete Monotonicity, Laplace Transforms, and Refined Turán-Type Inequalities for Shifted Ratios of the Riemann Zeta Function, DOI 10.1155/ijmm/3206248, November 2026.**

The publisher's issue listing and full HTML confirm publication on 2 November 2026. Direct full-text requests initially failed, but the issue listing's References link subsequently opened the full article:

https://onlinelibrary.wiley.com/doi/full/10.1155/ijmm/3206248

I inspected the complete theorem/proof sequence, the introduction's explicit comparison with earlier work, and the conclusion. Theorem 1 is the positive-logarithmic Dirichlet-series principle for shifted cross-ratios. Section 3 applies it to the zeta cross-ratio, its shift dependence and endpoint limits, the first three exponential scales, and the positive divisor-coefficient expansion of the unnormalized Turán difference. Theorem 3 and Corollary 3 yield complete monotonicity and positive truncation bounds for that Turán difference. These are not the Gamma–Zipf posterior covariance identity, a lower bound for the Bose–Einstein variance excess, or continuous strict decrease of the one-parameter function $H$ requested in Problems 13.1 and 13.2. The paper does not supply either reviewed answer. In particular, its positive lower bounds concern its unnormalized Turán difference, not the source problem's variance excess. The author is Gregory Abe-I-Kpeng; Shikha Binwal is the academic editor, not a second author.

This focused full-text comparison closes the concrete access limitation encountered earlier in the review. The indexed publisher text omits some separately typeset displayed equations; the theorem subjects, proof sequence, definitions in prose and abstract, and stated consequences remain visible and sufficient for this scope comparison. No claim is made to an exhaustive search of all literature or to exclusion of every possible later deduction from older results.

The mathematical ACCEPT and source MATCH above apply to the exact frozen proofs. The bounded priority verdict is ACCEPT with no matching prior resolution found in the documented comparison. Any repository promotion must combine this review with the second independent identity review and the project's required priority adjudication. This document supplies no extra author identity and makes no Lean or external peer-review claim.
