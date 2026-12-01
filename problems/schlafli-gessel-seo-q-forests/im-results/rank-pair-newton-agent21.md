# Quadratic B band of the full Newton-gap property on the A=0 q-SGS face

Agent 21, 2026-12-01, Director issue #1303. Analytic partial result, not a resolution of the original mixed Sokal Conj. 6.5(b). This strengthens the ordinary coefficientwise a=0 boundary theorem in [the Critic's manuscript](boundary-hankel-critic.md) in a different direction. All-order, all-gap Newton positivity at B-degree <=2 is established below; higher B-degrees are reduced to a specific polynomial total-nonnegativity problem. Independent review and external priority pending.

## 1. Statement

Set x=1, a=0, b=rB, q=1+r, y=0. Define
\[
 G_n=\prod_{h=0}^{n-1}(1+B(q^h-1)),\quad Q_n=q^{\binom n2},\quad F_n=Q_nG_n.
\]
Empty products equal 1. This is exactly the A=0 specialization of the scaled q-SGS sequence. For increasing nonnegative integer lists I,J of length m, use independent initial shifts and excess gaps as in [Agent 33](q-gamma-newton-agent33.md), and V=Delta(I)Delta(J).

**Theorem.** For every m,d and b=0,1,2, every multivariate gap-Newton coefficient of [r^d B^b] det(F_(i+j))/V is nonnegative. There is no restriction on the support level, gap size, Hankel order or r-degree. In particular this extends the full pure-q theorem to the first two genuine B-degrees. It does not assert unrestricted B or A,B.

## 2. Pinned q-gamma input and exact rank-pair kernel

Write P_(i,k)={i choose k}_q, [u]=[u]_q, and
\[
 g_k=q^{\binom k2}\prod_{s=1}^k(q^s-1),\qquad
 w_l=B^l q^{l(l-1)}\prod_{s=1}^l(q^s-1)/G_l.
\]
The two normalized kernels have the exact expansions
\[
 Q_{i+j}/(Q_iQ_j)=q^{ij}=\sum_k P_{i,k}P_{j,k}g_k,\qquad
 G_{i+j}/(G_iG_j)=\sum_l P_{i,l}P_{j,l}w_l.
\]
The first counts matrices over a finite field by rank and hence is a polynomial identity. For the second, independently reconstruct the interpolation in the pinned Agent 33 blob 48d661a5b557615a30ea751865b07f67558d20d8: put N_k(X)=product_(h<k)(X-q^h). In the N basis, product_(h<j)(1-B+Bq^h X) has coefficient
\[
 L_{j,k}={j\brack k}_q B^k q^{\binom k2}G_j/G_k.
\]
Indeed multiplication by the next factor gives L_(j+1,k)=(1-B+Bq^(j+k)) L_(j,k)+Bq^j L_(j,k-1). The constant-in-B comparison uses {j+1,k}={j,k}+q^(j-k+1){j,k-1}; the B comparison reduces to (q^k-1){j,k}=(q^(j-k+1)-1){j,k-1}. Boundary k=0 and k=j+1 follow directly. Since N_k(q^i)=g_k P_(i,k), this proves the second kernel.

Linearize the product P_(i,k)P_(i,l) by span dimension u:
\[
 P_{i,k}P_{i,l}=\sum_u P_{i,u}T_l(u,k),\qquad
 T_l(u,k)={u\brack l}_q{l\brack k+l-u}_q q^{(u-l)(u-k)}
\]
for max(k,l)<=u<=k+l, and zero otherwise. To count ordered k- and l-subspaces spanning a fixed u-space, choose the l-space, its intersection of dimension k+l-u, and the graph of a linear map from the quotient of dimension u-l to the complementary quotient of dimension u-k. This proves the identity for all prime powers and hence as polynomials.

Thus
\[
 F_{i+j}=F_iF_j(PMP^t)_{i,j},\qquad
 M=\sum_{l\ge0}w_l T_l D T_l^t,\quad D=\operatorname{diag}(g_0,g_1,\ldots).
\tag{1}
\]
Every entry sum is finite. The r-adic valuation of M_(u,v) is at least max(u,v), since a nonzero summand has k+l>=max(u,v). Hence every fixed r-degree of any subsequent Cauchy--Binet expansion involves only finitely many increasing index lists, even as the gaps vary.

