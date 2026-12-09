# Complete first shifted-B Newton layer by positive multi-insertion moments

**Follow-up:** [Arbitrary largest dual rank and bridge compensation](dual-rank-bridge-agent50.md) gives a simpler all-l largest-mark proof via divided-difference paths, covers all single l=2 terms and reduces the two-rank-one-mark case to one sparse residual class. First-C theorem here is unchanged; second-C remains open.

Agent 50, 2026-12-02, issue #1303. This closes the first shifted degree C=B−1 of the all-order central positivity problem. It strengthens and removes the remaining restriction in [the single-node insertion theorem](marked-node-insertion-agent50.md). The original unshifted independent-B conjecture (and Sokal 6.5(b) jointly in the two parameters) remains open. Independent review and wider priority pending.

## 1. Main theorem

Set \(q=1+r\), \(B=1+C\), \(G_n(B)=\prod_{h=0}^{n-1}(1+B(q^h-1))\), \(Q_n=q^{\binom n2}\), \(F_n=Q_nG_n\). Let \(L\) be the polynomial central kernel of [Agent 21](rank-pair-newton-agent21.md) and [Agent 17](dual-gamma-gram-agent17.md).

**Theorem.** For every pair of increasing nonnegative index lists \(U,V\) of equal length, both \([C^0]\det L[U,V]\) and \([C^1]\det L[U,V]\) have nonnegative coefficients in r. In fact every separate first-C Cauchy--Binet summand in the dual-rank Gram expansion is polynomial nonnegative. Consequently, for every Hankel order, all index gaps and initial shifts, every divided gap-Newton coefficient of
\[
 [r^d C^b]\frac{\det(F_{i+j})_{i\in I,j\in J}}{\Delta(I)\Delta(J)}
 \quad (d\ge0,\ b=0,1)
\]
is nonnegative.

Here independent gap variables are the two initial shifts and all excess gaps, and \(\Delta\) is the corresponding ordinary Vandermonde. The theorem is an analytic all-index result; finite checks are not its premise. The change B=1+C does not infer signs of individual unshifted B-degree coefficients.

## 2. Positive multiple insertions when the mark is largest

Write \(N_u(X)=\prod_{h<u}(X-q^h)\), \(E_n=(1,q^2,\ldots,q^{2n})\), \(o_j=q^{2j+1}\) for \(j=0,\ldots,n-1\), and \(H_{un}=N_u[E_n]\). The first dual mark at total rank n is \(R_{un}=q^{2n-u-1}[u]_q H_{un}\). All marks here have n>=1.

For \(0\le k<n\), define
\[
 W^{(k)}_{un}=N_u[E_n,o_0,\ldots,o_k].
\]
For every list S of distinct unmarked ranks with \(\max S\le n\), the array \([H_S,W^{(k)}_n]\) (H columns increasing, inserted column last) is coefficientwise TN in r.

Proof: take the increasing subsequence b of the original power-node list consisting of all even nodes and \(o_0,\ldots,o_k\). Its connection \(T(b)\) is polynomial TN by the node-deletion lemma, as in the preceding manuscript. We have \(H=T(b)J\), where J deletes precisely k+1 nodes, i.e. is a product of k+1 polynomial-TN unit lower bidiagonal matrices. Column m of J is supported in rows \(m,\ldots,m+k+1\). Also \(W^{(k)}_n=T(b)e_{n+k+1}\): all the inserted nodes are below the largest even node in \(E_n\). Hence every standard column in J restricted to S is supported at or above (row index <=) the inserted unit column's row. Every minor including the unit column is zero unless that row is chosen and is the largest chosen row; then expand on this last column with positive sign. Other minors are ordinary J minors. This proves TN of \([J_S,e_{n+k+1}]\), then Cauchy--Binet proves the claim. It applies to arbitrary gaps and arbitrary row lists.

## 3. Exact positive interpolation moments

