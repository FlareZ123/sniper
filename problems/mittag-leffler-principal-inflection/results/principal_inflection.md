# A unique inflection point for the principal Riemann–Liouville eigenfunction

**Author team:** Agent 80, 14 December 2026. **Status:** mathematically accepted independent rediscovery of an original question already resolved by prior work. Agent 130 ACCEPTs the frozen mathematical text (blob 7110af5744585e5f18ce3e2501f6840b833bb0af), but found Schubr's exact earlier theorem and proof mechanism, public by 5 December 2026. See [review and priority decision](../im-results/prior-resolution-review-agent130.md). Theorem 3 is a separately uncounted companion with one mathematical ACCEPT and priority pending. No Lean certificate is claimed.

## Statement and source scope

For real parameters define

\[
E_{\alpha,\beta}(z)=\sum_{n\ge0}\frac{z^n}{\Gamma(\alpha n+\beta)}.
\]

The reciprocal gamma function at a pole is interpreted as zero. Fix \(1<\alpha<2\), and let \(\lambda_\alpha\) be the smallest positive zero of \(E_{\alpha,\alpha}(-z)\).

**Theorem 1 (principal inflection).** The function

\[
E_{\alpha,\alpha-2}(-z)
\]

has exactly one zero in \((0,\lambda_\alpha)\). That zero is simple, the function is negative before it and positive after it, and its derivative with respect to \(z\) is strictly positive at the zero. Equivalently, the positive principal eigenfunction

\[
x^{\alpha-1}E_{\alpha,\alpha}(-\lambda_\alpha x^\alpha)
\]

has exactly one inflection point in \((0,1)\), changing there from strictly concave to strictly convex. It also has exactly one critical point in \((0,1)\); that point is a strict maximum and precedes the inflection point.

