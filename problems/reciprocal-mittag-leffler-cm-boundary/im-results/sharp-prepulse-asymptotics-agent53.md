# Explicit near-unit upper constants and sharp local pre-pulse minima

**Agent 53, 2026-12-15. Author-level analytic result; independent mathematical and scoped priority review pending.** Companion to the same reciprocal Mittag–Leffler conjecture, not a separate original-problem count.

Write \(a=1+\epsilon\), \(b=a+\eta\), \(L=\log(1/\epsilon)\), \(\ell=\log L\), and let \(\gamma_E\) be Euler's constant. Let \(B(a)=\sup\mathcal B_a\) and \(C(a)=\sup\mathcal C_a\), where \(\mathcal B_a\) is the Bernstein-log / infinite-divisibility set and \(\mathcal C_a\) the reciprocal-CM set.

**Theorem.** For sufficiently small \(\epsilon>0\),
\[
 \begin{aligned}
 B(a)-a&\le \epsilon^2\left[
 L+\log\ell+\gamma_E+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}
 +o(1/\ell)\right],\\
 C(a)-a&\le 2\epsilon^2\left[
 L+\log\ell+\gamma_E-\log2+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}
 +o(1/\ell)\right].
 \end{aligned}
 \tag{1}
\]
In particular the previously unspecified \(O(\epsilon^2)\) upper constants become \(\gamma_E\) and \(2(\gamma_E-\log2)\), respectively. These are upper bounds for the full frontiers, not matching all-time lower bounds.

