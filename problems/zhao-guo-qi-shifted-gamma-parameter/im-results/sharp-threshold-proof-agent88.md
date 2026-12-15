# Global single-crossing theorem for the shifted Gamma quotient: analytic companion to Zhao–Guo–Qi (2012), §5.1

**Status:** original §5.1 resolved by prior work; no new original-solution count. Agent 88 gives a new independent analytic proof (without numerical mesh checks) and a stronger all-parameter stationary-point companion, author-level, with independent review and scoped companion priority pending. The real-analysis proof is complete in prose; the accompanying Lean file certifies rational/algebraic sublemmas, not the entire analytic theorem.

## 1. Statement and provenance

Jiao-Lian Zhao, Bai-Ni Guo and Feng Qi, “A refinement of a double inequality for the gamma function,” Publ. Math. Debrecen 80/3–4 (2012), 333–342, §5.1, p.340, DOI [10.5486/PMD.2012.5010](https://doi.org/10.5486/PMD.2012.5010), [original paper, p.8 of PDF](https://publi.math.unideb.hu/load_doc.php?p=1662&t=pap#page=8), asks for the largest parameter above 1 and the smallest parameter below 6 yielding strict increase and strict decrease, respectively, on (0,1), of

\[
F_\lambda(x)=\frac{\log\Gamma(x+1)}{\log(\lambda+x^2)-\log(\lambda+x)}.
\]

The denominator and numerator vanish at 0 and 1; take their continuous extensions there. Bulboacă–Zayed, “Monotonic nature of the Gamma function,” Journal of Inequalities and Applications (2026), DOI [10.1186/s13660-025-03425-0](https://doi.org/10.1186/s13660-025-03425-0), Section 4, explicitly describe their result at parameter 6 as a partial answer to the 2012 problem. The initial novelty impression from that remark was incorrect. **Pál A. Kupán and Róbert Szász, “Monotonicity theorems and inequalities for the gamma function,” Math. Inequal. Appl. 17(1) (2014), 149–159, [DOI 10.7153/mia-17-11](https://doi.org/10.7153/mia-17-11), [full paper](https://files.ele-math.com/articles/mia-17-11.pdf), Theorems 1 and 2, had already proved both exact thresholds.** Theorem 1 has an open-endpoint wording inconsistency, but its proof explicitly includes the endpoint. The 2014 proof uses finite computer-checkable inequalities, whereas the argument below is analytic throughout and classifies every intermediate parameter and all positive x. Qi–Li (2016), Filomat 30(7), p.1663, explicitly cite the prior answer. No new original-problem registration or count is warranted; companion novelty is not yet established. A June 2026 public proof of the separate fixed-6 global stationary-point question exists in `pudim-project/pudim-ai-demo-zetalaw`, `theory/versions/v011/THEORY_v011.tex`, theorem label `thm:app29-bz-gamma-quotient`, blob `4a0af2964364ba976e892fd286d0307db8c600a0`. No novelty claim is made for that fixed-parameter question.

**Theorem.** Put \(\gamma\) for Euler's constant and \(Z=\zeta(2)-1\). Define
\[
a=\frac{\gamma}{\zeta(2)-2\gamma},\qquad
b=\frac{\zeta(2)-\gamma}{3-2\gamma-\zeta(2)}.
\]
Then \(1<a<2<21/4<b<6\). For every \(\lambda>0\):

* \(F_\lambda\) is strictly increasing on \((0,1)\) iff \(\lambda\le a\), and strictly decreasing there iff \(\lambda\ge b\). In the intermediate range it has a unique strict nondegenerate minimum in \((0,1)\). In particular the requested endpoints, included in their monotonic regimes, are exactly \(a,b\) (approximately 1.1767837798 and 5.3217061470).
* On \((0,\infty)\), it is strictly increasing with positive derivative for \(0<\lambda\le a\). For every \(\lambda>a\) there is exactly one stationary point \(x_m(\lambda)>0\); it is a nondegenerate global minimum, with strict negative derivative before it and strict positive derivative after it. The minimizer is strictly increasing and analytic as a function of the parameter, with \(x_m(b)=1\), \(x_m(a+)=0\), and \(x_m(\infty)=\infty\).
* For \(\lambda\ge2\), the same negative-then-positive derivative description holds on the larger interval \((-1,\infty)\). As \(\lambda\to\infty\), \(x_m(\lambda)/\sqrt\lambda\to\sqrt{z_\infty}\), where \(z_\infty\) is the unique strictly positive root of \(\log(1+z)=2z/(1+z)\).

The entire theorem follows analytically without numerical root counting.

## 2. A positive Stieltjes representation

Set \(h=x(x-1)\), \(L=\log\Gamma(1+x)\), \(A=\lambda+x\), \(B=\lambda+x^2\), and \(D=\log(B/A)\). Write
\[
N(x)=L/h,\qquad R_\lambda(x)=h/D=\frac{B-A}{\log B-\log A}.
\]
The ratios extend at the common zeros. Then \(F_\lambda=NR_\lambda\).

For \(x>-1\), using the Weierstrass expansion of \(\log\Gamma(1+x)\) and \(L(1)=0\), we obtain
\[
\begin{aligned}
N(x)&=\sum_{n\ge1}\int_0^{1/n}\frac{u}{(1+u)(1+xu)}\,du\\
&=\int_1^\infty\frac{\lfloor s\rfloor}{s(s+1)(s+x)}\,ds.
\end{aligned}
\]
Indeed \(L(x)/x=-\gamma+\sum_{n\ge1}[1/n-\log(1+x/n)/x]\), and the difference from its value at 1, divided by \(x-1\), is the first displayed sum by \(\log(1+x/n)/x=\int_0^{1/n}(1+xu)^{-1}\,du\). The second integral follows from \(s=1/u\) and summing the indicators \(s\ge n\); all summands are nonnegative. On compact subintervals of \((-1,\infty)\) the integral and its derivatives converge locally uniformly (the integrand is \(O(s^{-2})\), with stronger decay for derivatives), and it defines a positive real analytic function.

Put \(p=-N'/N\). Normalize the positive integral density for \(N\) to a probability measure and put \(T=(s+x)^{-1}\). Then
\[
p=\mathbb E T>0,\qquad p'=-2\mathbb E T^2+p^2\le-p^2<0,\qquad p<\frac1{1+x}.
\]
The last inequality is strict because the measure gives positive weight to \(s>1\). Taylor expansion at 0 and 1 gives
\[
p(0)=\frac{\zeta(2)}{2\gamma}-1,\qquad
p(1)=1-\frac{\zeta(2)-1}{2(1-\gamma)}.
\]
For clarity: \(N(0)=\gamma\), \(N'(0)=\gamma-\zeta(2)/2\), \(N(1)=1-\gamma\), \(N'(1)=Z/2-(1-\gamma)\). These follow from the first two Taylor coefficients of \(L\) at the simple zeros.

## 3. Convexity of the logarithmic mean

The reciprocal of the divided log difference is the logarithmic mean
\[
R=\int_0^1 A^{1-s}B^s\,ds>0.
\]
Let \(q=R'/R\), which is positive at all \(x\ge0\) by differentiation of the integrand (also at 0 and 1). The sign of \(F'\) equals that of \(q-p\). The endpoint logarithmic derivatives are \(q(0)=1/(2\lambda)\) and \(q(1)=3/[2(\lambda+1)]\), by evaluating the integrand and its derivative when \(A=B\).

We show \(R''>0\) for \(x\ge0,\lambda\ge1\), as well as for \(x\ge1,\lambda>0\). Put \(g_s=A^{1-s}B^s\) and \(v=2x/B-1/A\). Direct differentiation gives
\[
\frac{g_s''}{g_s}=s\left[\frac2B-(1-s)v^2\right].
\]

For \(0\le x\le1,\lambda\ge1\), one has \(-1/\lambda\le v\le1/\lambda\). The lower bound follows from \(2x/B\ge0\); the upper bound follows from
\[
AB-\lambda[(2x-1)\lambda+x^2]=2(1-x)\lambda^2+\lambda x+x^3\ge0.
\]
Also \(B\le\lambda+1\le2\lambda^2\). Therefore the square bracket is at least \(s/\lambda^2>0\) for \(s>0\).

For \(x\ge1\) and \(\lambda>0\), \(0<v<2x/B\), so \(v^2<4/B\). Here \(B\ge A\), so \(g_s\) is nondecreasing in \(s\). The covariance of \(g_s\) and \(1-s\) under the probability density \(2s\,ds\) is nonpositive, as seen by writing it as half the integral of the product of their differences at two independent points. The expectation of \(1-s\) under \(2s\,ds\) is \(1/3\). Thus
\[
\frac{\int_0^1 s(1-s)g_s\,ds}{\int_0^1 s g_s\,ds}\le\frac13,
\quad R''\ge\left(\frac2B-\frac{v^2}3\right)\int_0^1 s g_s\,ds>0.
\]
This proves the required strict convexity. In particular \(q'+q^2=R''/R>0\).

For \(\lambda\ge1\) introduce the reciprocal difference \(H_\lambda=1/p-1/q\). Its sign is the sign of \(F'\); moreover
\[
H_\lambda'=-p'/p^2+q'/q^2>1-1=0.
\]
This is the single-crossing mechanism. It applies on all \([0,\infty)\) with no finite interval or numerical partition.

## 4. Parameter order and positive tail

At each fixed \(x\ge0\), \(q_\lambda(x)\) is strictly decreasing with respect to \(\lambda>0\). The endpoints follow from the formulas above. Otherwise put \(u=A/B\ne1\) and \(\ell=\log u\). Since \(q=h'/h+v/\ell\), differentiating in \(\lambda\) and multiplying by \(A^2\ell^2>0\) gives
\[
(1-2xu^2)\ell+(2xu-1)(u-1)
=[\ell-(u-1)]+2xu[(u-1)-u\ell]<0.
\]
Both strict signs follow from the elementary logarithm inequalities \(\log u<u-1\) and \(u\log u>u-1\) for positive \(u\ne1\). All variables remain in their stated domains.

For each fixed \(\lambda>0\) the derivative is positive eventually. Indeed for \(x>1\), \(D'>0\) since \(2xA-B=(2x-1)\lambda+x^2>0\); and \(\log(B/A)>2(B-A)/(A+B)\), obtained by differentiating the difference as a function of \(B/A>1\). Substitution into \(q=h'/h-D'/D\) gives
\[
q>\frac{x}{B}+\frac1{2A}.
\]
Consequently \(\liminf_{x\to\infty}xq\ge3/2>1\), whereas \(xp<x/(x+1)<1\). Also for each fixed \(x\ge0\), \(q\to0\) as \(\lambda\to\infty\); this follows directly from the integral formula for \(R'/R\), a weighted average of \((1-s)/A+2xs/B\).

## 5. Sharp endpoints and global classification

The endpoint bounds below imply \(1/4<p(0)<1/2\) and \(3/14<p(1)<6/25\). Hence \(a=1/(2p(0))\in(1,2)\) and \(b=3/(2p(1))-1\in(21/4,6)\). These expressions simplify to the two constants in the statement.

For \(1\le\lambda\le a\), \(H_\lambda(0)\ge0\) and strict increase gives \(F'>0\) for \(x>0\). For smaller positive \(\lambda\), the parameter order gives \(q_\lambda>q_1>p\). For \(\lambda>a\), \(H_\lambda(0)<0\), while Section 4 gives strict positivity eventually. The strict single crossing of \(H_\lambda\) produces exactly one root and the claimed signs. At a root, \(H_\lambda'=(q'-p')/p^2>0\), so \(F''=F(q'-p')>0\). The sign of \(H_\lambda(1)\) is the sign of \(b-\lambda\), by the formula for \(q(1)\). This locates the root relative to 1 and proves both sharp monotonicity equivalences, including endpoint inclusion. No parameter above \(a\) is increasing on \((0,1)\), since the derivative is negative near 0; no parameter below \(b\) is decreasing there, since the derivative is positive near 1.

The equation \(q_\lambda(x)=p(x)\) has exactly one solution \(\lambda=\Theta(x)>1\) for every \(x\ge0\) by strict parameter order, \(q_1>p\), and \(q_\lambda\to0\). The removable analytic endpoint formulas justify using the same real analytic functions at 0 and 1; \(\partial_\lambda q<0\) there by their explicit derivatives and elsewhere by Section 4. At any root, the \(x\) derivative of \(q-p\) is strictly positive by the argument above, which holds also at 0. Thus the implicit function theorem gives an analytic strictly increasing \(\Theta\), with inverse \(x_m\), \(\Theta(0)=a,\Theta(1)=b\). The inverse tends to infinity as \(\lambda\to\infty\), since a bounded subsequence would force \(q\to0\) uniformly on its compact \(x\)-range, contradicting \(q=p>0\).

For the negative domain \(x=-u\), \(0<u<1\) and \(\lambda\ge2\), both \(A,B\) are positive and \(B>A\). The density proportional to \(g_s\) has mean \(s\ge1/2\) (the same covariance argument with uniform measure). Consequently
\[
q\le\frac1{2A}-\frac{u}{B}\le\frac1{2\lambda}<p(0)<p(x).
\]
For the second inequality use \(B\le2\lambda A\), which follows for \(0\le u\le1,\lambda\ge2\) from \(B\le\lambda+1\le2\lambda(\lambda-1)\le2\lambda A\). The strict comparison uses \(a<2\). Thus \(F'<0\) on \((-1,0)\); the other signs and the unique minimum follow from the positive-domain result.

Finally at the minimum with \(x=x_m\to\infty\), write \(z=h/A>0\). The stationary equation is
\[
\frac{h\psi(1+x)}{h'L}=
\left(1-\frac{z}{h'}\right)\frac{z}{(1+z)\log(1+z)}.
\]
This follows from \(D=\log(1+z)\) and \(z'/z=h'/h-1/A\). Stirling's asymptotics make the left side tend to \(1/2\). The function \(f(z)=z/[(1+z)\log(1+z)]\) strictly decreases from 1 to 0; hence \(z\) must stay bounded, the factor \(1-z/h'\) tends to 1, and \(z\to z_\infty>0\) uniquely. From \(x(x-1)=z(\lambda+x)\) we obtain \(x^2/\lambda\to z_\infty\).

## 6. Exact constant bounds and Lean scope

Use
\[
577/1000<\gamma<147/250,\qquad161/250<Z<323/500.
\]
For the first pair, \(H_{20}-\log20-1/40<\gamma<H_{50}-\log50\) follows by bounding the logarithm integral by its strict trapezoidal bound and its strict endpoint bound on every interval \([n,n+1]\), then summing. Reduce the logarithms as \(\log20=4\log2+\log(5/4)\), \(\log50=5\log2+\log(25/16)\). For \(0<t<1\) the first eight terms \(2\sum_{j=0}^7t^{2j+1}/(2j+1)\) bound \(\log((1+t)/(1-t))\) below, with upper remainder \(2t^{17}/[17(1-t^2)]\). Use \(t=1/3,1/9,9/41\), respectively. For \(Z\), sum \(\sum_{n=2}^{30}n^{-2}\) and bound the tail between \(1/31\) and \(1/30\) by integrals. These exact rational comparisons imply the claimed bounds for \(p(0),p(1)\) by cross-multiplication. No rounded decimal enters the proof.

`ShiftedGammaThreshold88.lean` implements the rational calculations using a natural numerator/denominator representation with exact comparisons, and proves symbolic ordered rational arithmetic gates for the curvature, parameter derivative, tail and negative domain. Local Lean 4.36.0-rc2 accepted with `--trust=0 --error=hasSorry -DwarningAsError=true`; `leanchecker` passed. The closed rational comparisons have no axioms; symbolic rational lemmas have only standard `propext`, `Classical.choice`, `Quot.sound` dependencies. This is not a formalization of the Gamma/Stieltjes integral, calculus or asymptotic analysis. The latter are given explicitly in Sections 2–5 for independent review.