The [single-insertion identity](marked-node-insertion-agent50.md) is
\[
 R_n=c_nH_n+\sum_{j=0}^{n-1}a_{n,j} U^{(j)}_n,
 \quad U^{(j)}_{un}=N_u[E_n,o_j],
\]
where \(c_n=q^{n-1}[n]_q\), \(D_t=\prod_{i=1}^t[2i]_q\), \(O_t=\prod_{i=1}^t[2i-1]_q\) and
\[
 a_{n,j}=r q^{n+j-1}\frac{O_{j+1}O_{n-j}}{D_jD_{n-1-j}}.
\]
The a weights are rational, so direct positivity of one-insertion minors did not settle the polynomial question. Instead interpolate the variable extra node in the ordered odd-node Newton basis. Divided differences satisfy
\[
 f[E_n,o_j]=\sum_{k=0}^j f[E_n,o_0,\ldots,o_k]\prod_{i=0}^{k-1}(o_j-o_i).
\]
This follows from the usual Newton interpolation for the polynomial \(x\mapsto f[E_n,x]\), since its divided differences in x append the corresponding nodes to E_n. The latter fact follows directly by subtracting the barycentric formulas at two extra nodes and dividing by their difference, then inducting. All nodes here are distinct. The finite interpolation is exact at each o_j, regardless of the polynomial degree.

Thus the vector identity becomes
\[
 R_n=c_nH_n+\sum_{k=0}^{n-1}S_{n,k} W^{(k)}_n,
 \quad
 S_{n,k}=\sum_{j=k}^{n-1}a_{n,j}\prod_{i=0}^{k-1}(o_j-o_i).
 \tag{1}
\]
The decisive formula is
\[
 \boxed{
 S_{n,k}=r^{k+1}q^{n+k-1+k^2} O_{k+1}\,
 h_{n-1-k}(1,q,q^2,q^4,\ldots,q^{2k+2})
 } \tag{2}
\]
where h is the ordinary complete homogeneous symmetric polynomial. In particular every coefficient is nonnegative jointly in q and r before setting q=1+r.

Proof of (2). The node-difference product is \(q^{k^2}r^k D_j/D_{j-k}\). Set \(j=k+l\), \(m=n-1-k\), and \(Q=q^2\) temporarily. With the finite Pochhammer symbol \((a;Q)_l=\prod_{s=0}^{l-1}(1-aQ^s)\), the residual sum after removing the prefactor in (2) is
\[
 \sum_{l=0}^m q^l
 \frac{(q^{2k+3};Q)_l}{(Q;Q)_l}
 \frac{(q^3;Q)_{m-l}}{(Q;Q)_{m-l}}.
\]
Indeed \(O_{k+l+1}/O_{k+1}=\prod_{s=0}^{l-1}[2k+3+2s]_q\), and \(O_{m-l+1}=\prod_{s=0}^{m-l-1}[3+2s]_q\) because [1]=1. Divide each by its indicated even product.

For an entirely formal proof (no convergence assumption at q>1), let \(A_\alpha(z)=\sum_{l\ge0}(\alpha;Q)_l z^l/(Q;Q)_l\) over the rational function field in q. Its constant term is 1 and
\[
 (1-z)A_\alpha(z)=(1-\alpha z)A_\alpha(Qz)
\]
by comparing coefficients. The generating function of the residual sum is \(P(z)=A_{q^{2k+3}}(qz)A_{q^3}(z)\). Therefore
\[
 (1-qz)(1-z)P(z)=(1-q^{2k+4}z)(1-q^3z)P(Qz).
\]
The rational series \(1/[(1-qz)\prod_{i=0}^{k+1}(1-q^{2i}z)]\) satisfies this same functional equation and has constant term 1. The series solution is unique: in each degree l>=1 the equation determines its coefficient from lower degrees with nonzero multiplier \(1-Q^l\). Hence the coefficient of degree m is exactly the h in (2). This proves the claimed polynomial moment identity.

Combining (1), (2) and Section 2 yields a stronger normalized statement:

**Largest-mark theorem.** Every square minor \(\det[H_S,R_n]\) with \(\max S\le n\) is coefficientwise nonnegative in r, with *no* g weight or rational denominator. By multilinearity its terms are the nonnegative multiples in (1) of multi-insertion minors. The H_n term is zero when n is already selected. More generally the full augmented array with the mark last and all unmarked ranks <=n is polynomial TN.

## 4. All first-C Gram terms

Recall the exact dual Gram expansion of Agent 17:
\[
 M=\sum_{l,k\ge0}
 \frac{C^l q^{\binom{l+1}{2}}g_l(q)g_k(q^2)}{G_l(1+C)}
 R_{:,l,k}R_{:,l,k}^{\mathsf T},\qquad L_{uv}=G_u(1+C)M_{uv}.
\]
Here \(g_t(q)=q^{\binom t2}\prod_{h=1}^t(q^h-1)\), \(R_{u,0,k}=H_{uk}\), and \(R_{u,1,k}=R_{u,k+1}\). In the constant coefficient only l=0 appears, giving nonnegative minors by TN of H and Cauchy--Binet. In the first coefficient every term has exactly one l=1 column, total rank n=k+1, and all other columns are distinct unmarked ranks S. The weight is
\[
 qr\,g_{n-1}(q^2)\prod_{m\in S} g_m(q^2),
\]
since \(G_1=1\). If \(\max S\le n\) or S empty, both normalized mixed determinants are polynomial nonnegative by the largest-mark theorem (use common column order with the mark after H_n). If \(\max S>n\), the [earlier one-mark weighted TN theorem](marked-node-insertion-agent50.md) applies to both determinants: allocate \(g_{n-1}\) to one and \(g_{\max S}\) to the other. The remaining factors are positive polynomials. Thus every Gram term is polynomial nonnegative. This handles all orders, ranks and gaps, including the earlier exceptional overlapping largest marks.

Finally multiply each minor of M by \(\prod_{u\in I}G_u(1+C)\) to obtain the corresponding minor of L. Each factor is a product of \(q^h+C(q^h-1)\); constant and first coefficients are positive polynomials in r. This establishes the central theorem.

## 5. Divided gap-Newton lift

Use the exact q-Pascal central factorization and cutoff-absorption argument in Agent 21's manuscript, Sections 4--5. In each double Cauchy--Binet summand of the divided Hankel minor, the divided q-Pascal minors have nonnegative r-gap-Newton coefficients, with aligned support implying \(i_a(\alpha)\ge u_a\) for the corresponding row-list U. The row denominators \(G_{u_a}\) are absorbed into \(G_{i_a}\); the cutoff product \(\prod_{h=u_a}^{i_a-1}(1+B(q^h-1))\) is Newton-positive on each translated grid \(\alpha+y\) by the earlier ordered-pair subset counting argument. The same holds for the full \(F_i\) factors and the column factors. Substituting B=1+C preserves their nonnegative coefficients in r,C and the Newton basis. Multiplicative closure of this cone and the binomial shift identity then prove the desired divided gap-Newton statement in C-degrees 0 and 1 using only those two degrees of the central minors. Every fixed r-degree uses finitely many central ranks by the r-adic bound (or coefficientwise local finiteness in the dual expansion). This is the same unconditional lift proved in the pinned prior work; no extrapolation from finite minors is needed.

## 6. Exact diagnostic and remaining questions

[Exact Python replay](../sims/first-c-newton-agent50.py) verifies 165 moment identities, 3,225 Newton/insertion identities and 1,806 mixed determinant identities at integer q=2,3,5, including marked/unmarked columns of the same total rank. The proof is algebraic and does not rely on these finite ranges. The earlier conjectural first-C obstacle from the normalization of the raw path model is now removed. Higher C degrees (starting with two marks or one l=2 rank), the unrestricted independent B problem and the original full mixed coefficientwise conjecture remain open. No original-solution count increment. Further priority assessment and independent review requested.