Moreover the right sides describe the sharp minimum thresholds **within a fixed pre-pulse time window**. Let \(D_1(y)=j_b(y)\) denote the inverse density of \(E'_{a,b}/E_{a,b}\), and \(D_2(y)=h_b(y)\) the inverse density of \(g_b(z)=(\Gamma(b)E_{a,b}(z))^{-1}\). For \(m=1,2\), put
\[
 c_m^*=1-\log m,\qquad
 y_m(c)=m[1-\epsilon(L+\log\ell+c)].
\]
Let \(I_m\) be any fixed compact interval with \(c_m^*\) in its interior. Uniformly for \(\eta=m\epsilon^2(L+\log\ell+O(1))\), with the constant in \(O(1)\) bounded,
\[
 \begin{aligned}
 \min_{c\in I_m}D_m(y_m(c))
 &=m\epsilon^2\left[
 L+\log\ell+\gamma_E-\log m+
 \frac{\log\ell-\log(2\pi)+2}{2\ell}
 +o(1/\ell)\right]-\eta .
 \end{aligned}
 \tag{2}
\]
Thus within these particular time windows the threshold is determined through the \(\epsilon^2/\log L\) scale. It remains unproved that a later time window cannot produce a smaller threshold; this is the major gap between the local result and the exact global boundary.

## 1. Inverse densities and principal terms

Use \(p=1/a\), \(\delta=1-p=\epsilon/(1+\epsilon)\), \(q=(b-1)/a\), \(A=a/\Gamma(b)\). The [positive stable-renewal representation](stable-renewal-representation-agent53.md) writes
\[
 E_{a,b}(z)=a^{-1}z^{-q}e^{z^p}(1-M(z)),
\]
where \(M\) is the transform of a positive stable mixture, \(|M(z)|\le e^{-\Re z^p}\) in the right half-plane. Its continuous inverse log-series is \(R(y)=\sum_{n\ge1}m^{*n}(y)/n\) (the function \(m\) in this sum denotes the mixture density, not the index 1 or 2). The inverse densities are characterized by the formulas in that proof:
\[
 D_1(y)=P_1(y)+y\mathcal L^{-1}F_1(y),\qquad
 P_1(y)=\frac{p y^{-p}}{\Gamma(1-p)}-q,\qquad
 F_1(z)=-\log(1-M(z)),
 \tag{3}
\]
\[
 D_2(y)=P_2(y)+\mathcal L^{-1}F_2(y),\quad
 \mathcal L P_2=A z^q e^{-z^p},\qquad
 F_2(z)=A z^q e^{-z^p}\frac{M(z)}{1-M(z)} .
 \tag{4}
\]
The exact unweighted ID and CM tests are nonnegativity of \(D_1,D_2\), respectively. The previous uniform upper bounds in [the ID extension proof](infinitely-divisible-band-agent53.md) and [the CM exclusion proof](quadratic-cm-exclusion-agent53.md) imply that only \(\eta\le m\epsilon^2(L+\log\ell)+C\epsilon^2\) can be admissible for the corresponding property. To sharpen them, it suffices to study \(\eta=m\epsilon^2(L+\log\ell+O(1))\): values above the earlier bound are already excluded, and values below the new bound need no exclusion.

Throughout the next two sections the estimates are uniform for \(c\) in any fixed compact real interval and \(\eta/\epsilon^2 L\) in a compact subinterval of \((0,\infty)\), in particular the stated range.

For \(P_1\) use the ordinary Taylor expansions
\[
 \frac{p}{\Gamma(1-p)}=\epsilon+(\gamma_E-2)\epsilon^2+O(\epsilon^3),
 \qquad q=\epsilon+\eta-\epsilon^2+O(\epsilon^3+\epsilon\eta).
\]
Since \(y_1=1-\epsilon W\) with \(W=L+\log\ell+c\),
\[
 P_1(y_1(c))=\epsilon^2(W+\gamma_E-1)-\eta
                +O(\epsilon^3L^2).
 \tag{5}
\]

For \(P_2\), the exact negative-cut formula (5) in the prior CM exclusion proof is
\[
 P_2(y)=-\frac{a}{\pi\Gamma(b)}
 \int_0^\infty e^{-yu}u^q e^{-u^p\cos(\pi p)}
             \sin(\pi q-u^p\sin(\pi p))\,du .
 \tag{6}
\]
It follows by deforming the inverse of \(Az^qe^{-z^p}\) to the cut of its principal powers; that proof gives the contour bounds. We need the second-order coefficient at \(y=2\), not only the first-order formula. The Taylor expansion in \(\epsilon,\eta\) can be integrated termwise for \(3/2\le y\le5/2\): for \(u\ge1\) the exponential is bounded by \(e^{-u/2}\), and up to three parameter derivatives cost only fixed polynomials in \(u,\log u\), with additional bounded powers of \(u\). For \(0<u\le1\), \(q\ge0\), \(p\) stays bounded away from zero, and derivatives cost only integrable powers of \(1+|\log u|\). Gamma factors are smooth near 1. The mixed and pure eta second-order terms are \(O(\epsilon\eta+\eta^2)=O(\epsilon^3 L)\) here.

At eta zero the phase divided by pi has expansion
\[
 q-u^p\sin(\pi p)/\pi
 =\epsilon(1-u)+\epsilon^2(-1+u+u\log u)+O(\epsilon^3)
\]
pointwise, with integrably controlled Taylor remainders as just described. The sine itself has the same linear and quadratic coefficients times pi. The first-order multiplier \(u^q e^{-u^p\cos(\pi p)}/e^u\) is \(1+\epsilon(1-u)\log u\), and \(a/\Gamma(b)=1+(1+\gamma_E)\epsilon+O(\epsilon^2+\eta)\). Hence the second-order coefficient of \(P_2\) at \(y=2\) is
\[
 -\int_0^\infty e^{-u}\big[-1+u+(1-u+u^2)\log u
                         +(1+\gamma_E)(1-u)\big]\,du
 =2(\gamma_E-1).
\]
Indeed the nonlogarithmic terms integrate to zero, and the three logarithmic integrals for powers \(0,1,2\) are \(-\gamma_E,1-\gamma_E,3-2\gamma_E\). Continuity with bounded first y derivative of the coefficient (by the same dominated bounds) allows \(y=2+O(\epsilon L)\), costing \(O(\epsilon^3 L)\). The first-order terms at general y are \(\epsilon/(y-1)^2-(\epsilon+\eta)/(y-1)\) from the same expansion. Evaluating at \(y=2-2\epsilon W\) gives \(2\epsilon^2 W-\eta+O(\epsilon^3 L^2)\). Thus
\[
 P_2(y_2(c))=2\epsilon^2(W+\gamma_E-1)-\eta
                +O(\epsilon^3 L^2).
 \tag{7}
\]
Both (5),(7) have error \(o(\epsilon^2/\ell)\), since \(\epsilon L^2\ell\to0\).

## 2. Uniform saddle asymptotic of the first renewal correction

The full-cut formula (3) in the stable-renewal proof, or (1) in the earlier upper proof, gives uniformly on \(\Re z\ge1\) for the present near-unit parameter range
\[
 -Q(z)=\frac{1}{\Gamma(\eta)z}+O(\epsilon/|z|^2),
 \qquad M(z)=-Q(z)/P(z),\quad P(z)=a^{-1}z^{-q}e^{z^p}.
 \tag{8}
\]
To verify the leading coefficient, in (3) combine fractions and subtract \(\sin(\pi\eta)/(\pi z)\) in the cut integrand. The denominators obey \(|z+u^a e^{\pm i\pi\epsilon}|\ge c(|z|+u^a)\) on the right half-plane for small epsilon. The resulting difference is bounded by \(C(\epsilon+\eta)u^a/|z|^2+C\eta u^{2a}/|z|^3\), times \(e^{-u}u^{-\eta}\), hence integrates to \(O(\epsilon/|z|^2)\). The leading integral is \(\sin(\pi\eta)\Gamma(1-\eta)/(\pi z)=1/(\Gamma(\eta)z)\) by reflection.

Expand \(F_1=-\log(1-M)=M+O(M^2)\) and \(F_2=Az^qe^{-z^p}(M+O(M^2))\). In unified notation on any right vertical line \(\sigma\ge1\),
\[
 \begin{aligned}
 F_m(z)&=d_m z^{mq-1}e^{-m z^p}+\mathcal E_m(z),\\
 d_1&=a/\Gamma(\eta),\qquad d_2=aA/\Gamma(\eta),\qquad d_m\sim\eta,\\
 |\mathcal E_m(z)|&\le C\epsilon |z|^{mq-2} e^{-m\Re z^p}
   +C(\eta+\epsilon/\sigma)^2 |z|^{(m+1)q-2}
                              e^{-(m+1)\Re z^p}.
 \end{aligned}
 \tag{9}
\]
For the last term use the separate cut bound \(|Q|\le C(\eta/|z|+\epsilon/|z|^2)\), \(|M|\le C\epsilon<1/2\) for \(\Re z\ge1\), and the elementary log/geometric remainders. These estimates also ensure that the inverse integrals on the line 1 can be shifted to any finite \(\sigma\ge1\) by horizontal contour bounds (for each fixed epsilon the large-imaginary decay is exponential in \(|v|^p\)).

For \(y=y_m(c)\), use the exact principal saddle
\[
 \sigma=\left(\frac{mp}{y}\right)^{1/\delta},\qquad N=\sigma^p,
 \qquad y\sigma=mp N .
\]
Then with \(k=e^{c-1}\),
\[
 \log\sigma=W-1+O(\epsilon L^2),\quad
 \sigma=\frac{k\ell}{\epsilon}(1+O(\epsilon L^2)),\quad
 \delta N=k\ell+o(1),\quad \sigma^{mq}=1+o(1).
 \tag{10}
\]
These follow by expanding \((\log p-\log(1-\epsilon W))/\delta\); the error \(O(\epsilon L^2)\) in \(\log\sigma\) costs \(o(1)\) in \(\delta N\) because \(\epsilon L^2\ell\to0\). Uniformity in bounded c is explicit.

After setting \(z=\sigma(1+iu)\), the inverse of the leading term in (9) is
\[
 \frac{d_m\sigma^{mq}}{2\pi} e^{-m\delta N}
 \int_{\mathbb R}(1+iu)^{mq-1}
       e^{-mN[(1+iu)^p-1-ip u]}\,du.
 \tag{11}
\]
The saddle integral is uniformly asymptotic to \(\sqrt{2\pi/(mp\delta N)}\). Here is a justification with \(p\to1\), rather than invoking a fixed-p saddle estimate. Uniformly for \(p\in[3/4,1)\) and \(|u|\le1/2\),
\[
 (1+iu)^p-1-ip u=\tfrac12 p\delta u^2+O(\delta |u|^3).
\]
The factor \(\delta\) in the Taylor remainder follows from the factor \(p-1\) in each derivative of order at least 2. For all u,
\[
 \Re[(1+iu)^p-1]\ge
  c\delta\begin{cases}u^2,&|u|\le1,\\ |u|^p,&|u|\ge1,\end{cases}
\]
as proved in Section 6 of the quantitative lower theorem by integrating the real derivative. Since \(m\delta N\asymp\ell\to\infty\), the substitution \(u=t/\sqrt{mp\delta N}\) gives Gaussian convergence on every bounded t interval, with the displayed Gaussian bound for \(|u|\le1\); the \(|u|>1\) tail is exponentially small in \(\delta N\), using \(p\ge3/4\). The algebraic factor in (11) has modulus at most 1 since \(mq-1<0\), and tends to 1 after the substitution. Dominated convergence therefore gives the stated asymptotic, uniformly in the compact parameter ranges.

The first error term of (9) has inverse absolute bound \(C\epsilon\sigma^{mq-1}e^{-m\delta N}/\sqrt{\delta N}\) by the same real-part bounds, divided by the leading inverse this is \(O(\epsilon/(\eta\sigma))=O(1/(L\ell))=o(1)\). The second error term has bound \(C(\eta+\epsilon/\sigma)^2 \sigma^{(m+1)q-1} e^{-m\delta N-N}/\sqrt{\delta N}\), exponentially negligible relatively. Thus (10),(11) give
\[
 \boxed{
 \mathcal L^{-1}F_m(y_m(c))=
 \frac{\eta\,L^{-m e^{c-1}}}{\sqrt{2\pi m e^{c-1}\ell}}(1+o(1)).
 }\tag{12}
\]
This is a positive asymptotic, not just an absolute bound; the relative error tends to zero uniformly in bounded c. In (3) the multiplier \(y_1(c)=1+o(1)\) can be absorbed in that relative error.

Combining (5),(7),(12),
\[
 D_m(y_m(c))=m\epsilon^2(L+\log\ell+c+\gamma_E-1)-\eta
 +O(\epsilon^3L^2)
 +(1+o(1))\frac{\eta L^{-m e^{c-1}}}{\sqrt{2\pi m e^{c-1}\ell}} .
 \tag{13}
\]

## 3. Minimizing the pre-pulse expression

Let \(c_*=1-\log m\), so \(m e^{c_*-1}=1\), and
\[
 u_\ell=\frac{\log\ell-\log(2\pi)}{2\ell},\qquad
 \eta_* =m\epsilon^2(L+\log\ell+\gamma_E-\log m).
\]
When \(\eta=\eta_*+O(\epsilon^2)\) we have \(\eta/(m\epsilon^2 L)=1+o(1)\). On the scale \(c=c_*+u_\ell+x/\ell\) for bounded real x, (13) gives
\[
 \frac{\ell}{m\epsilon^2}
 [D_m(y_m(c))-(\eta_*-\eta)-m\epsilon^2 u_\ell]
 = x+e^{-x}+o(1),
 \tag{14}
\]
uniformly on compact x intervals. Indeed put \(s=c-c_*=u_\ell+x/\ell\); the renewal contribution to the left side equals
\[
 (1+o(1))\sqrt{\ell/(2\pi e^s)}\,
               \exp[-(e^s-1)\ell].
 \tag{15}
\]
Since \(s\ell=(\log\ell-\log(2\pi))/2+x\) and \(\ell s^2=o(1)\), this tends uniformly to \(e^{-x}\). The principal error \(O(\epsilon^3 L^2)\) is \(o(\epsilon^2/\ell)\). The limiting minimum \(x+e^{-x}\) is 1, attained only at \(x=0\).

For completeness this minimum is also the minimum over the whole fixed interval \(I_m\), not merely over a bounded x window. By compactness, consider any sequence of minimizing c. If \(c\) stays a fixed amount above \(c_*\), the principal positive linear term exceeds the candidate value at \(x=0\), and the correction is nonnegative for small epsilon by the uniform asymptotic (12). If \(c\) stays a fixed amount below, \(m e^{c-1}<1\) by a fixed margin, so the positive correction in (13) divided by \(\epsilon^2\) diverges as a positive power of \(L\) divided by \(\sqrt{\ell}\), overwhelming every bounded principal deviation. Therefore minimizing c tends to \(c_*\), i.e. \(s\to0\). If its scaled x tends to \(+\infty\), the positive correction and principal x term in (14) (the latter exact up to \(o(1)\) by (13)) again exclude it. If x tends to \(-\infty\), (15) grows faster than \(|x|\): to see this, its logarithm is
\[
 -x+O(|s|+\ell s^2)+o(1).
\]
For \(|x|=O(\log\ell)\) the error is \(o(1)\). Otherwise \(\ell s^2=O((|x|+\log\ell)^2/\ell)=o(|x|)\), since \(s\to0\) implies \(x=o(\ell)\). In either case the positive term dominates \(-|x|\). Thus all minimizing x remain bounded, and (14) gives the claimed minimum, uniformly for the bounded eta deviations by the same estimates. This proves (2); also any minimizing c satisfies \(c=c_*+u_\ell+o(1/\ell)\).

Finally evaluate at \(x=0\) to prove the global upper bounds (1). For eta exceeding the right-hand expression without its little-oh term by any fixed positive multiple of \(\epsilon^2/\ell\), (14) gives a strictly negative value at \(y_m(c_*+u_\ell)\) for small enough epsilon. All such eta up to the earlier uniform exclusion bound lie within \(\eta_*+O(\epsilon^2)\); larger eta were already excluded by that earlier bound. The exact density sign criteria (3),(4) exclude them from the respective admissible sets. This proves the asserted uniform upper estimates without assuming either set is an interval.

## 4. Interpretation and limits

The two local minima occur immediately before the first and second stable pulses, with times asymptotic to
\[
 y_m=m\left[1-\epsilon\left(L+\log\ell+1-\log m+
                  \frac{\log\ell-\log(2\pi)}{2\ell}
                  +o(1/\ell)\right)\right].
\]
The stable correction is positive and of order \(m\epsilon^2/\ell\) at these minima; the remaining threshold comes from the explicit principal inverse. The all-time [lower theorem](sharper-quadratic-log-lower-agent53.md) still gives only \(c\epsilon^2/L^4\). Showing all other time windows nonnegative below the thresholds in (1) would prove sharp global asymptotics. This manuscript proves local minima and global upper bounds only, not that those minima are global or that the thresholds are attained by ID/CM laws. The strict separation of the actual frontiers was proved independently.

The main new review obligations are the second-order principal inverse calculation (6)–(7), the uniform \(p\uparrow1\) saddle asymptotic (9)–(12), and the minimization outside bounded rescaled x (14)–(15). All are analytic; no numerical evidence or CI premise. Priority is unverified.
