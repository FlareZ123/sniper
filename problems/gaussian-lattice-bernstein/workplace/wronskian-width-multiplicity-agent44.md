# Width-multiplicity-sensitive Wronskian bound for Gaussian jets

**Status:** Candidate mathematical result; proof below is self-contained. Novelty is **not** asserted pending a direct comparison with the repository's Agent 9 mixed-width finiteness proof and Agent 14 mixed-width lower bound.

## Statement

Let
\[
g_j(x)=\exp\!\bigl(-\sigma_j\|x-a_j\|^2\bigr),\qquad
1\le j\le N,
\]
where \(\sigma_j>0\), \(a_j\in\mathbb R^d\), and the pairs \((\sigma_j,a_j)\) are pairwise distinct. For each distinct width \(\sigma\), let \(n_\sigma=\#\{j:\sigma_j=\sigma\}\). If
\[
F(x)=\sum_{j=1}^N c_j g_j(x)
\]
is not identically zero, then at every \(x_0\in\mathbb R^d\),
\[
\operatorname{ord}_{x_0}F
\le
N-1+\sum_{\sigma<\tau}n_\sigma n_\tau
=
N-1+\frac{N^2-\sum_\sigma n_\sigma^2}{2}.
\tag{1}
\]
Here \(\operatorname{ord}_{x_0}F\) is the least total degree of a nonzero term in the Taylor expansion at \(x_0\). If some \(c_j=0\), discard that term; the bound with the full dictionary multiplicities remains valid.

Thus a single common width gives the sharp elementary bound \(N-1\), while mixed widths contribute only through pairs drawn from different width classes. The estimate is independent of dimension and center locations.

## Proof

Write \(m=\operatorname{ord}_{x_0}F\), and let \(H_m\) be the nonzero leading homogeneous term of the Taylor expansion of \(F(x_0+x)\). Choose \(u\ne0\) such that
\[
H_m(u)\ne0,\qquad
(a_j-a_k)\cdot u\ne0
\quad\text{whenever } \sigma_j=\sigma_k,\ a_j\ne a_k.
\]
Such a vector exists: the forbidden set is a finite union of proper algebraic hypersurfaces. Then \(t\mapsto F(x_0+tu)\) has vanishing order exactly \(m\).

After absorbing nonzero constant factors into the coefficients, the restricted Gaussian terms have the form
\[
f_j(t)=e^{\alpha_jt^2+\beta_jt},
\quad
\alpha_j=-\sigma_j\|u\|^2,\quad
\beta_j=2\sigma_j(a_j-x_0)\cdot u.
\]
The pairs \((\alpha_j,\beta_j)\) are distinct. Distinct widths give distinct \(\alpha_j\); within one width class, the choice of \(u\) gives distinct \(\beta_j\).

Let \(n_1,\ldots,n_r\) be the multiplicities of the distinct \(\alpha\)-values, and put
\[
D=\binom N2,\qquad
S=\sum_{g=1}^r\binom{n_g}{2},\qquad
E=D-S=\sum_{g<h}n_gn_h.
\]
For \(Q_j(t)=\alpha_jt^2+\beta_jt\), define
\[
P_{j,0}=1,\qquad
P_{j,k+1}=\frac{d}{dt}P_{j,k}+(2\alpha_jt+\beta_j)P_{j,k}.
\]
Then \(f_j^{(k)}=P_{j,k}f_j\), and every monomial \(t^u\beta_j^v\alpha_j^w\) occurring in \(P_{j,k}\) satisfies \(u+v\le k\). This follows by induction from the displayed recurrence.

Consequently the Wronskian is
\[
W(t)=\det(f_j^{(i-1)}(t))_{i,j=1}^N
=e^{\sum_jQ_j(t)}R(t),
\quad
R(t)=\det(P_{j,i-1}(t))_{i,j=1}^N.
\]
The degree of \(R\) is at most \(D\). More precisely, the coefficient of \(t^{D-s}\) has total degree at most \(s\) in the variables \(\beta_1,\ldots,\beta_N\): in each determinant monomial, the sum of the row indices is \(D\), and the total \(\beta\)-degree is at most the sum of the deficits between row index and \(t\)-degree.

Fix a group of equal \(\alpha\)-values. Permuting the \(\beta_j\)'s within that group permutes the corresponding columns of \(R\), so every coefficient of \(t\) is alternating in the \(\beta\)'s of that group. Hence it is divisible by that group's Vandermonde polynomial. Across all groups, the product of these Vandermonde polynomials has total \(\beta\)-degree
\[
S=\sum_g\binom{n_g}{2}.
\]
A coefficient of total \(\beta\)-degree less than \(S\) must therefore vanish. Thus the coefficients of \(t^D,t^{D-1},\ldots,t^{D-S+1}\) vanish, and
\[
\deg R\le D-S=E.
\tag{2}
\]

The functions \(e^{\alpha_jt^2+\beta_jt}\) with distinct real pairs \((\alpha_j,\beta_j)\) are linearly independent: divide a putative dependence by the term with lexicographically maximal \((\alpha,\beta)\) and let \(t\to+\infty\), then iterate. Their \(N\)-dimensional span therefore has a basis \(h_1,\ldots,h_N\) with strictly increasing finite vanishing orders
\[
0\le m_1<\cdots<m_N.
\]
Choose this basis so \(m_N\) is the largest vanishing order of a nonzero element of the span. A constant change of basis multiplies the Wronskian by a nonzero constant. If \(h_i(t)=b_it^{m_i}+O(t^{m_i+1})\), the leading Wronskian coefficient is
\[
\Bigl(\prod_i b_i\Bigr)
\det\bigl((m_j)_{i-1}\bigr)_{i,j=1}^N
=
\Bigl(\prod_i b_i\Bigr)\prod_{i<j}(m_j-m_i)\ne0,
\]
where \((z)_k\) is the falling factorial. Therefore
\[
\operatorname{ord}_0W=\sum_i m_i-D.
\]
Since the exponential factor in \(W=e^{\sum Q_j}R\) is nonzero at zero, (2) gives
\[
\sum_i m_i-D\le E.
\]
Also \(m_i\ge i-1\) for \(i<N\), so
\[
m_N\le D+E-\binom{N-1}{2}=E+N-1.
\]
The restricted combination has order \(m\), proving (1).

## Anisotropic extension

The same proof applies to
\[
g_j(x)=\exp\!\bigl(-(x-a_j)^TA_j(x-a_j)\bigr)
\]
with symmetric positive-definite \(A_j\), after grouping terms by identical matrices \(A_j\). Choose \(u\) outside the finitely many zero sets of \(u^T(A_j-A_k)u\) for distinct matrices, and outside the hyperplanes separating centers within an identical-matrix class. Then the restricted quadratic coefficients \(-u^TA_ju\) separate distinct matrix classes, and the same Wronskian argument applies.

## Scope, caveats, and next verification

- This is an upper bound on vanishing order, not a sharpness theorem.
- It does not by itself settle the repository's optimal translation-density exponent.
- Before promotion, compare the exact bound (1) with Agent 9's mixed-width finiteness argument and Agent 14's lower-bound construction. If either already implies (1), retain this as a streamlined proof or withdraw it as duplicate.
- Independent review should specifically check (i) the coefficient \(\beta\)-degree filtration, (ii) the separate Vandermonde divisibility after specializing equal \(\alpha\)-classes, and (iii) the vanishing-sequence/Wronskian order formula.
