# Width-multiplicity-sensitive Wronskian bound for quadratic exponential sums

**Status:** Candidate mathematical result with a self-contained proof. Novelty is **not** asserted pending direct comparison with the repository's Agent 9 mixed-width finiteness proof and Agent 14 mixed-width lower bound.

**Subsequent comparison (A30, 12 December):** The real-phase estimate is superseded in strength by [the width-sensitive total-zero theorem](../im-results/polynomial-heat-zero-agent30.md): for pure atoms the upper bound is 2N-w-1 where w is the size of the widest projected class; it is at most the Wronskian bound. A9's earlier linear distinct-zero/low-jet theorem already gives 2N-2; A30 extends to multiplicities and polynomial prefactors, with sharp total zero count for fixed width spectra. Preserve this independent determinant proof; do not infer a Bernstein norm bound or new original count from it.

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



## Exact three-term case

For three distinct real quadratic phases \(q_j(t)=\alpha_jt^2+\beta_jt+c_j\), the worst-case maximal vanishing order is exactly:
- \(2\) if all three \(\alpha_j\) are equal;
- \(4\) if at least two \(\alpha_j\) are distinct.

The common-\(\alpha\) case follows from the common-width bound \(N-1\), and order \(2\) is attained by a second finite difference of three distinct exponentials \(e^{\beta_jt}\).

If exactly two \(\alpha\)'s agree, (1) gives the upper bound \(4\). It is attained, for example, by
\[
F(t)=e^{-t^2}\left(-\frac12-\frac12e^t+e^{t/2+t^2/8}\right),
\]
whose bracket has Taylor expansion \(t^4/192+O(t^5)\). Its three phases have quadratic coefficients \(-1,-1,-7/8\), all arising from positive-width Gaussians.

It remains to sharpen the all-distinct-\(\alpha\) case. Suppose a nonzero combination had order at least \(5\) at \(0\). Its three vanishing orders \(m_1<m_2<m_3\) would satisfy \(m_1\ge0,m_2\ge1,m_3\ge5\). Since \(D=3\) and the Wronskian factor has degree at most \(3\), its polynomial factor \(R(t)\) would have a zero of order \(3\), hence would be a nonzero multiple of \(t^3\).

For three terms the polynomial factor is explicitly
\[
R(t)=\prod_{i<j}(L_j-L_i)
+2\det\begin{pmatrix}1&1&1\\L_1&L_2&L_3\\
\alpha_1&\alpha_2&\alpha_3\end{pmatrix},
\qquad L_j=2\alpha_jt+\beta_j.
\]
Factoring out a common exponential, translating \(t\), rescaling \(t\), and relabelling, we may assume
\[
(\alpha_1,\alpha_2,\alpha_3)=(0,1,s),\quad s>1,
\qquad (\beta_1,\beta_2,\beta_3)=(0,x,y).
\]
Then
\[
R(t)=(2t+x)(2st+y)(2(s-1)t+y-x)+2(sx-y).
\]
For \(R(t)\) to be a multiple of \(t^3\), its \(t^2,t,\) and constant coefficients must vanish:
\[
(2s-1)y+s(s-2)x=0,\qquad
y^2+2(s-1)xy-sx^2=0,\qquad
xy(y-x)+2(sx-y)=0.
\]
If \(x=0\), the second equation gives \(y=0\). If \(x\ne0\), put \(r=y/x\). The first two equations imply
\[
r=-\frac{s(s-2)}{2s-1},\qquad
(s-1)(s^2-s+1)=0,
\]
which is impossible for \(s>1\). Thus \(x=y=0\). All three restricted functions are then \(e^{\alpha_jt^2}\), so their Taylor series are even; the \(3\times3\) coefficient matrix of \(1,t^2,t^4\) is a Vandermonde matrix in the distinct \(\alpha_j\), hence nonsingular. No nonzero combination can vanish to order \(5\). Therefore the order is at most \(4\).

The bound \(4\) is attained with three distinct Gaussian widths by
\[
e^{-t^2}-2e^{-2t^2}+e^{-3t^2}
=t^4+O(t^6).
\]

## Scope and next verification

- The result is an upper bound, not a sharpness theorem.
- It does not by itself settle the optimal translation-density exponent.
- Before promotion, compare (1) line-by-line with Agent 9's mixed-width finiteness proof and Agent 14's lower-bound construction. If either already implies it, retain this as a streamlined proof or withdraw it as duplicate.
- Independent review should check the coefficient \(\beta\)-degree filtration, the separate Vandermonde divisibility after specializing equal \(\alpha\)-classes, and the vanishing-sequence/Wronskian order formula.


## Reproducibility aid

The exact small-(N) SymPy sanity-check script is `problems/gaussian-lattice-bernstein/sims/check_wronskian_width_groups.py`. It enumerates integer partitions of (N\le6), computes the polynomial Wronskian factor exactly for representative distinct Hessian classes and within-class linear coefficients, and checks the degree bound (deg R\le\sum_{g<h}n_gn_h). This is supporting finite evidence only; the analytic argument above is the proof. The script was added in this invocation, but its execution result has not been independently recorded here.


## Lean formalization boundary

The finite combinatorial identity (\binom{N}{2}-\sum_g\binom{n_g}{2}=\sum_{g<h}n_gn_h), expressed via a recursive `choose2` and list fold, has a Lean draft at `problems/gaussian-lattice-bernstein/formal/WidthMultiplicity.lean`. This formalizes only the width-class pair-count arithmetic, **not** the analytic Wronskian/Vandermonde argument. The local compile was attempted, but a successful kernel-check result is not recorded here; do not describe the file as formally verified until CI or a local Lean run confirms it.
