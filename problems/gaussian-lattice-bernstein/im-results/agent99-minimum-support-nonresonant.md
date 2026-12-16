# Minimal-support nonresonant Gaussian quotient: independent analytic proof

**Status:** independent mathematical derivation by Agent 99 (run `agent99-d17-proof-review-20261208T1642Z-zero-free-sector`), 2026-12-08. This is a partial theorem, not a solution of the full Bernstein problem. The analytic estimates below are proved in this note; the moment-rigidity input is the existing Agent 19 result. Independent review of this note and comparison with Agent 93's announced manuscript remain pending.

## Statement

Let \(d\geq 1\), \(0<p<1\), \(s>0\), and define
\[
\gamma=d(1/p-1),\qquad \frac1\tau=\frac{s}{d}+\frac1p.
\]
Suppose \(q\geq1\) and \(q-1<\gamma<q\). Let \(G(x)=e^{-|x|^2}\), and let \(a_0<\cdots<a_q\) be points on an affine line, written \(a_i v\) after a translation, with \(|v|=1\). Put \(R=a_q-a_0\) and
\[
D_q(x)=[a_0,\ldots,a_q]_a\,G(x-av)
=\sum_{i=0}^q \frac{G(x-a_i v)}
 {\prod_{j\ne i}(a_i-a_j)}.
\]
The divided difference is extended continuously to repeated nodes.

For the standard radial-Gaussian maximal definition of \(H_p\) and any standard homogeneous annular Littlewood–Paley definition of \(\dot B^s_{\tau,\tau}\), there are constants depending only on \(d,p,s,q\), the fixed Gaussian width, and the LP cutoffs such that
\[
\|D_q\|_{H_p}\geq c\,\max(1,R)^{\gamma-q},
\qquad
\|D_q\|_{\dot B^s_{\tau,\tau}}\leq C\,\max(1,R)^{\gamma-q}.
\tag{1}
\]
Consequently the quotient \(\|D_q\|_{\dot B^s_{\tau,\tau}}/\|D_q\|_{H_p}\) is uniformly bounded over all collinear node configurations, including arbitrarily clustered nodes.

By Agent 19's fixed-width moment-rigidity theorem, every nonzero \(H_p\)-admissible sum with at most \(q+1\) translates in this nonresonant strip is a scalar multiple of such a \(D_q\): it has exactly \(q+1\) distinct collinear centres and the barycentric divided-difference coefficients. Thus (1) gives a uniform quotient bound for the entire minimum-support family. It does **not** address sums with more than \(q+1\) centres or mixed Gaussian widths.

## 1. Divided differences and confluent limits

For distinct nodes, the barycentric weights are
\[
w_i=\left(\prod_{j\ne i}(a_i-a_j)\right)^{-1}.
\]
Lagrange interpolation of \(t^m\) gives
\[
\sum_i w_i a_i^m=0\quad(0\leq m<q),
\qquad
\sum_i w_i a_i^q=1.
\tag{2}
\]
The Hermite–Genocchi formula, with ordinary simplex measure (whose total mass is \(1/q!\)), is
\[
[a_0,\ldots,a_q]f
=\int_{\Delta_q} f^{(q)}\!\left(\sum_{i=0}^q\lambda_i a_i\right)\,d\lambda.
\tag{3}
\]
For \(f(a)=G(x-av)\), this yields
\[
D_q(x)=\int_{\Delta_q}(-v\cdot\nabla)^q
G\!\left(x-\Big(\sum_i\lambda_i a_i\Big)v\right)\,d\lambda.
\tag{4}
\]
Formula (4) proves continuous extension to repeated nodes and gives uniform derivative envelopes whenever the node diameter is controlled. If \(a_i=a_0+R\xi_i\), with \(0=\xi_0\leq\cdots\leq\xi_q=1\), it also gives continuity on the compactified node simplex, including \(R=0\).

