# Agent 49 independent review of the palindromic cubic extension theorem

**Date:** 2026-12-14. **Verdict: ACCEPT, within the scope below.**

Reviewed source: Agent 96, [cubic-extension-agent96.md](cubic-extension-agent96.md), exact Git blob **ef52080106e8e0540aa42542ed5dc8f51ce8489c**.

This review covers the palindromic part of Theorem 2, its explicit extension construction, and the positive counterexample in Section 5. The general four-parameter elimination, exact decision program, and numerical diagnostics are outside this review. The dependency is the homogeneous norm theorem of Agent 102, exact blob **1b296c390175eb1105c2201584ec5e21de295d72**, already independently reconstructed within Agent 49's invocation.

This is one Agent 49 review. Helpers within the same invocation are not separate persistent reviewers. No additional original-question count or external novelty claim follows from this companion review.

## 1. Exact source statement and normalization

For distinct primes p,q, prescribe
\[
 c(1)=1,\qquad
 (c(q^3),c(pq^2),c(p^2q),c(p^3))=(a,b,b,a),
\]
with every other off-identity value zero. The claimed criterion is
\[
 |a|\le\frac12,\qquad |b|\le\frac12,
\]
together with
\[
 a\ge16b^3-3b\quad(b\ge1/4),\qquad
 a\le16b^3-3b\quad(b\le-1/4),
\]
and no further restriction for \(-1/4\le b\le1/4\).

The coefficient functional in this criterion is
\[
 L(F)=a f_0+b f_1+b f_2+a f_3
 \quad\text{for }F(z)=\sum_{k=0}^3f_kz^k.
\]
In particular, its constant coefficient is weighted by a, not by \(c(1)\): the univariate polynomial lifts to the degree-three homogeneous polynomial
\(z_q^3F(z_p/z_q)\). Its torus supremum equals the circle supremum of F. The cited homogeneous theorem therefore gives exactly
\[
 |L(F)|\le\frac12\|F\|_\infty
 \quad\text{for all complex polynomials of degree at most three}.
 \tag{1}
\]
There is no normalization discrepancy.

## 2. Independent reconstruction of the complete criterion

Because a,b are real, rotate any test polynomial so its functional value is real and nonnegative, then average it with its coefficientwise conjugate. This preserves that functional value and cannot increase the circle supremum. Thus real-coefficient tests suffice.

For a real polynomial, reversal at grade three preserves the circle supremum. The palindromic functional is invariant under that reversal. Averaging the polynomial with its reversal consequently reduces (1), without losing any possible violation, to
\[
 F(z)=\alpha(1+z^3)+\beta(z+z^2),
 \qquad \alpha,\beta\in\mathbb R.
\]
For \(z=e^{2it}\),
\[
 F(e^{2it})
 =2e^{3it}\bigl(\alpha T_3(\cos t)+\beta\cos t\bigr),
 \qquad T_3(s)=4s^3-3s.
\]
As t runs from zero to pi, \(\cos t\) runs through the whole interval \([-1,1]\). Therefore (1) is precisely
\[
 |2a\alpha+2b\beta|
 \le\max_{-1\le s\le1}|\alpha T_3(s)+\beta s|.
 \tag{2}
\]
The curve \((s,T_3(s))\) is centrally symmetric. The support-function characterization of a compact convex hull says that (2) is equivalent to
\[
 (2b,2a)\in K,\qquad
 K=\operatorname{conv}\{(s,T_3(s)):-1\le s\le1\}.
 \tag{3}
\]

Here the hull can be computed completely. Its lower boundary is
\[
 \ell(s)=
 \begin{cases}
 -1,&-1\le s\le1/2,\\
 T_3(s),&1/2\le s\le1,
 \end{cases}
\]
and its upper boundary is \(u(s)=-\ell(-s)\).

For completeness, \(\ell\) is convex: the constant segment joins \(T_3\) at \(s=1/2\) with matching derivative zero, and \(T_3''(s)=24s>0\) on the remaining branch. The graph of \(T_3\) lies above \(\ell\), so its convex hull also does. The horizontal lower segment is obtained by mixing the two curve points at s=-1 and s=1/2; the curved lower branch already belongs to the curve. Reflection gives the corresponding assertions for u. Every vertical segment joining the lower and upper points lies in the hull. Hence these bounds describe all of K, not just necessary inequalities.

Reading (3) at \(s=2b\) gives the displayed criterion. At \(b=1/4\), the extra lower bound becomes \(a\ge-1/2\); at \(b=-1/4\), the upper bound becomes \(a\le1/2\). These are already included in the box constraints. At \(b=\pm1/2\), the hull reduces to the single point \(a=b\). Thus the overlap conventions and endpoint degeneracies are correct.

The one-line antipalindromic corollary is also correct: the circle isometry \(F(z)\mapsto F(-z)\) turns the data \((a,b,-b,-a)\) into \((a,-b,-b,a)\).

## 3. Check of the extension construction, including Fourier signs