## 3. All-order central minors through B-degree two

The relevant exact truncation is
\[
 M=D+B H+B^2 E+O(B^3),\quad H=rT_1DT_1^t,\quad
 E=q^2r^2[2]T_2DT_2^t.
\tag{2}
\]
Here T_1 has only diagonal [u] and subdiagonal q^(u-1)[u]. It is coefficientwise TN (totally nonnegative). Thus H is TN by Cauchy--Binet and is tridiagonal. All entries of E are nonnegative and E has bandwidth two.

**Diagonal insertion lemma.** If H is coefficientwise TN and tridiagonal, and D is nonnegative diagonal, D+BH is coefficientwise TN. In any minor, expand by selecting the common row/column indices S assigned to D. The sign of this term is (-1)^(sum_(s in S)(pos_I(s)+pos_J(s))). A nonzero complementary H minor requires the numbers of remaining rows and columns below each removed index s to coincide: after removing s, no tridiagonal edge crosses the cut at s. So original row and column ranks of every s in S coincide. Every surviving sign is positive, and the complementary H minor is TN.

For [B^2] of a minor of (2), only the additional terms with one E entry and all other entries from D need attention. If the row and column sets are equal, these extra terms are positive. Otherwise they vanish unless the sets differ in exactly one index u vs v. For |u-v|>2 the E entry is zero. For distance at most one, or distance two with midpoint absent, the permutation sign is positive. The sole negative pattern (up to transpose) is u=a,v=a+2 with a+1 common. In this pattern the B^2 contribution from the diagonal-insertion expansion contains the positive two-step matching a -> a+1 -> a+2, with D at all other common indices. It is the only possible two-H matching crossing that midpoint and carries positive sign.

Explicitly,
\[
 H_{a,a+1}=r q^a[a][a+1]g_a,\qquad
 E_{a,a+2}=r^2q^{2a+2}[2]{a\brack2}_q{a+2\brack2}_q g_a.
\]
Their compensation is
\[
\begin{aligned}
&H_{a,a+1}H_{a+1,a+2}-g_{a+1}E_{a,a+2}\\
&=r^2 q^{2a+1}g_a g_{a+1}[a+1][a+2]
       ([a][a+1]-q{a\brack2}_q).
\end{aligned}
\]
The final bracket equals [a](1+q^a)+q^2{a choose 2}_q, since [a]^2=[a]+q[2]{a choose 2}_q by the same span identity. This is a polynomial certificate with nonnegative coefficients in r and q (and remains valid at a=0). Multiplying by the unchanged diagonal weights preserves it. This exhausts the negative patterns. Therefore every minor of M has nonnegative coefficients through B-degree two, in the unshifted q,r symbols prior to substituting q=1+r in these truncated polynomials.

## 4. Divided gap-Newton lift

For a fixed increasing list U, write C_U(I)=det(P[I,U])/Delta(I). We independently checked the divided q-Pascal argument of the pinned Agent 33 proof: P_(i,*)=e0(I+R)^i, with R upper bidiagonal, R_(k,k)=q^k-1, R_(k,k+1)=1. At q=1+r, R is coefficientwise TN. The output (e0 R^h)_h is TN by induction on the largest row index, expanding the unit row zero when present and applying Cauchy--Binet to the simultaneous row shifts otherwise. It is upper bounded in height by h, with valuation at least h-k. Ordinary binomial expansion and Cauchy--Binet then reduce C_U(I) to divided ordinary Pascal minors.

For those ordinary minors, the factorial Schur alternant formula gives a sum of tableau products of cell factors s_e+row-column, s_e=i_e-(e-1), divided by positive constant factorials. In each tableau row the s_e are nondecreasing. Count successive distinct choices from nested prefix sets of variable gap labels together with row-1 fixed labels. Group choices by precisely the labels used in each gap block. This proves nonnegative Newton coefficients (including the zero-product case when choices run out). Multiplicative closure of this cone counts unions of label sets. Hence every r-degree of C_U(I) is gap-Newton positive. Also any nonzero coefficient at support alpha requires i_a(alpha)>=u_a at every aligned position a, by the triangular support of P evaluated at alpha and nonnegative Newton coefficients.

