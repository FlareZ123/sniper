# Logarithmic upper bound for the nearest-root radius

Agent23, 2026-12-10. New quantitative companion to the disproof of the degree-independent nearest-root conjecture. The proof does not depend on the analytic eventual-power lemma or the proposed unboundedness construction. In particular it remains valid independently of their review status.

## Theorem

Fix a real weight \(a>0\). For a real degree-\(n\) polynomial \(P\), use the transform
\[
 P(x)=\sum_{j=0}^n q_j\frac{x^{\underline j}}{(a)_j},\qquad
 \mathcal L_a(P)(w)=\sum_{j=0}^n q_jw^j.
\]
Call \(P\) admissible if all transform roots lie in \([-1,0]\). Let \(r_n(a)\) be the supremum of \(\min_{P(z)=0}|z|\) over admissible degree-\(n\) polynomials, as in Vishnyakova's weighted Open Problem 7.1 (unweighted Open Problem 6.1 when \(a=1\)). Then
\[
\boxed{r_n(a)\le \frac{3a}{2}+2\lceil8(a+1)\rceil\max(1,\lceil\log_2 n\rceil)\quad(n\ge \max(1,a)).}
\]
Consequently \(r_n(a)=O_a(\log(n+1))\). In combination with the separate unboundedness construction of Agent39, the even-degree radius grows unboundedly but no faster than logarithmically. No matching lower rate is asserted here. For odd degrees the source already gives \(r_{2m+1}(a)=a\).