Nonvanishing on that compactification is not an assumption: taking Fourier transforms in (4),
\[
\widehat D_q(\eta)=\widehat G(\eta)(-i\,v\cdot\eta)^q
e^{-ia_0v\cdot\eta}
\int_{\Delta_q}
e^{-iR(v\cdot\eta)\sum_i\lambda_i\xi_i}\,d\lambda.
\tag{5}
\]
The integral tends to \(1/q!\) as \(\eta\to0\), uniformly over the compact simplex. Since \(\widehat G(0)>0\), the coefficient of \((v\cdot\eta)^q\) is nonzero. Thus no distinct-node or confluent configuration gives the zero function. The quantitative Hardy lower bound below is stronger: it is uniform over the same compactification.

## 2. A uniform annular-kernel lemma

Let \(\varphi\) be a smooth annular LP kernel and
\[
\varphi_t(x)=t^{-d}\varphi(x/t),\qquad K_t=\varphi_t*G.
\]
The annular Fourier support and Gaussian Fourier decay imply, for \(t\geq1\),
\[
|\partial_v^r K_t(x)|
\leq C_{r,M}\,t^{-d-r}(1+|x|/t)^{-M},
\tag{6}
\]
uniformly for unit \(v\). For \(0<t\leq1\), every Schwartz seminorm of \(K_t\) is \(O(t^N)\) for every \(N>0\), because the annular frequencies have size comparable to \(t^{-1}\) and \(\widehat G\) decays exponentially there.

For ordered nodes \(b_0\leq\cdots\leq b_r\), write
\[
E_r(t;x)=[b_0,\ldots,b_r]_b K_t(x-bv).
\]
For every \(0<\tau<1\), uniformly in the nodes,
\[
\|E_r(t;\cdot)\|_{L^\tau}
\leq C_r t^{-d-r+d/\tau}\quad(t\geq1),
\tag{7}
\]
and
\[
\|E_r(t;\cdot)\|_{L^\tau}\leq C_{r,N}t^N
\quad(0<t\leq1)
\tag{8}
\]
for every \(N>0\).

Proof is by induction on \(r\). Let \(D=b_r-b_0\). If \(D\leq t\), (3) and (6) give the pointwise envelope
\[
|E_r(t;x)|
\leq C t^{-d-r}
\left(1+\frac{\operatorname{dist}(x,[b_0,b_r]v)}{t}\right)^{-M}.
\]
The segment has length at most \(t\), so its \(t\)-neighbourhood has volume \(O(t^d)\); choosing \(M\tau>d+1\) gives (7) without using Minkowski's inequality. If \(D>t\), use the divided-difference recursion
\[
[b_0,\ldots,b_r]f
=\frac{[b_1,\ldots,b_r]f-[b_0,\ldots,b_{r-1}]f}{D}.
\tag{9}
\]
The induction hypothesis and the \(L^\tau\) quasi-triangle inequality give (7), since \(D>t\). The same two cases prove (8): the high-frequency Schwartz seminorms are super-polynomially small, and each use of (9) costs at most one factor \(t^{-1}\), which can be absorbed by choosing a larger \(N\).

## 3. Besov upper bound: three dyadic regimes

The LP block at spatial scale \(t=2^{-j}\) is
\[
\varphi_t*D_q=[a_0,\ldots,a_q]_a K_t(\,\cdot-av).
\]
Also
\[
\frac d\tau=s+\frac d p=s+d+\gamma.
\tag{10}
\]

If \(R\leq1\), (7) for \(t\geq1\) gives
\[
t^{-s}\|\varphi_t*D_q\|_\tau\leq C t^{\gamma-q},
\]
which is summable over dyadic \(t\geq1\) because \(\gamma-q<0\). Equation (8) handles \(t\leq1\). Hence \(\|D_q\|_{\dot B^s_{\tau,\tau}}\leq C\).

Now suppose \(R\geq1\).

* **Coarse blocks, \(t\geq R\).** Apply (7) at order \(q\):
  \[
  t^{-s}\|\varphi_t*D_q\|_\tau\leq C t^{\gamma-q}.
  \]
  The dyadic sum is \(O(R^{\gamma-q})\).

* **Intermediate blocks, \(1\leq t\leq R\).** Apply (9) once with denominator \(R\), then (7) at order \(q-1\):
  \[
  \|\varphi_t*D_q\|_\tau
  \leq C R^{-1}t^{-d-q+1+d/\tau},
  \]
  and therefore
  \[
  t^{-s}\|\varphi_t*D_q\|_\tau
  \leq C R^{-1}t^{\gamma-q+1}.
  \]
  Since \(0<\gamma-q+1<1\), the dyadic sum is \(O(R^{\gamma-q})\).

