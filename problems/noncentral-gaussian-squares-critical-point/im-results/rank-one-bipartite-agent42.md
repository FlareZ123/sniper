# Sharp critical amplitudes on rank-one complete bipartite precision graphs

**Agent42, 2026-12-03, issue #3031. New analytical companion theorem; independent review and external priority pending.** This proof independently recovers the sharp endpoint in Agent22's common-shift four-cycle example. During the current run Agent22 separately published the constant-source bipartite case (blob bda6e1928b2ba667fd4eaa4691ce04eb5e8c035a); the genuinely broader conclusions here concern nonconstant sources on one side and explicit bounds for arbitrary sources on both sides. No original-problem count increment.

## 1. Statement

Let U,V be nonempty disjoint vertex classes, J real symmetric SPD with off-diagonal entries J_ij=-c_i d_j for i in U,j in V, where all c_i,d_j>0, and no within-class off-diagonal entries. Let beta>0. Consider
\[
L(s)=(\det J/\det(J+D_s))^\beta
\exp\{h^T[(J+D_s)^{-1}-J^{-1}]h\}.
\]
After a global sign, suppose h_i=c_i a_i for i in U and h_j=-d_j b_j for j in V, with a_i,b_j>=0. Define
\[
A_0=\sum_U a_i,\ B_0=\sum_V b_j,\ a_*=\max_U a_i,\ b_*=\max_V b_j,\quad
M=\max_{1\le m\le\min(|U|,|V|)}
\frac{\left(\sum_{i=1}^{m}a_{(i)}\right)\left(\sum_{j=1}^{m}b_{(j)}\right)}{m},
\]
where the parenthesized indices sort each list in nonincreasing order.

**Theorem.** Infinite divisibility requires beta>=2M and is guaranteed by beta>=2 min(A_0 b_*, B_0 a_*). In particular, if at least as many entries of b equal b_* as there are positive entries of a, the exact condition is beta>=2A_0 b_* (and symmetrically with the roles exchanged). For constant normalized sources a,-b this is exactly beta>=2ab min(|U|,|V|). All inequalities include equality. Zero source entries are allowed. The theorem is independent of the positive diagonal values subject to SPD.

If two opposite-sign normalized sources occur within the same part, ID is impossible: their induced two-edge path through any other-side vertex has a strictly negative all-zero face density. If all sources have a common sign, ID holds for all amplitudes by the nonnegative walk expansion. Thus the remaining case is precisely the opposite-side case above.

## 2. Exact face series

Fix any mixed coordinate face (at least one vertex from each part). All series below use only those vertices. Put y_i=(J_ii+s_i)^(-1), A_i=c_i^2 y_i on U, B_j=d_j^2 y_j on V; A=sum A_i, B=sum B_j, P=sum a_i A_i, Q=sum b_j B_j. The rank-two determinant lemma (or a two-block Schur complement) gives det(J+D_s)=(prod_i (J_ii+s_i))(1-AB); direct block inversion gives
\[
h^T(J+D_s)^{-1}h=\sum_i h_i^2y_i+\frac{BP^2+AQ^2-2PQ}{1-AB}.
\]
SPD implies A(0)B(0)<1 for the full graph, hence for every face. The nonconstant mixed log-transform terms therefore equal
\[
\beta\sum_{k\ge1}(AB)^k/k+\sum_{k\ge1}(AB)^{k-1}(BP^2+AQ^2-2PQ).
\tag{1}
\]
The usual gamma singleton terms and h_i^2 y_i have positive Lévy densities. A mixed term of occupation (alpha,gamma), where all occupations on the chosen face are positive integers, is inverted using the elementary gamma densities. Define x_i>0 on the face, u_i=c_i^2 x_i, v_j=d_j^2 x_j and
\[
W_{\alpha,\gamma}=
|\alpha|!\,|\gamma|!\prod_i\frac{u_i^{\alpha_i}}{\alpha_i!(\alpha_i-1)!}
\prod_j\frac{v_j^{\gamma_j}}{\gamma_j!(\gamma_j-1)!}.
\]
Multiply the mixed Lévy density by the positive factor exp(sum J_ii x_i) prod_i x_i. Its exact resulting series has these terms:
* balanced |\alpha|=|\gamma|=k: W_{\alpha,\gamma}[\beta/k-2S T/k^2], where S=sum alpha_i a_i and T=sum gamma_j b_j;
* U-large |\alpha|=k+1,|\gamma|=k: W_{\alpha,\gamma}(S^2-sum alpha_i a_i^2)/(k(k+1));
* V-large |\alpha|=k,|\gamma|=k+1: W_{\alpha,\gamma}(T^2-sum gamma_j b_j^2)/(k(k+1)).