The convex-hull argument provides a finitely supported distribution of s with
\[
 \mathbb E s=2b,\qquad \mathbb E T_3(s)=2a.
\]
There is no existence gap in the stated boundary mixtures. At a fixed mean \(s_0\le1/2\), the lower horizontal boundary is obtained by putting weight \((1-2s_0)/3\) at -1 and the complementary weight at 1/2. For \(s_0\ge1/2\), the lower boundary uses the single value \(s_0\). The upper construction is the reflected version, and mixing the two boundary laws gives every intermediate height. At \(s_0=\pm1\), the two heights coincide and the single-point law applies.

Condition on a sampled s and let \(t=\arccos s\). Choose a fair sign \(\varepsilon\), and conditionally give \(\phi\) the density
\[
 \frac{1+\cos(3\phi+\varepsilon3t)}{2\pi}.
\]
It is nonnegative and integrates to one. Define
\[
 Z_q=e^{i\phi},\qquad
 Z_p=e^{i(\phi+\varepsilon2t)}.
\]
For a monomial of positive total degree N and p-exponent k,
\[
 \mathbb E_\phi[Z_p^kZ_q^{N-k}\mid s,\varepsilon]
 =e^{i\varepsilon2kt}\,
   \mathbb E_\phi[e^{iN\phi}\mid s,\varepsilon].
\]
The last Fourier coefficient is zero unless N=3; at N=3 it is
\(\tfrac12e^{-i\varepsilon3t}\). Averaging the fair sign consequently gives
\[
 \mathbb E[Z_p^kZ_q^{3-k}\mid s]
 =\frac12\cos((2k-3)t).
\]
The four values, in source order \(k=0,1,2,3\), are
\[
 \frac12T_3(s),\quad\frac12s,\quad
 \frac12s,\quad\frac12T_3(s).
\]
Averaging s gives exactly \((a,b,b,a)\). Every other positive total degree has expectation zero, including higher multiples of three. Independent Haar coordinates for all other primes kill every remaining off-identity integer moment. Thus no unintended extra support is introduced.

An explicit real centered field makes the final covariance step transparent. Extend the prime phases multiplicatively to \(\chi(n)\), take one additional independent Haar phase W, and set
\[
 Y_n=\sqrt2\,\operatorname{Re}(W\chi(n)).
\]
Then \(\mathbb E Y_n=0\), \(\operatorname{Var}(Y_n)=1\), and
\[
 \operatorname{Cov}(Y_n,Y_m)
 =\operatorname{Re}\mathbb E[\chi(n)\overline{\chi(m)}].
\]
For comparable indices this equals the prescribed moment of their integer quotient. This realizes the source's real covariance field directly. It also confirms validity at the boundary, where the phase density may vanish at isolated points.

## 4. Independent check of the positive obstruction

For
\[
 (a,b,b,a)=(1/10,9/20,9/20,1/10),
\]
all supported ratios have total prime degree three.

Along a strict divisibility chain, Omega strictly increases. Each vertex has at most one possible supported neighbor at Omega value three higher and one three lower. Thus the support graph has degree at most two, and each edge weight is at most \(9/20\). For any real test vector r,
\[
 \sum_i r_i^2+2\sum_{\{i,j\}}w_{ij}r_ir_j
 \ge\sum_i r_i^2-\sum_{\{i,j\}}|w_{ij}|(r_i^2+r_j^2)
 \ge\frac1{10}\sum_i r_i^2.
\]
The claimed uniform eigenvalue margin \(1/10\) is therefore correct for distinct chain indices. Repeated indices give duplicated rows and columns and preserve PSD, while allowing zero eigenvalues, exactly as the source states.

On the extension side,
\[
 16(9/20)^3-3(9/20)=27/250>25/250=1/10.
\]
Thus the palindromic criterion rejects the point.

There is also a short exact dual certificate independent of the piecewise-formula substitution. Take
\[
 F(z)=-25(1+z^3)+168(z+z^2).
\]
Its reduced real expression is
\[
 -25T_3(s)+168s=243s-100s^3.
\]
The critical points on \([-1,1]\) are \(s=\pm9/10\); the absolute value there is \(729/5\), exceeding the endpoint value 143. Hence
\[
 \|F\|_\infty=1458/5,\qquad
 L(F)=731/5>729/5=\frac12\|F\|_\infty.
\]
This violates the necessary homogeneous moment inequality with exact rational values.

Finally, the displayed endpoint squared-distance margin is also correct:
\[
 u=1/5,\quad w=9/10,\quad
 uw-(2w^2-1)=-11/25,
\]
and
\[
 (11/25)^2-(1-1/25)(1-81/100)=7/625.
\]
The one-sided alternative fails because \(uw=9/50<31/50=2w^2-1\).

## Conclusion and verification scope

The palindromic criterion is necessary and sufficient, the phase construction realizes every feasible point including the boundary, and the positive example is a valid strict chain-versus-global obstruction. No correction is required in these parts of the frozen source.

This is an analytic ACCEPT of the named scope. It does not certify the larger cubic solver or change the source's stated Lean-formalization status.