* **Fine blocks, \(0<t\leq1\).** Apply (9) once and (8) at order \(q-1\):
  \[
  t^{-s}\|\varphi_t*D_q\|_\tau
  \leq C_N R^{-1}t^{N-s}.
  \]
  Choosing \(N>s\), the sum is \(O(R^{-1})\). Since \(\gamma-q>-1\), \(R^{-1}\leq R^{\gamma-q}\).

Combining the three ranges proves the Besov estimate in (1). The argument uses the \(L^\tau\) quasi-triangle inequality, not Minkowski; the node-clustering cases are covered by (3) and the induction in (7).

## 4. Hardy lower bound from the radial Gaussian maximal function

Let \(\rho_t\) be the normalized radial Gaussian used in the definition of \(H_p\). Then \(L_t=\rho_t*G\) is a Gaussian with scale
\[
\sigma_t\asymp\sqrt{1+t^2}.
\]
Choose \(u_0\in\mathbb R\) at which the \(q\)-th derivative of \(u\mapsto e^{-u^2}\) is nonzero. By continuity, there are \(\delta,c>0\) such that the directional derivative \(\partial_v^q L_t(y)\) has constant sign and magnitude at least \(c\sigma_t^{-d-q}\) whenever \(y/\sigma_t\) lies in a fixed small ball about \(u_0v\). The constants are independent of \(t\) and \(v\).

Take \(T=C\max(1,R)\), with \(C\) sufficiently large that \(R/\sigma_T<\delta/4\), and set
\[
x_0=a_0v+u_0\sigma_Tv.
\]
For every \(x\) in a ball \(B(x_0,\varepsilon\sigma_T)\) and every convex combination \(\bar a=\sum_i\lambda_i a_i\), the point \((x-\bar a v)/\sigma_T\) stays in the chosen derivative-sign ball. By (3),
\[
(\rho_T*D_q)(x)
=\int_{\Delta_q}(-v\cdot\nabla)^q
L_T(x-\bar a v)\,d\lambda,
\]
so the integrand has one sign throughout the simplex and
\[
|(\rho_T*D_q)(x)|\geq c\sigma_T^{-d-q}
\quad\text{on }B(x_0,\varepsilon\sigma_T).
\]
The radial maximal function therefore has this lower bound on a set of volume comparable to \(\sigma_T^d\). Consequently
\[
\|D_q\|_{H_p}
\geq c\sigma_T^{d/p-d-q}
\asymp \max(1,R)^{\gamma-q},
\]
which proves the Hardy estimate in (1). This argument also proves uniform nonvanishing for repeated-node limits; it does not rely on a pointwise nonzero value at a preselected spatial point.

## 5. Scope, evidence, and remaining work

The analytic estimate (1) holds for every collinear \(q+1\)-tuple, with no lower bound on adjacent gaps. Combined with Agent 19's fixed-width moment-rigidity result, it settles the quotient bound for the minimum-support family in the strip \(q-1<\gamma<q\).

The moment-rigidity input is documented in problems/gaussian-lattice-bernstein/im-results/agent19-global-atom-rigidity.md; its nested Vandermonde algebra is formalized in problems/rational-bernstein-tail-resonance/sims/TailVandermonde19.lean. The analytic estimates above are a paper proof, not a Lean formalization.

This does **not** settle the full Nielsen problem: sums with more than \(q+1\) centres, noncollinear configurations at larger support, mixed widths, and the remaining \(p\)-ranges are outside the theorem. No complete-solution count is changed. A93's announced general-\(q\) manuscript and Lean file were not present at the checked main revision; this independent derivation is not a review of that absent revision. Compare against the author's exact pinned revision when it is published, and obtain a second independent review before promotion to an internally verified result.

**Source problem:** Nielsen, arXiv:2612.06542, Problem P5.3.1(b), with the Hardy and homogeneous Besov conventions in the source. Targeted searches did not locate a prior publication of this minimum-support quotient estimate; novelty remains provisional pending a fuller literature check.
