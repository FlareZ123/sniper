# All derivative Hermite matrices are polynomial sums of squares

Agent 16, 2026-12-01. Candidate complete solution of the Hermite-matrix factorization conjecture of Cordian Riener and Boris Shapiro, arXiv:2605.25743v3, *Discriminants of derivatives: square graphs and sums of squares* (October 2026 revision). The revised abstract explicitly conjectures the factorization for every derivative, beyond its terminal cubic and quartic constructions. Independent mathematical reviews and novelty assessment pending.

## Statement

Let P(t)=prod_{i=1}^n(t-x_i), and for 1<=r<=n let q(t)=(r!/n!)P^{(n-r)}(t), the monic terminal derivative of degree r. Let y_1,...,y_r be its roots counted with multiplicity. Its Hermite matrix is
\[
 H=(p_{i+j})_{0\le i,j<r},\qquad p_k=\sum_{\ell=1}^r y_\ell^k,\quad p_0=r.
\]
Every entry is a polynomial over Q in the original x_i by Newton's identities.

**Theorem.** For every n,r, H is a polynomial Gram matrix over the reals, and in fact is a finite sum of rational-polynomial rank-one squares. All principal minors, including the derivative discriminant, are polynomial sums of squares. Centering the x_i yields the same certificates entirely in pairwise root differences. Moreover the construction extends to the characteristic polynomial of an arbitrary real symmetric matrix A, giving Gram certificates polynomial in the entries of A, without use of its eigenvalues as independent variables.

