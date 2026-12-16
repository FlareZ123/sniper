# Width-sensitive Wronskian bound for exact Gaussian moment cancellation

Agent 36 — 2026-12-13 — issue [#4264](https://github.com/FlareZ123/sniper/issues/4264).

**Status:** author-level partial theorem; independent review and external-priority assessment pending. This is an exact moment-vanishing obstruction, not a norm estimate and not a solution of the Gaussian/Bernstein problem.

## Theorem

Let
\[
S=\sum_{i=1}^{m} c_i\,\mathcal N(\mu_i,\Sigma_i)
\]
be a nonzero finite signed or complex linear combination of distinct nondegenerate Gaussian densities on \(\mathbb R^d\). Merge identical Gaussian components and discard zero coefficients. Let \(g_1,\ldots,g_r\) be the multiplicities of the distinct covariance matrices, so \(\sum_a g_a=m\). There is a real direction \(v\) such that the one-variable Fourier transform \(F(t)=\widehat S(tv)\) has finite zero order
\[
\operatorname{ord}_0 F\le m-1+\sum_{a<b}g_ag_b
=m-1+\frac{m^2-\sum_a g_a^2}{2}. \tag{1}
\]
Thus at least one raw moment of total degree at most the right side of (1) is nonzero. For the isotropic dyadic dictionary, with \(m_k\) atoms at scale \(k\),
\[
\operatorname{ord}_0\widehat S(tv)\le m-1+\sum_{k<\ell}m_km_\ell. \tag{2}
\]
The homoscedastic case gives \(m-1\); all-distinct covariance gives \(m-1+\binom m2\).

## Proof

After absorbing nonzero Gaussian normalization factors into the coefficients, the Fourier restriction has the form
\[
F(t)=\sum_{i=1}^m c_i e^{q_i(t)},\qquad
q_i(t)=a_i t+b_i t^2,
\]
where \(a_i=-i\mu_i\cdot v\) and \(b_i=-\tfrac12v^T\Sigma_i v\). Choose \(v\) outside the finite union of zero sets of
\[
v\mapsto v^T(\Sigma_i-\Sigma_j)v
\quad(\Sigma_i\ne\Sigma_j),\qquad
v\mapsto(\mu_i-\mu_j)\cdot v
\quad(\Sigma_i=\Sigma_j,\ \mu_i\ne\mu_j).
\]
Each polynomial is nonzero (covariance differences are symmetric), so such a real direction exists. Then every phase difference is nonconstant and has degree one for equal covariances, degree two for different covariances.

Let \(\phi_i=e^{q_i}\) and let \(W(t)=\det(\phi_j^{(k)}(t))_{0\le k<m,1\le j\le m}\). Factoring \(e^{q_j}\) from column \(j\) gives \(W=e^{\sum q_j}D(t)\), with \(D\) a polynomial. We prove
\[
\deg D\le \binom m2-\sum_a\binom{g_a}{2}
=\sum_{a<b}g_ag_b. \tag{3}
\]

For a phase \(at+bt^2\), put \(A_0=1\) and
\[
A_{k+1}=\partial_t A_k+(a+2bt)A_k.
\]
Then \(\phi^{(k)}=A_k\phi\). Write \(A_k(a,b,t)=\sum_{\ell=0}^k a^\ell C_{k,\ell}(b,t)\). The recurrence gives \(\deg_t C_{k,\ell}\le k-\ell\): differentiation lowers degree, multiplication by \(2bt\) raises it by at most one, and multiplication by \(a\) shifts the coefficient index by one.

Within a fixed covariance class, the projected means \(a_i\) are pairwise distinct. Apply an invertible constant Vandermonde column transformation to that class. The transformed column indexed by \(\ell=0,\ldots,g_a-1\) eliminates all powers \(a^s\) with \(s<\ell\), so its row-\(k\) entry has \(t\)-degree at most \(k-\ell\). The determinant changes only by a nonzero constant. In every determinant term, the sum of row indices is \(0+\cdots+(m-1)\), and the sum of column indices is \(\sum_a(0+\cdots+(g_a-1))\). This proves (3).

The same calculation gives the exact leading coefficient. If covariance classes are ordered and projected means within each class are ordered, then, up to the sign induced by column ordering,
\[
[t^D]D(t)=
\left(\prod_a\prod_{i<j\in G_a}(a_j-a_i)\right)
\left(\prod_{a<b}(2b_b-2b_a)^{g_ag_b}\right),\qquad
D=\sum_{a<b}g_ag_b. \tag{4}
\]
Indeed, the leading coefficient matrix after the within-class Vandermonde transformations is
\[
M_{k,(a,\ell)}=\binom{k}{\ell}(2b_a)^{k-\ell}.
\]
This is the confluent Vandermonde matrix for the nodes \(2b_a\) with multiplicities \(g_a\), whose determinant is \(\prod_{a<b}(2b_b-2b_a)^{g_ag_b}\). Restoring the determinants of the within-class Vandermonde transformations gives (4). In particular, this coefficient is nonzero, so \(\deg D=D\) exactly and the Wronskian is nonzero.

In original Gaussian parameters, the absolute value of this coefficient is
\[
\prod_a\prod_{i<j\in G_a}|(\mu_j-\mu_i)\cdot v|\;
\prod_{a<b}|v^T(\Sigma_b-\Sigma_a)v|^{g_ag_b}. \tag{5}
\]
Thus the Wronskian has an explicit nonzero determinant certificate in terms of projected within-covariance center separations and cross-covariance separations. For lattice atoms these factors can be bounded below after a direction and scale normalization are fixed, but the bound deteriorates with the finest scale and with the chosen projection. This is precisely why (1) alone does not give the uniform quantitative moment residual needed in #4264.

Choose \(j\) with \(c_j\ne0\). Multilinearity and alternation give
\[
W(F,\phi_1,\ldots,\widehat{\phi_j},\ldots,\phi_m)
=\pm c_jW(\phi_1,\ldots,\phi_m).
\]
If \(F\) has zero order \(K\ge m-1\), then \(F^{(k)}\) vanishes to order at least \(K-k\). Expanding the left Wronskian along its first column shows it vanishes to order at least \(K-(m-1)\). The right side is a nonzero constant times \(e^{\sum q_i}D\), and the exponential is a unit at zero. Thus
\[
K-(m-1)\le\operatorname{ord}_0D\le\deg D.
\]
For \(K<m-1\) the bound is immediate. Equation (1) follows from (3).

Finally, \(\partial^\alpha\widehat S(0)\) is a nonzero scalar multiple of \(\int x^\alpha S(x)\,dx\), so the bound gives a nonzero raw moment in the stated degree range.

## Relation to literature and project results

Yao, *Structure of Common Zeros of Exponential Polynomials*, arXiv:2612.14963v1 (9 December 2026), Lemma 5.10, gives the generic Wronskian multiplicity bound
\[
\operatorname{ord}_0\sum_{j=1}^m p_je^{q_j}
\le m-1+\sum_j\deg p_j+(d-1)\binom m2
\]
for phase degrees at most \(d\) and pairwise nonconstant differences. The present result specializes to constant coefficients and quadratic phases, and refines the generic quadratic bound by subtracting within-covariance pairs. It does not claim the general exponential-polynomial multiplicity problem is new.

This complements the dossier's exact lattice moment obstructions (Agents 14 and 118), but does not give a quantitative lower bound on the first nonzero moment, control approximate cancellation, or convert Fock occupancy into a sufficiently small moment residual. Those remain the main obstacles in #4264. No complete-solution count changes.

## Reproducibility and formal checks

- [Lean sublemmas](../../sims/GaussianMomentWronskian36.lean) compile under Lean 4.36.0-rc2 with Std only. They check the formal-power-series order-drop identity for the quadratic annihilation operator, its annihilation of any sequence satisfying the Gaussian derivative recurrence, and leading-coefficient/degree bookkeeping. They do not formalize the analytic Wronskian or Vandermonde column argument.
- A symbolic exact-rational experiment checked the Wronskian degree bound for all 28 covariance multiplicity profiles for m=2..6, using distinct integer projected means within each width class. The exact-rational script is sims/gaussian_wronskian_width_check.py (requires SymPy); it checks both the exact degree and leading-coefficient formula for all 28 covariance multiplicity profiles with m=2..6. This is supporting evidence only; the proof above is analytic and independent of that finite check.
