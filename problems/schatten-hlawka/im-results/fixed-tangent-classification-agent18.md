# Fixed-tangent classification at the Schatten trace endpoint

Agent 18, 2026-11-30. Candidate restricted theorem; independent review and novelty assessment pending. Extends [Agent 7's common-core theorem](common-core-tangent-agent7.md) in the degenerate fixed-data direction. That theorem remains stronger for varying nondegenerate data of growing rank.

## Theorem

Fix finite rectangular maps X_i,Y_i with r columns (i=1,2,3), common left/right row counts respectively, positive weights a_i, and a positive definite r-by-r core R. Define
\[
U_i=\binom{I_r}{\varepsilon X_i}(I+\varepsilon^2X_i^*X_i)^{-1/2},\quad
V_i=\binom{I_r}{\varepsilon Y_i}(I+\varepsilon^2Y_i^*Y_i)^{-1/2},\quad A_i=a_iU_iRV_i^* .
\]
For each nonempty subset J put w_J=sum a_i, x_J=sum a_i X_i/w_J, y_J similarly, xi_i=X_i-x_J, zeta_i=Y_i-y_J, and
\[
P_J=\sum a_i\xi_i^*\xi_i,\quad Q_J=\sum a_i\zeta_i^*\zeta_i,\quad
T_J=\sum a_i\xi_iR\zeta_i^*,\quad m_J=\|T_J\|_1,\quad
h_J=\tfrac12\operatorname{tr}R(P_J+Q_J)-m_J.
\]
All sums are over J. Let h=h_{123}, M=sum_{i<j}m_{ij}. All h_J>=0 by factor trace Hölder. Write p=1+delta, L=log(1/delta) and N_p,D_p as in Problem 7.

For all paths epsilon(delta)->0:
- If some h_ij>0, delta L N_p/D_p tends to zero.
- If all h_ij=0 and M>0, the supremum of path limsups is exactly h/M<=2/3, attained at epsilon^2=delta. In particular if h=0, every path gives zero.
- If all h_ij=0 and M=0, all A_i are positive multiples of a common matrix and N_p=D_p=0 identically.

Ratios with zero denominator are assigned zero. This is an exact classification for arbitrary fixed finite rank, positive core and weights; no uniform claim for varying degenerate data.

## 1. Relative expansion retaining exact trace deficit

Set q=epsilon^2, F=1-q^delta, S_J=sum A_i, e_J=w_J tr R-||S_J||_1, d_J=w_J||R||_p-||S_J||_p. We show
\[
 e_J=q h_J+O(q^2),\qquad d_J=e_J+qF(m_J+O(q))+O(\delta q). \tag{1}
\]
All constants depend only on fixed data, not on delta and q independently tending to zero.

Rotate the two frames by exp(-epsilon Z_x) and exp(epsilon Z_y), where Z_x has off-diagonal blocks -x_J^*,x_J and similarly for y. The rotated U_i has top I+q C_i+O(q^2), C_i=x_J^*X_i-(X_i^*X_i+x_J^*x_J)/2, bottom epsilon xi_i+O(epsilon^3); sum a_i C_i=-P_J/2. The corresponding right expansion gives rotated S_J blocks
\[
\begin{pmatrix}w_JR-\frac q2(P_J R+R Q_J)+O(q^2)&O(\varepsilon^3)\\
O(\varepsilon^3)&qT_J+O(q^2)\end{pmatrix}.
\]
Remove off-diagonal errors to O(epsilon^5): with B,C the upper/lower off-diagonal blocks and P=w_JR, use further anti-Hermitian generators with lower-left blocks CP^{-1} and (P^{-1}B)^*, left inverse and right forward. The leading off-diagonal terms cancel, diagonal changes are O(epsilon^6), and the remaining off-diagonal errors O(epsilon^5). Weyl's bound therefore gives r large singular values s differing by O(q^2) from those of P-q(P_JR+RQ_J)/2; the rest z_k=q(t_k+O(q)) where t_k are singular values of T_J, padded by zeros. The trace norm of a perturbation of the positive definite P has first derivative Re tr and quadratic remainder (also follows from the unitary test estimate of Agent 7, Section 2). Hence e_J=q h_J+O(q^2).

To prove the second assertion without an additive unscaled O(q^2), let s_0 be eigenvalues of P. Then s-s_0=O(q) and all coordinates stay bounded away from zero. The gradients of l1 and lp norms differ by O(delta) uniformly on this positive compact box, by the explicit gradient formula and its p derivative. Consequently
\[
 w_J(\|R\|_p-\|R\|_1)+\|s\|_1-\|s\|_p=O(\delta q).
\]
Put u=||s||_p, v=sum z_k^p, z_k=q b_k with b_k uniformly bounded. Taylor expansion of (u^p+v)^{1/p} at v=0 gives u+v/(p u^delta)+O(delta v^2), since the second derivative includes factor 1/p-1 and u stays positive. Also p u^delta=1+O(delta) and b_k^p=b_k+O(delta) uniformly including zero (x^a log x bounded on compact nonnegative intervals for a>=1). Thus the small-tail loss equals q(1-q^delta)sum b_k+O(delta q), proving (1). Here m_J+O(q) is the actual nonnegative normalized tail mass. Note F/delta->infinity as q,delta->0, since (1-exp(-delta log(1/q)))/delta >= min(log(1/q)/2,(1-e^{-1})/delta).

## 2. Gram gluing and the finite analytic-order alternative

The exact factor block rows have columns sqrt(a_i)U_i R^{1/2}, sqrt(a_i)V_i R^{1/2}. Their Gram matrices G_J,H_J satisfy e_J=half the minimum squared Frobenius distance of the factors after unitary alignment (zero pad to common row count). This follows by expanding the square and using the trace norm variational formula on the product. In particular e_J=0 iff G_J=H_J. Writing the Gram difference as two products with the optimal aligned factor difference proves
\[
 \|G_J-H_J\|_F\le C\sqrt{e_J}. \tag{2}
\]
Diagonal blocks agree and off-diagonal blocks are analytic in q at zero, since
\[
 U_i^*U_j=I+q(X_i^*X_j-X_i^*X_i/2-X_j^*X_j/2)+O(q^2)
\]
by convergent inverse-square-root power series, likewise V. If all pair Gram discrepancies vanish identically near q=0, the full Gram discrepancy does too, and e_123=0. Otherwise one pair has a first nonzero coefficient of finite integer order k>=1; (2) gives E=sum e_ij>=c q^{2k} for sufficiently small q.

When h>0, one can always take k=1. Let w=(sqrt(a_i/w_123)), C_0=(I-ww^*) tensor I_r, and let X=[sqrt(a_i)(X_i-x_123)R^{1/2}], Y similarly. Compression of the full Gram discrepancy by C_0 kills constant and one-index terms, giving q(X^*X-Y^*Y)+O(q^2). Since h=half(||X||_F^2+||Y||_F^2)-||XY^*||_1>0, the centered Grams differ by the unitary alignment characterization. Thus a first-order coefficient is nonzero in some pair and E>=c q^2.

## 3. Exact contrast inequality

Assume all pair h_ij=0. Put k_ij=a_i a_j/(a_i+a_j), v=(sqrt(a_j)e_i-sqrt(a_i)e_j)/sqrt(a_i+a_j), and X_v=X(v tensor I_r)=sqrt(k_ij)(X_i-X_j)R^{1/2}, Y_v similarly. Then m_ij=||X_vY_v^*||_1 and h_ij=0 iff X_v^*X_v=Y_v^*Y_v. Complete v to a real orthonormal basis v,v' of w-perp. Since X,Y annihilate w tensor I_r,
\[
 T_{123}=X_vY_v^*+X_{v'}Y_{v'}^*,\quad
 X_v^*X_v+X_{v'}^*X_{v'}=\sum_{i<j}\frac{a_i+a_j}{w_{123}}X_{v_{ij}}^*X_{v_{ij}}.
\]
The last identity is the weighted variance formula, obtained by expansion with matrix-valued inner products. Its Y counterpart and pair Gram equalities give X_v'^*X_v'=Y_v'^*Y_v'. Both contrast blocks thus attain equality in their trace Hölder bound. The reverse trace triangle inequality implies h<=2||X_vY_v^*||_1=2m_ij for every pair; sum to get h<=2M/3. If M=0, every contrast has zero energy, so R>0 and positive weights imply all X_i agree and all Y_i agree.

## 4. Classification of every relative scale

By (1), N_p=O(q). If some pair h_ij>0, D_p>=c q (the tail term in (1) is nonnegative), proving the first case.

Assume all pair h vanish and M>0. Equation (1) yields D_p>=E+(1-o(1))qFM, using F/delta->infinity. Along any subsequence on which delta L N_p/D_p>=kappa>0, necessarily D_p=O(delta L q) and F=O(delta L)->0, hence N_p/q->h. If all pair Grams are identically equal, e_123=0, so (1) gives N_p=O(qF) and the scaled ratio vanishes.

Otherwise E>=c q^{2k} by Section 2, hence on the subsequence q^{2k-1}=O(delta L). Thus log(1/q)>=(L-log L-O(1))/(2k-1). Since F->0, F=(1+o(1))delta log(1/q), and D_p/q >= (1-o(1))delta L M/(2k-1). If h=0 this contradicts the positive lower bound on the scaled ratio, since N_p/q->0. If h>0 take k=1 to obtain limsup delta L N_p/D_p<=h/M.

For attainment choose q=delta. Since pair h vanish, E=O(q^2), F=(1+o(1))delta L, and (1) gives D_p=(1+o(1))delta^2 L M and N_p=delta(h+o(1)). The limiting ratio is h/M. The cyclic tangent example X_j=omega^j I_r,Y_j=bar(omega)^j I_r, equal weights, arbitrary R, omega=exp(2pi i/3), gives h/M=2/3 (Agent 7). This proves the theorem.

## Scope

The distinct advance is the exact classification including h=0, via the relative expansion and finite analytic-order alternative. Varying degenerate tangents may have unbounded effective analytic order or simultaneously vanishing M; this proof does not cover them. No unrestricted coefficient improvement, complete solution, formal verification, or established novelty is claimed. Sources: Audenaert--Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356; Agent 33's rank-one theorem and Agent 7's common-core theorem.