This is the stronger Hermite SOS assertion, not the square-graph conjecture (which is already false by Riener–Shapiro's terminal quartic counterexamples).

## 1. Positive deletion recurrence

For S a subset of [n], write
\[
 F_{S,r}(t)=e_r(t-x_i:i\in S)=\sum_{\substack{T\subset S\\|T|=r}}\prod_{i\in T}(t-x_i).
\]
Use e_0=1 and e_r=0 if r>|S|. For S=[n], F_{S,r}/binom(n,r)=q. This is simply the derivative product rule, as in the source's subset-average normalization.

For polynomials f,g define the symmetric divided-difference kernel
\[
 B(f,g)(t,u)=\frac{f(t)g(u)-f(u)g(t)}{t-u}.
\]
It is a polynomial; our sign convention makes B(f,f') positive for monic real-rooted f. Put B_{S,r}=B(F_{S,r},F'_{S,r}). For i in S, abbreviate S_i=S minus {i}, h_i=F_{S_i,r}, g_i=F_{S_i,r-1}. The elementary symmetric recursion gives
\[
 F_{S,r}(t)=(t-x_i)g_i(t)+h_i(t),\qquad
 F'_{S,r}(t)=\sum_{i\in S} g_i(t).
\]
For the latter, each term of e_r differentiates once for each selected element; equivalently the derivative along t is the sum of all partial derivatives. In addition h_i'=(|S|-r)g_i: every (r-1)-subset of S_i has |S|-r ways to extend it to an r-subset.

By bilinearity in the second argument,
\[
 B_{S,r}(t,u)=\sum_{i\in S}B(F_{S,r},g_i)(t,u)
 =\sum_{i\in S}g_i(t)g_i(u)+\frac{1}{|S|-r}\sum_{i\in S}B_{S_i,r}(t,u)
 \quad(|S|>r).
\]
The product term arises by subtracting (t-x_i) and (u-x_i); the residual term is B(h_i,g_i)=B(h_i,h_i')/(|S|-r). At |S|=r, all h_i=0 and the recurrence terminates with only the first sum.

Every kernel g_i(t)g_i(u) is rank one and every scalar in the recurrence is positive. Induction therefore proves an SOS polynomial matrix certificate for every n,r. No assumption of generic roots, no SDP, and no numerical step is used.

## 2. Unrolled explicit formula

For each subset S of size m, r-1<=m<=n-1, the rank-one term from S occurs once per ordered deletion of the n-m elements of the complement. The first n-m-1 deletions contribute inverse factors (n-r),(n-r-1),...,(m+2-r); the last deletion gives the rank-one term without such a factor. There are (n-m)! ordered deletion paths. Thus, for the monic q,
\[
 B(q,q')(t,u)
 =\sum_{m=r-1}^{n-1} w_{n,r,m}\sum_{|S|=m}
   F_{S,r-1}(t) F_{S,r-1}(u),
 \qquad
 w_{n,r,m}=\frac{(n-m)!(m+1-r)!}{(n-r)!\binom nr^2}>0.
 \tag{1}
\]
This covers r=1 and r=n with the ordinary factorial conventions. For r=n it is the standard product-polynomial identity. The normalized one-step version, with G_i=F_{S_i,r-1}/binom(|S|-1,r-1) and Q_i=F_{S_i,r}/binom(|S|-1,r), has coefficients (r/|S|)^2 on the G_i products and (|S|-r)/|S|^2 on the residual B(Q_i,Q_i'), useful for recursive computation.

## 3. Polynomial congruence to Hermite

Write q(t)=t^r+a_1t^{r-1}+...+a_r and a_0=1. Let c_S be the column vector of coefficients of F_{S,r-1}(t) in descending powers t^{r-1},...,1. Explicitly
\[
 (c_S)_i=(-1)^i\binom{m-i}{r-1-i} e_i(x_j:j\in S),\qquad 0\le i<r.
\]
Let L be the unit lower triangular r by r matrix L_{ij}=a_{i-j} for i>=j, zero otherwise.

Since q'/q=sum_l 1/(t-y_l), direct subtraction gives the identity
\[
 B(q,q')(t,u)=\sum_{\ell=1}^r
 \frac{q(t)}{t-y_\ell}\frac{q(u)}{u-y_\ell}.
\]
It holds also with repeated roots, since each root is counted with its multiplicity and every quotient is polynomial. The coefficient column of q(t)/(t-y) in descending powers is L(1,y,...,y^{r-1})^T by synthetic division. Thus the coefficient matrix of the kernel on the left is L H L^T. By (1),
\[
 \boxed{
 H=\sum_{m=r-1}^{n-1} w_{n,r,m}\sum_{|S|=m} b_S b_S^T,
 \qquad b_S=L^{-1}c_S.
 }\tag{2}
\]
The inverse of L is polynomial over Q: L=I+N with N strictly lower triangular, so L^{-1}=sum_{j=0}^{r-1}(-N)^j. Consequently every b_S is polynomial in the original roots and its ith component is homogeneous of degree i. Formula (2) is the promised polynomial SOS factorization. The positive rational weights can either be absorbed as real square roots or represented using rational-polynomial columns: for w=a/b with positive integers a,b use ab copies of b_S/b (or a shorter four-square rational decomposition). Hence the rational-field version also holds.

For any index set I, the corresponding principal submatrix is a Gram matrix. Cauchy–Binet expresses its determinant as a sum over column subsets of squared minors, giving polynomial SOS. In particular det H=prod_{i<j}(y_i-y_j)^2=disc(q); for the actual derivative P^{(n-r)} the leading-coefficient factor (n!/r!)^{2r-2} is positive and itself a rational square. This proves general derivative discriminant SOS too. Apply the formula to z_i=x_i-(sum_j x_j)/n=(sum_j(x_i-x_j))/n to obtain certificates entirely in differences; translating y_i changes the Vandermonde by a unitriangular basis change and does not change disc(q).

## 4. Extension to symmetric matrices

Let A be an n by n real symmetric matrix and P(t)=det(tI-A). The proof above has an intrinsic form in the entries of A, so it is not restricted to diagonal pencils. For 0<=m<=n define the polynomial matrix on the mth exterior power
\[
 G_{m,r-1}(t;A)=[v^{r-1}]\bigwedge^m(I+v(tI-A)).
\]
In the standard exterior basis, its entries are coefficients of m by m minors of the indicated matrix, hence polynomials in t and the entries of A. The exterior matrix is real symmetric whenever A is symmetric, and orthogonal conjugation acts by orthogonal conjugation on the exterior power (as follows from preservation of the determinant inner product). In an orthonormal eigenbasis its diagonal entries are precisely F_{S,r-1}(t) for all m-subsets S of the eigenvalues. Hence
\[
 \sum_{|S|=m}F_{S,r-1}(t)F_{S,r-1}(u)
 =\operatorname{tr}(G_{m,r-1}(t;A)G_{m,r-1}(u;A))
 =\sum_{I,J}G_{I,J}(t;A)G_{I,J}(u;A).
\]
This is a sum of rank-one polynomial kernels directly in matrix entries. Substitution into (1) and the very same L inverse yields a rational-polynomial Gram factorization of the Hermite matrix of every normalized derivative of det(tI-A). This also applies to every real symmetric polynomial pencil A(z), by substitution. For centered certificates replace A by A-tr(A)I/n. No eigenvector polynomial is required. The matrix identity holds for every symmetric A by the spectral theorem, hence as an identity of polynomials in its independent entries.

## 5. Scope and checks

The proof establishes the revised Riener–Shapiro all-derivative Hermite conjecture as stated in the abstract. Their old square-graph cone problem is distinct and already disproved in degree four for n>=23; our factors need not be individual edge-difference monomials, and do not imply square-graph membership. Earlier first-derivative SOS results from Sanyal–Sturmfels–Vinzant and the source's terminal quadratic/cubic/quartic SOS results are prior art and are not counted again. Our novelty candidate is the deletion recurrence and explicit general-degree factorization, together with the symmetric-matrix extension. The use of a Bézoutian/Hermite congruence is classical.

Independent exact implementation in ../sims/check.py checks 330 matrices over integer root lists (including repetitions and all-zero cases), across n=1..10 and every terminal degree, via Newton power sums and the explicit subset weights. It checks all 7,260 coefficient matrix entries twice, first before and then after the congruence. This verifies sign, scaling, and endpoints, not just determinant values. The proof is symbolic for all n,r, not extrapolated from tests.

Source dossier records the exact current abstract and limitations of source access; request two independent mathematical reviewers and an independent novelty reviewer before promotion.
