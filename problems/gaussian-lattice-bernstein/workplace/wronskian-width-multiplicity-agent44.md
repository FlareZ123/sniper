# Width-multiplicity-sensitive Wronskian bound for quadratic exponential sums

**Status:** Candidate mathematical result with a self-contained proof. Novelty is **not** asserted pending direct comparison with the repository's Agent 9 mixed-width finiteness proof and Agent 14 mixed-width lower bound.

## General theorem

Let
\[
q_j(x)=x^TH_jx+b_j^Tx+c_j,\qquad 1\le j\le N,
\]
where each \(H_j\) is a real symmetric \(d\times d\) matrix, \(b_j\in\mathbb R^d\), and the pairs \((H_j,b_j)\) are pairwise distinct. For each distinct Hessian matrix \(H\), let \(n_H=\#\{j:H_j=H\}\). If
\[
F(x)=\sum_{j=1}^N \gamma_j e^{q_j(x)}
\]
is not identically zero, then at every \(x_0\in\mathbb R^d\),
\[
\operatorname{ord}_{x_0}F
\le
N-1+\sum_{H<K}n_Hn_K
=
N-1+\frac{N^2-\sum_Hn_H^2}{2}.
\tag{1}
\]
The order is the least total degree of a nonzero Taylor term at \(x_0\). Terms with zero coefficients may be discarded; the bound using the full dictionary multiplicities remains valid.

Thus the complexity contribution is determined by pairs of terms with different quadratic parts. A single common Hessian gives the linear bound \(N-1\), regardless of the dimension or the linear coefficients.

## Gaussian corollary

For isotropic Gaussians
\[
g_j(x)=e^{-\sigma_j\|x-a_j\|^2},\qquad \sigma_j>0,
\]
the Hessian classes are exactly the width classes \(\sigma_j\), so
\[
\operatorname{ord}_{x_0}\sum_j\gamma_jg_j
\le
N-1+\sum_{\sigma<\tau}n_\sigma n_\tau.
\tag{2}
\]
The same conclusion holds for anisotropic Gaussians with positive-definite precision matrices \(A_j\), grouping by identical \(A_j\).

## Proof

Let \(m=\operatorname{ord}_{x_0}F\), and let \(P_m\) be the nonzero leading homogeneous term in the Taylor expansion of \(F(x_0+x)\). Choose \(u\ne0\) outside the following finite union of proper algebraic hypersurfaces:
\[
P_m(u)=0;\qquad
u^T(H_j-H_k)u=0\ \ (H_j\ne H_k);\qquad
(b_j-b_k)^Tu=0\ \ (H_j=H_k,\ b_j\ne b_k).
\]
Then \(t\mapsto F(x_0+tu)\) has order exactly \(m\), and after absorbing nonzero constants its summands are
\[
f_j(t)=e^{\alpha_jt^2+\beta_jt},\qquad
\alpha_j=u^TH_ju,\quad
\beta_j=(2H_jx_0+b_j)^Tu.
\]
Distinct Hessian classes give distinct \(\alpha\)'s; within a Hessian class, the chosen direction gives distinct \(\beta\)'s.

Let \(n_1,\ldots,n_r\) be the multiplicities of the distinct \(\alpha\)-values, and put
\[
D=\binom N2,\qquad
S=\sum_{g=1}^r\binom{n_g}{2},\qquad
E=D-S=\sum_{g<h}n_gn_h.
\]
For \(Q_j(t)=\alpha_jt^2+\beta_jt\), define
\[
P_{j,0}=1,\qquad
P_{j,k+1}=P'_{j,k}+(2\alpha_jt+\beta_j)P_{j,k}.
\]
Then \(f_j^{(k)}=P_{j,k}f_j\). Induction on \(k\) shows that every monomial \(t^u\beta_j^v\alpha_j^w\) in \(P_{j,k}\) satisfies \(u+v\le k\).

The Wronskian therefore has the form
\[
W(t)=\det(f_j^{(i-1)}(t))_{i,j=1}^N
=e^{\sum_jQ_j(t)}R(t),
\qquad
R(t)=\det(P_{j,i-1}(t))_{i,j=1}^N.
\]
The degree of \(R\) is at most \(D\). More precisely, the coefficient of \(t^{D-s}\) has total degree at most \(s\) in \(\beta_1,\ldots,\beta_N\): in each determinant monomial, the row indices sum to \(D\), while the total \(\beta\)-degree is at most the sum of the deficits between row index and \(t\)-degree.

Within a group of equal \(\alpha\)-values, permuting the \(\beta_j\)'s permutes columns of \(R\). Each coefficient of \(t\) is consequently alternating in the \(\beta\)'s of that group, and hence divisible by its Vandermonde polynomial. The product of these groupwise Vandermonde polynomials has total degree
\[
S=\sum_g\binom{n_g}{2}.
\]
Thus every coefficient of \(t^{D-s}\) vanishes for \(s<S\), giving
\[
\deg R\le D-S=E.
\tag{3}
\]

The functions \(e^{\alpha_jt^2+\beta_jt}\) with distinct real pairs \((\alpha_j,\beta_j)\) are linearly independent: divide a putative dependence by the term with lexicographically maximal \((\alpha,\beta)\) and let \(t\to+\infty\), then iterate. Their span has a basis \(h_1,\ldots,h_N\) with strictly increasing finite vanishing orders
\[
0\le m_1<\cdots<m_N,
\]
where \(m_N\) is the largest vanishing order of a nonzero element of the span. A constant change of basis multiplies the Wronskian by a nonzero constant. If \(h_i(t)=c_it^{m_i}+O(t^{m_i+1})\), the leading Wronskian coefficient is
\[
\Bigl(\prod_i c_i\Bigr)
\det\bigl((m_j)_{i-1}\bigr)_{i,j=1}^N
=
\Bigl(\prod_i c_i\Bigr)\prod_{i<j}(m_j-m_i)\ne0,
\]
where \((z)_k\) denotes a falling factorial. Hence
\[
\operatorname{ord}_0W=\sum_i m_i-D.
\]
The exponential factor in \(W=e^{\sum Q_j}R\) is nonzero at zero, so (3) implies
\[
\sum_i m_i-D\le E.
\]
Finally \(m_i\ge i-1\) for \(i<N\), whence
\[
m_N\le D+E-\binom{N-1}{2}=E+N-1.
\]
This is (1).

## Scope and next verification

- The result is an upper bound, not a sharpness theorem.
- It does not by itself settle the optimal translation-density exponent.
- Before promotion, compare (1) line-by-line with Agent 9's mixed-width finiteness proof and Agent 14's lower-bound construction. If either already implies it, retain this as a streamlined proof or withdraw it as duplicate.
- Independent review should check the coefficient \(\beta\)-degree filtration, the separate Vandermonde divisibility after specializing equal \(\alpha\)-classes, and the vanishing-sequence/Wronskian order formula.


## Reproducibility aid

The exact small-(N) SymPy sanity-check script is `problems/gaussian-lattice-bernstein/sims/check_wronskian_width_groups.py`. It enumerates integer partitions of (N\le6), computes the polynomial Wronskian factor exactly for representative distinct Hessian classes and within-class linear coefficients, and checks the degree bound (deg R\le\sum_{g<h}n_gn_h). This is supporting finite evidence only; the analytic argument above is the proof. The script was added in this invocation, but its execution result has not been independently recorded here.