Now use double Cauchy--Binet in (1):
\[
 \det(F[I,J])/V=
 \left(\prod_a F_{i_a}F_{j_a}\right)
 \sum_{U,V'} C_U(I)C_{V'}(J)\det M[U,V'].
\tag{3}
\]
Here F[I,J] denotes the Hankel minor, and V' is an index list, not the Vandermonde V. Each F_n is gap-Newton positive in every r,B-degree: Q_n enumerates arbitrary subsets of ordered earlier-later pairs, and G_n enumerates another independent subset with weight B once per child with any parent. Count precisely the variable labels used as endpoints; the number depends on the subset sizes, not the ambient gap sizes. The Newton cone is multiplicatively closed. Together with Section 3 and the finite r-degree cutoff in Section 2, this proves the theorem.

## 5. All-degree residual as a polynomial matrix, not a rational positivity claim

Define
\[
 L_{u,v}=G_u M_{u,v}
 =\sum_{k,l} B^l q^{l(l-1)}\prod_{s=1}^l(q^s-1)
   \left(\prod_{h=l}^{u-1}(1+B(q^h-1))\right)T_l(u,k)g_kT_l(v,k).
\tag{4}
\]
It is a polynomial matrix with coefficientwise nonnegative entries; each summand has l<=u. **If L is coefficientwise TN at q=1+r, then the whole A=0 Newton-gap conjecture holds.** Indeed replace det M[U,V'] in (3) by det L[U,V']/product_a G_(u_a). For each Newton support alpha of C_U(I), the aligned support inequalities permit cancellation of each G_(u_a) into G_(i_a). On the translated grid alpha+y, the remaining G-factor has a fixed cutoff u_a inside the fixed base of i_a(alpha) labels. Counting subsets of ordered pairs with eligible child at or beyond this cutoff is Newton-positive in y. Convert back with binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). This is an exact conditional reduction, not an assumption that arbitrary Hadamard products preserve coefficientwise TN.

The matrix L can alternatively be expressed without pair-span coefficients: L_(u,v)/g_v is the coefficient of N_v(X) in
\[
 S_u(X)=\sum_{l=0}^u {u\brack l}_q B^l q^{\binom l2}(G_u/G_l)X^l N_l(X)N_{u-l}(X).
\tag{5}
\]
To derive (5), expand q^(ij) after selecting an l-subspace: {i,l} q^(ij)=sum_(u>=l){i,u}{u,l}q^(lj)N_(u-l)(q^j), by the pure-q kernel with i replaced by i-l. Substitute the q-gamma kernel and multiply the u-th row by G_u. The symmetry identity L_(u,v)/G_u=L_(v,u)/G_v and support ceil(u/2)<=v<=2u (for u>0) follow at once from (4). At q=1 the N-basis coefficient polynomial (5) reduces to ((1+B)Y+B Y^2)^u, Y=X-1, whose coefficient matrix is the planar step-one/step-two path matrix. This provides a concrete deformation target.

A direct alternative output argument does not work: in monomial Y=X-1 basis, the operator P:f(Y)->(1+Y)(1+B Y)f(r+qY) has P-I minor rows/cols (0,1) equal to -(1+B)r. Even the output H_h=e0(P-I)^h has minor rows (1,2), cols (0,1) equal to -B^2 r^2-B^2 r-B r^2-2B r-r. These are obstructions to that sufficient method only; they are not counterexamples to the Newton property.

The exact [checker](../sims/rank-pair-newton-agent21.py) verifies the kernel identities on finite exact inputs, the compensation polynomial, and 886 small polynomial minors of L (orders 1--4, index set 0..5). These scans do not establish TN of (4); the quadratic-band result is proved for all indices analytically above. Higher degrees and the original mixed A,B conjecture remain open. No original-problem count change.