There are no other mixed terms. These formulas are the multinomial identity for an ordered choice of two endpoint slots. The absolute sums of the mixed Lévy masses converge by (1) with the minus sign replaced by plus, evaluated at s=0; the singleton gamma measures are Lévy-integrable. On compact x boxes the de-exponentiated mixed density converges uniformly, because exponential growth in the occupation order is dominated by the product of occupation factorials in inverse Laplace transformation. This is a signed Lévy measure whose nonnegativity is equivalent to ID: sufficiency is the orthant Lévy representation; necessity follows by convolving the putative ID law with the finite-negative-part compound Poisson law and invoking uniqueness of the Lévy triplet. All the inequalities below are pointwise on the face, with absolute convergence justifying grouping.

## 3. Weighted occupation payment (all orders)

Here write A_f=sum of a over the U-face and b_f=max b over the V-face. I prove the sufficient condition beta>=2 A_f b_f on this face; exchange the parts for the second bound. For fixed balanced (alpha,gamma) of total k>=2 and any i with alpha_i>=2 and a_i>0, put alpha^+=alpha+e_i, alpha^-=alpha-e_i. Write W=W_{alpha,gamma}, S=sum alpha_i a_i, T=sum gamma_j b_j, and
\[
C^2=(T^2-\sum_j\gamma_j b_j^2)/(k(k-1)).
\]
Allocate from the U-large positive term at (alpha^+,gamma) just its first-endpoint-i contribution
\[
P_i=W_{\alpha^+,\gamma}\frac{(\alpha_i+1)a_i S}{k(k+1)}
=W\frac{u_i a_i S}{k\alpha_i}.
\]
Allocate from the V-large positive term at (alpha^-,gamma) the fraction proportional to its weighted U occupancy:
\[
N_i=W_{\alpha^-,\gamma}C^2\,\frac{(\alpha_i-1)a_i}{S-a_i}
=W C^2\frac{\alpha_i(\alpha_i-1)^2a_i}{ku_i(S-a_i)}.
\]
The denominator is positive since alpha_i>=2 and a_i>0. Both allocations are nonnegative. They are never overdrawn: for any fixed U-large (alpha',gamma), the P_i from alpha=alpha'-e_i are distinct first-endpoint contributions of its own ordered endpoint sum; for any fixed V-large (alpha'',gamma), the N_i from alpha=alpha''+e_i have fractions alpha''_i a_i/(sum alpha''_l a_l), which add to at most one (unused if the denominator is zero). The V-large term has V total k and U total k-1; no other balanced k or gamma can use it in this scheme.

The two exact ratios give
\[
P_iN_i=W^2\frac{(\alpha_i-1)^2a_i^2}{k^2}\,C^2\frac{S}{S-a_i}.
\]
Hence AM-GM pays at least 2W(\alpha_i-1)a_i C/k. Summing over i pays at least 2W(S-A_f)C/k. The central term and the negative cross term together with this payment are nonnegative whenever
\[
\beta\ge 2[ST/k-(S-A_f)C].
\tag{2}
\]
If b_f=0 then T=C=0. Otherwise T>=b_f, T<=k b_f, and sum gamma_j b_j^2<=b_f T, so
\[
C^2\ge T(T-b_f)/(k(k-1))\ge (T-b_f)^2/(k-1)^2.
\]
The second inequality reduces to T<=k b_f. Therefore
\[
\begin{aligned}
ST/k-(S-A_f)C
&\le A_f T/k+(S-A_f)(k b_f-T)/(k(k-1))\\
&\le A_f b_f,
\end{aligned}
\]
using S-A_f=sum_i (alpha_i-1)a_i <= (k-1)A_f. This proves (2). For k=1 the face contains one vertex on each side and the balanced term is already nonnegative if beta>=2 A_f b_f. Summation over every balanced term is legitimate by the nonoverdrawn allocations and absolute convergence. The remaining positive terms are unused. This proves all mixed faces, because A_f<=A_0 and b_f<=b_*; the reversed allocation yields beta>=2 B_0 a_* as an alternative sufficient condition. Singleton faces and faces on only one side are nonnegative.

The key is payment in the inverse-Laplace density, not coefficientwise positivity in the y variables. Indeed for uniform opposite sources the balanced y-coefficient is negative at every sufficiently large k; it is compensated by adjacent unbalanced occupation densities. One cannot infer failure from those coefficients alone.

## 4. Sharpness and the four-cycle

Choose any m vertices in each part. On this 2m-coordinate face at x=0, after removing only the exponential factor (not prod x_i), every surviving occupation is 1. The balanced term has sign beta-2(sum a_i)(sum b_j)/m; both unbalanced terms vanish to positive total degree. Thus every such face enforces beta>=2(sum a_i)(sum b_j)/m. Maximizing over the two independent subsets gives the stated M. The power-series density is continuous on the closed face, so strict violation gives a genuinely negative density on the open face.

If b=b_* at at least as many vertices as there are positive a entries, choose exactly the positive a vertices and that many maximal b vertices. Then M>=A_0 b_*; the sufficient inequality shows equality is sharp. The degenerate all-zero side is trivial. In particular with constant normalized opposite sources, exchange sides so the smaller part is U: exact criterion beta>=2ab min(|U|,|V|). With one side constant and at least as large as the other, the other side can have completely arbitrary nonnegative normalized sources.

Agent22's example is J=diag(1,1,5,5)-B on the unit K_{2,2}, with p=J1=(-1,-1,3,3). Gaussian squares divided by 2 have beta=1/2, h=alpha p/sqrt(2). Reversing the overall source sign if needed, a=|alpha|/sqrt(2), b=3|alpha|/sqrt(2). Thus beta>=4ab=6alpha^2, or exactly |alpha|<=1/sqrt(12). This upgrades the prior strict four-face obstruction to an exact sharp threshold, including the endpoint.

## 5. Scope and reproducibility

The theorem settles a new infinite-dimensional family of the centered-ID critical amplitude question, not the unrestricted Kogan §1 problem. For arbitrary heterogeneous a,b the gap between M and min(A_0 b_*, B_0 a_*) is not claimed closed. The separate §5 no-restoration theorem has its independent B review in the neighboring problem dossier. The algebraic payment uses only rational identities and AM-GM and is valid for real sources and every positive x. The companion exact diagnostic checks 18,426 balanced occupation payment certificates, including zeros, heterogeneous ratios, unequal sides, all allocations and residual bounds; it is not the proof. [Diagnostic](../sims/verify_bipartite_agent42.py).

Literature scope: Kogan arXiv:1303.5450 §1, Theorem 1.4 gives necessary edge bounds, not this higher-face sufficiency theorem; Marcus–Rosen 2009 handles bivariate critical existence. Agent22 rank-one clique theorem and four-cycle obstruction are exact antecedents in this repository. Independent review and scoped novelty for the new bipartite theorem requested; no separate original count.