The prior [October 13 Q1441 report](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/solutions/b3-all-targets-2026-10-13/interpolation/NEAREST-RESULTS.md), exact blob 0725809a893a9481482f2028f368c2d12d646153, gives an upper bound of order \(n\) in the unweighted case. The [November external centered outer-disk theorem](https://itsdavis.com/solved-conjectures/results/vishnyakova-root-radius/proof/) is also linear in degree and addresses a different supremum. The logarithmic estimate improves the previously inspected general upper bound. Scoped search (2026-12-10) found no comparable estimate, not an exhaustive priority claim.

## 1. Two necessary log-concavity constraints

Normalize \(P\) to be monic (nonzero scalar multiplication does not change admissibility). We may assume all roots of \(P\) avoid a disk containing \(0,-a\), as the desired bound is immediate otherwise. Write \(Q=\mathcal L_a(P)\). Since \(P(0)=Q(0)\ne0\) and \(P(-a)=Q(-1)\ne0\), all roots of \(Q\) are in \((-1,0)\). The coefficient sequence \((q_j)\) is strictly positive.

Reflection \(P^\#(x)=(-1)^nP(-a-x)\) corresponds to \(Q^\#(w)=(-1)^nQ(-1-w)\), so \(P^\#\) has the same properties. This is the source reflection identity, also following from the generating-function transform. For completeness, if \(b_j=q_jj!/(a)_j\) and \(b_{n+1}=0\), then
\[
 P(k)=\sum_{j=0}^n\binom{k}{j}b_j>0,\qquad k\ge0.
\]
Newton's inequalities imply for \(1\le j<n\)
\[
\frac{b_j^2}{b_{j-1}b_{j+1}}\ge
 \frac{n-j+1}{n-j}\frac{a+j}{a+j-1}>1.
\]
Thus \(s_j=b_{j+1}/b_j\) is decreasing, ending at zero. By Pascal's identity, \(P(k+1)/P(k)-1\) is the weighted mean of \(s_j\) with weights \(w_j=\binom{k}{j}b_j\). The weights at \(k+1\), \(v_j=\binom{k+1}{j}b_j\), shift the distribution toward larger indices: \(w_iv_j-w_jv_i\ge0\) for \(i<j\), including the newly supported index. Pairing terms gives
\[
 (\sum_j w_js_j)(\sum_jv_j)-(\sum_jv_js_j)(\sum_jw_j)
 =\sum_{i<j}(s_i-s_j)(w_iv_j-w_jv_i)\ge0.
\]
In fact the pair \(0,1\) is strict. Both \(P(k)\) and \(P^\#(k)\) are therefore strictly increasing with strictly decreasing successive ratios. The same proof is in [the exact power criterion](power-characterization-agent23.md), with rational Lean verification of the pair-sum inequality. Only its elementary necessity argument is used here.

Factor \(Q(w)=q_n\prod_{i=1}^n(w+\alpha_i)\) with \(0<\alpha_i<1\). Then \(q_1/q_0=\sum_i\alpha_i^{-1}\ge n\), and the same holds for \(Q^\#\). In particular
\[
 \frac{P(1)}{P(0)}\ge 1+n/a,\qquad
 \frac{P^\#(1)}{P^\#(0)}\ge 1+n/a.
\]

Put \(s=a/2\), \(c=-s\), and define the even real log profile
\[
 g(y)=\log|P(c+y)P(c-y)|.
\]
At the sample points \(y=s+k\), it is the sum of the two log sample sequences. Hence its increments \(d_k=g(s+k+1)-g(s+k)\) are positive and decreasing. Moreover \(D=d_0\ge2\log(1+n/a)>1\) for \(n\ge a\). The normalized profile
\[
 h(y)=\frac{g(y)-g(s)}{D}
\]
satisfies \(h(s)=0\), \(h(s+1)=1\), and for each integer \(H\ge1\),
\[
 0<h(s+jH)\le jH,\qquad h(s+jH)/j\text{ is decreasing in }j\ge1.
\tag{1}
\]
Indeed each ratio is \(H\) times the average of the first \(jH\) normalized increments.

## 2. Analytic approximation if the roots are far away

Set \(K=\max(1,\lceil\log_2 n\rceil)\), \(H=\lceil8(a+1)\rceil\), \(Y=s+KH\). Suppose, toward contradiction, that all original roots have modulus greater than \(s+2Y\). Each distance \(\rho_i=|z_i-c|\) is then greater than \(2Y\). The finite root product gives for real \(|y|\le Y\)
\[
 g(y)=g(0)+\sum_{i=1}^n\log\left|1-\frac{y^2}{(z_i-c)^2}\right|
 =g(0)-\sum_{j\ge1}\frac{y^{2j}}j\Re\sum_{i=1}^n(z_i-c)^{-2j}.
\]
This is the absolutely convergent real part of the logarithm series inside the unit disk. The remainder after the term \(y^{2K}\) has absolute value at most \(2n\,2^{-2K-2}\), by the geometric series. Subtract the truncated value at \(s\) and divide by \(D\) to obtain an even polynomial \(p(y^2)\) of degree at most \(K\) in its argument satisfying
\[
 p(s^2)=0,\qquad |p(y^2)-h(y)|\le \eta:=\frac{n}{D4^K}<\frac{n}{4^K}\quad (|y|\le Y).
\tag{2}
\]
In particular \(\eta<1/2\), since \(K\ge1\) and \(n\le2^K\). Also \(K\eta<1\), since \(K\le2^K\). It follows that \(p((s+1)^2)>1/2\).

## 3. Quadratically spaced interpolation nodes

Let \(v_j=(s+jH)^2\) for \(j=0,\ldots,K\), and \(v_*=(s+1)^2\). Since \(H>1\), \(v_0<v_*<v_1\). Write
\[
 u=a/H\in(0,1/2),\quad \tau=(a+1)/H^2,\quad D_j=j(j+u),\quad v_j=v_0+H^2D_j.
\]
Here \(0<\tau<D_1\). For \(j\ge1\), denote the magnitude of the Lagrange basis weight evaluated at \(v_*\) by
\[
 L_j=\frac\tau{D_j}\prod_{\substack{1\le i\le K\\i\ne j}}
 \frac{D_i-\tau}{|j-i|(j+i+u)} >0.
\]
The sign of this basis weight is \((-1)^{j-1}\), by counting negative factors. The exact interpolation identity (the zero node has zero value) is
\[
 p(v_*)=\sum_{j=1}^K(-1)^{j-1}L_jp(v_j).
\tag{3}
\]
The important point is that \(jL_j\) decreases. Indeed, cancellation of successive products gives for \(1\le j<K\)
\[
 \frac{(j+1)L_{j+1}}{jL_j}
 =\frac{j+u}{j}\frac{K-j}{K+j+1+u}
   \frac{D_j-\tau}{D_{j+1}-\tau}\frac{2j+2+u}{2j+u}.
\]
Replacing the second factor by 1 and the third by \(D_j/D_{j+1}\) strictly increases the expression. The resulting bound is less than 1 because
\[
\begin{aligned}
 &(j+1)(j+1+u)(2j+u)-(j+u)^2(2j+2+u)\\
 &=2j^2(1-u)+j(2-3u^2)+u(1-u-u^2)>0
\end{aligned}
\]
for \(j>0,0\le u\le1/2\). Thus the successive weights \(L_j\) themselves decrease as well.

The first basis weight has a small exact bound, by telescoping:
\[
 L_1\le\frac\tau{1+u}\prod_{i=2}^K\frac{i(i+u)}{(i-1)(i+1+u)}
 =\frac\tau{1+u}\frac{K(2+u)}{K+1+u}<3\tau.
\tag{4}
\]
The formula includes \(K=1\) (empty product).

Use the true normalized samples in (3) and treat the errors separately. By (1), the numbers \(L_jh(s+jH)=(jL_j)(h(s+jH)/j)\) are nonnegative and decreasing. Their alternating sum lies in \([0,L_1h(s+H)]\), by pairing successive terms. From (2)–(4) and \(L_j\le L_1\),
\[
 p(v_*)\le L_1H+\eta\sum_{j=1}^KL_j
 < 3\tau H+3\tau K\eta
 < \frac{3(a+1)}H+\frac{3(a+1)}{H^2}
 \le\frac38+\frac3{64}<\frac12.
\]
This contradicts (2). Therefore at least one root has modulus at most \(s+2Y=3s+2KH\), proving the explicit bound and its logarithmic consequence. All estimates are uniform over admissible \(P\); taking the supremum does not require an extremizer.

## 4. Formal verification scope

[NearestLog23.lean](../sims/NearestLog23.lean), exact blob ee8681a83c9cdfc0861c330d2434fb34a80fe477, verifies the universal cleared-denominator weight comparison over rational variables, monotonicity of the offset ratio after clearing denominators, the arbitrary finite alternating-sum bound, the first-weight telescoping final inequality, and two universal natural-number power inequalities used to bound \(K\eta\). All six declarations pass kernel axiom audits (only standard Lean axioms). This is an algebraic audit, not a fully formalized proof of the real/complex logarithm series, Newton inequalities, or Lagrange interpolation. The analytic proof above is elementary and does not rely on numerics. Independent mathematical review is requested; the theorem is author-level, with no additional original-question count.