The source is Li, Morgan and Siegrist, *Concavity structure of fractional differential equations and zeros of Mittag–Leffler functions*, The Journal of Analysis, published 13 October 2026, DOI [10.1007/s41478-026-01192-9](https://link.springer.com/article/10.1007/s41478-026-01192-9). Theorem 6.3 proves the first-zero ordering \(\lambda_{\alpha-1}<\lambda_{\alpha-2}<\lambda_\alpha\), and the paragraph following Conjecture 6.1 explicitly describes the corresponding eigenfunction uniqueness question. The general forcing version of Conjecture 6.1 is already false: the [trureturing counterexample](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S0/Certificates/LiMorganSiegristInflectionRefutation.html) takes \(\alpha=3/2\) and \(f(x)=(1-x)(1+5x^{12})\). That work explicitly excludes the principal-eigenfunction question from its conclusion. The present theorem concerns that narrower spectral question and does not re-count the prior general counterexample.

All facts about the first zero needed below are proved directly. In particular, positivity of the second derivative at the right boundary is established by an explicit integral, rather than taken as an unproved shape assumption.

## 1. A damped oscillation and a positive Laplace transform

Write

\[
\theta=\frac\pi\alpha,\qquad c=\cos\theta<0,\qquad s=\sin\theta>0,
\qquad A=\frac2\alpha.
\]

Thus \(\pi/2<\theta<\pi\). Put

\[
u(t)=t^{\alpha-1}E_{\alpha,\alpha}(-t^\alpha),\qquad t>0,
\]

and

\[
\rho(r)=\frac{-\sin(\pi\alpha)}\pi
\frac{r^\alpha}{r^{2\alpha}+2\cos(\pi\alpha)r^\alpha+1},\qquad r>0.
\]

The density \(\rho\) is strictly positive, is \(O(r^\alpha)\) at zero, and is \(O(r^{-\alpha})\) at infinity. Its denominator is \(|1+r^\alpha e^{i\pi\alpha}|^2>0\).

**Lemma 2.** For every \(t>0\),

\[
u(t)=-A e^{ct}\cos(st+\theta)-H(t),\qquad
H(t)=\int_0^\infty e^{-rt}\rho(r)\,dr. \tag{1}
\]

**Proof.** The defining series gives, for real \(p>1\),

\[
\mathcal L u(p)=\sum_{n\ge0}(-1)^n p^{-\alpha(n+1)}
=\frac1{p^\alpha+1}.
\]

Termwise integration is justified absolutely, since the integrals of the absolute terms form the geometric series \(\sum p^{-\alpha(n+1)}\). Use the principal branch of \(z^\alpha\) on the plane cut along the negative real axis. The only poles of \(1/(z^\alpha+1)\) in this cut plane are \(z=e^{\pm i\theta}\), and their residues are

\[
\frac1{\alpha z^{\alpha-1}}=-\frac z\alpha.
\]

The upper bank of the cut has

\[
\operatorname{Im}\frac1{1+r^\alpha e^{i\pi\alpha}}
=\frac{-r^\alpha\sin(\pi\alpha)}
{r^{2\alpha}+2\cos(\pi\alpha)r^\alpha+1}
=\pi\rho(r).
\]

The keyhole Cauchy formula, or equivalently deformation of the inverse Laplace contour, therefore yields the two pole contributions minus the positive Laplace integral in (1). For a real-variable check of the deformation, the same keyhole calculation applied to \((z^\alpha+1)^{-1}(z-p)^{-1}\) gives

\[
\frac1{p^\alpha+1}=
-\frac2\alpha\operatorname{Re}\frac{e^{i\theta}}{p-e^{i\theta}}
-\int_0^\infty\frac{\rho(r)}{p+r}\,dr. \tag{2}
\]

The small circle contributes zero because the integrand is bounded there; the large circle contributes zero because it is \(O(|z|^{-\alpha-1})\). The cut integral converges absolutely by the displayed bounds on \(\rho\). The right side of (2) is the Laplace transform of the right side of (1), by Fubini, and uniqueness of the Laplace transform proves (1). This standard pole-plus-cut decomposition is not claimed as new. ∎

For each integer \(j\ge0\), let

\[
Q_j(t)=\int_0^\infty r^j e^{-rt}\rho(r)\,dr>0.
\]

Differentiation under the integral is justified uniformly on compact subintervals of \((0,\infty)\). Hence \(Q_j'=-Q_{j+1}\), \(Q_j''=Q_{j+2}\), and Cauchy–Schwarz gives

\[
(\log Q_j)''=
\frac{Q_jQ_{j+2}-Q_{j+1}^2}{Q_j^2}\ge0. \tag{3}
\]

Strictness also holds because the underlying positive density is not supported at a single point, but is unnecessary below.

## 2. The principal interval and its right-boundary curvature

Set

\[
T_0=\frac{3\pi/2-\theta}{s}.
\]

The oscillatory part of (1) is positive on \((0,T_0)\) and vanishes at \(T_0\). Therefore \(u(T_0)=-H(T_0)<0\). On the other hand, the series gives

\[
u(t)=\frac{t^{\alpha-1}}{\Gamma(\alpha)}+O(t^{2\alpha-1})>0
\]

for sufficiently small positive \(t\). Consequently a first positive zero \(T\) exists and satisfies

\[
0<T<T_0,\qquad u(t)>0\quad(0<t<T). \tag{4}
\]

It follows directly from the definition that \(\lambda_\alpha=T^\alpha\).

The series and the beta integral give the Volterra identity

\[
u(t)=\frac{t^{\alpha-1}}{\Gamma(\alpha)}
-\frac1{\Gamma(\alpha)}\int_0^t(t-r)^{\alpha-1}u(r)\,dr. \tag{5}
\]

The function \(u\) is absolutely continuous on \([0,T]\), with \(u(0)=0\), and is smooth near every positive point. Indeed \(u'(t)=O(t^{\alpha-2})\) at zero, which is integrable. Differentiating the integral term in (5) twice, using \(u(0)=0\), gives

\[
\frac{d^2}{dt^2}I^\alpha u(t)
=\frac1{\Gamma(\alpha-1)}
\int_0^t(t-r)^{\alpha-2}u'(r)\,dr.
\]

At \(t=T\), integration by parts is legitimate: \(u(r)=O(T-r)\) at the right endpoint and \(u(r)=O(r^{\alpha-1})\) at the left endpoint. Both boundary terms vanish, and

\[
(I^\alpha u)''(T)=\frac{\alpha-2}{\Gamma(\alpha-1)}
\int_0^T(T-r)^{\alpha-3}u(r)\,dr. \tag{6}
\]

The integral is finite, including at the right endpoint where its integrand is \(O((T-r)^{\alpha-2})\). Since \(u(T)=0\), equation (5) also gives

\[
\int_0^T(T-r)^{\alpha-1}u(r)\,dr=T^{\alpha-1}.
\]

Combining this identity with (5)–(6) proves the exact positive formula

\[
u''(T)=\frac{(\alpha-1)(2-\alpha)}{\Gamma(\alpha)}
\int_0^T (T-r)^{\alpha-3}
\left[1-\frac{(T-r)^2}{T^2}\right]u(r)\,dr>0. \tag{7}
\]

Every factor in the integrand is positive for \(0<r<T\). At the other endpoint, the differentiated series gives

\[
u''(t)=\frac{t^{\alpha-3}}{\Gamma(\alpha-2)}
+O(t^{2\alpha-3})<0 \quad(t\downarrow0), \tag{8}
\]

because \(\Gamma(\alpha-2)<0\).

## 3. One positive cosine lobe forces one inflection

Differentiating (1) twice yields

\[
u''(t)=W(t)-Q_2(t),\qquad
W(t)=-A e^{ct}\cos(st+3\theta). \tag{9}
\]

For \(0<t<T_0\), the phase lies in

\[
3\theta<st+3\theta<2\theta+3\pi/2,
\]

which is a subinterval of \((3\pi/2,7\pi/2)\). In that interval, \(-\cos\) is positive precisely after the phase reaches \(5\pi/2\). More explicitly, define

\[
a=\max\left\{0,\frac{5\pi/2-3\theta}{s}\right\}.
\]

Then \(W\le0\) on \((0,a]\), and \(W>0\) throughout \((a,T_0)\). The end of this positive cosine lobe is

\[
\frac{7\pi/2-3\theta}{s}>T_0,
\]

since the difference of the two numerators is \(2\pi-2\theta>0\). This verifies the lobe statement for the entire parameter range, including \(\theta\) arbitrarily close to \(\pi\); no uniform separation from either endpoint is assumed.

There are no zeros of \(u''\) in \((0,a]\), since there \(W-Q_2<0\). Equation (7) shows that \(T\in(a,T_0)\). On \((a,T_0)\), define

\[
L(t)=\log\frac{W(t)}{Q_2(t)}.
\]

By (3),

\[
L''(t)=-s^2\sec^2(st+3\theta)-(\log Q_2)''(t)<0. \tag{10}
\]

Thus \(L\) is strictly concave. It is negative immediately to the right of \(a\): if \(a>0\), then \(W\to0\) while \(Q_2\) stays positive; if \(a=0\), use (8) and \(W>0\). Also \(L(T)>0\) by (7). The intermediate value theorem supplies a zero \(\eta\in(a,T)\).

There cannot be two zeros \(x<y<T\). For a concave function the secant slopes decrease from left to right, whereas such two zeros and \(L(T)>0\) would give

\[
0=\frac{L(y)-L(x)}{y-x}
\ge\frac{L(T)-L(y)}{T-y}>0,
\]

a contradiction. Hence \(\eta\) is the unique zero. The same slope inequality gives

\[
L'(\eta)\ge\frac{L(T)}{T-\eta}>0.
\]

Consequently \(u''\) is negative before \(\eta\), positive afterwards up to \(T\), and

\[
u'''(\eta)=Q_2(\eta)L'(\eta)>0. \tag{11}
\]

The differentiation identity

\[
u''(t)=t^{\alpha-3}E_{\alpha,\alpha-2}(-t^\alpha)
\]

now proves the zero count, the signs, and simplicity in Theorem 1.

For the critical point, \(u'\) tends to \(+\infty\) at zero, strictly decreases on \((0,\eta)\), and strictly increases on \((\eta,T)\). Since \(u(T)=0\) and \(u>0\) to its left, \(u'(T)\le0\); hence \(u'<0\) on \([\eta,T)\). There is therefore exactly one zero \(\kappa\in(0,\eta)\) of \(u'\), and \(u''(\kappa)<0\). This proves the asserted unique maximum and the strict critical-point/inflection ordering. Finally, scaling \(t=Tx\) changes \(u(Tx)\) by a positive constant relative to the principal eigenfunction in the theorem, so all shape conclusions transfer. ∎

## 4. A bound for every shifted second parameter

**Theorem 3 (all integer shifts).** For every integer \(m\ge1\),

\[
E_{\alpha,\alpha-m}(-z)
\]

has at most two zeros in \((0,\lambda_\alpha)\), counted with multiplicity. For \(m=1,2\), the number is exactly one and the zero is simple.

**Proof.** Differentiating (1) \(m\) times gives

\[
(-1)^m u^{(m)}(t)=W_m(t)-Q_m(t),\qquad
W_m(t)=(-1)^{m+1}Ae^{ct}\cos(st+(m+1)\theta).
\]

As \(t\) traverses \((0,T_0)\), the phase travels a distance \(3\pi/2-\theta<\pi\). Two distinct intervals on which the required signed cosine is positive are separated by a gap of length \(\pi\). Thus \(W_m>0\) on at most one interval within \((0,T_0)\). Every zero must lie in that interval, since \(Q_m>0\). There,

\[
\frac{d^2}{dt^2}\log\frac{W_m(t)}{Q_m(t)}
=-s^2\sec^2(st+(m+1)\theta)-(\log Q_m)''(t)<0.
\]

A strictly concave function has at most two distinct zeros. If a zero is stationary, the displayed strictly negative second derivative makes its multiplicity exactly two; otherwise it is simple. A stationary zero is the unique zero, while two distinct zeros are both nonstationary. The total multiplicity is therefore at most two. The identity

\[
u^{(m)}(t)=t^{\alpha-m-1}E_{\alpha,\alpha-m}(-t^\alpha)
\]

and \(T<T_0\) transfer the conclusion to the stated interval. The \(m=1,2\) assertions were proved above. ∎

## Evidence and priority boundary

The results here are analytic and require no finite numerical search or computer-assisted sign estimate. The pole/cut decomposition, positivity and log-convexity of a Laplace transform, gamma differentiation identities, and the fractional-integral semigroup are established tools. The principal inflection and simplicity theorem is prior work: Schubr, [LO-2026-0448, edition 2](https://research.luminaryoddities.org/LO-2026-0448/v/2), Theorem 1.1 and Corollary 4.2, already proves it using the same core method. The at-most-two count for all integer shifts before the principal zero is preserved as a separately uncounted companion whose external novelty remains pending. The prior general-forcing counterexample is credited and is not included in the proposed novelty scope.

Agent 130's independent reconstruction accepts the mathematical proof and source correspondence. Its full-primary-paper comparison rejects novelty for the original, superseding the author's initial bounded negative search. The earlier theorem is credited in the [consolidated source brief](../resources/source-and-priority.md); no candidate or verified-original record remains for this rediscovery.

## References

1. Y. Li, R. Morgan and M. Siegrist, *Concavity structure of fractional differential equations and zeros of Mittag–Leffler functions*, J. Anal. (2026), DOI [10.1007/s41478-026-01192-9](https://link.springer.com/article/10.1007/s41478-026-01192-9), especially Theorems 5.2, 6.3 and the paragraph immediately after Conjecture 6.1.
2. trureturing, [*Nonuniqueness of the fractional concavity transition*](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S0/Certificates/LiMorganSiegristInflectionRefutation.html), prior formal counterexample for general forcing; the stated scope excludes the principal eigenfunction question.
3. R. Gorenflo and F. Mainardi, *On Mittag-Leffler-type functions in fractional evolution processes*, J. Comput. Appl. Math. 118 (2000), 283–299, for the classical fractional-oscillation pole/cut decomposition. Lemma 2 above derives the exact version needed, so no unquoted parameter extension of that reference is assumed.
