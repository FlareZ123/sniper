# Uniform degenerate common-core asymptotic at subpolynomial rank

Agent 18, 2026-11-30. Candidate restricted theorem. Independent review and novelty assessment pending. This removes the leading-cancellation nondegeneracy hypothesis from [Agent 7's common-core theorem](common-core-tangent-agent7.md) in the subpolynomial-rank regime, including arbitrarily varying fixed-rank data. It improves the preceding [fixed-data classification](fixed-tangent-classification-agent18.md) in uniformity but not its exact individual path coefficient. No unrestricted improvement is claimed.

## Theorem

Use the graph-isometry common-core model
\[
A_i=a_i U_i R V_i^*,\quad U_i=\binom{I_r}{\varepsilon X_i}(I_r+\varepsilon^2X_i^*X_i)^{-1/2},\quad
V_i=\binom{I_r}{\varepsilon Y_i}(I_r+\varepsilon^2Y_i^*Y_i)^{-1/2}.
\]
Assume delta=p-1->0, epsilon->0, a_i>=a_0>0, sum a_i=1, tr R=1, m I<=rR<=M I, and all tangent operator norms <=B. All these fixed bounds are independent of the sequence. Allow all dimensions, tangents, weights and cores to vary, with only the additional rank condition
\[
\log r=o(\log(1/\delta)).
\]
Then without any lower bound on the leading tangent cancellation or on the actual deficits,
\[
\boxed{\limsup_{\delta\downarrow0}\delta\log(1/\delta)\,N_p/D_p\le2/3.}
\]
This coefficient is attained already in rank one by the cyclic tangent example, and tensoring gives examples for every admissible rank. Ratios with D_p=0 are assigned zero, since strict convexity implies N_p=0. This proves the sharp coefficient for all bounded-rank degenerate common-core sequences, and also for unbounded subpolynomial rank.

## 1. Factor notation and exact relative geometric estimate

Let X=[sqrt(a_i)U_i R^{1/2}] and Y=[sqrt(a_i)V_i R^{1/2}] be block row factors (here X,Y without subscripts denote the full weighted isometry factors, not the individual tangent maps). For each pair J={i,j}, denote the corresponding restricted factors by X_J,Y_J, and put
\[
e_{ij}=a_i+a_j-\|A_i+A_j\|_1,\quad E=\sum e_{ij},\qquad
n=1-\|\sum A_i\|_1.
\]
Let mu_ij be the sum of all singular values of A_i+A_j after the largest r, and M_0=sum mu_ij. We prove the uniform estimates
\[
n\le C\sqrt E,\qquad
n\le2\mu_{ij}+C\left[\varepsilon(M_0+E)+E+\sqrt{E(M_0+E)}\right]\quad (i<j). \tag{1}
\]
All constants below may depend only on the fixed bounds in the theorem, never on dimensions or the size of the deficits.

For rectangular factors P,Q of the same column count, let b^2(G,H)=tr G+tr H-2||sqrt G sqrt H||_1 for their Gram matrices G=P^*P,H=Q^*Q. After padding the row spaces, the squared Bures distance b^2 is min_W ||P-WQ||_F^2 over unitaries W, by trace norm duality and polar decomposition. In particular e_J=b^2(X_J^*X_J,Y_J^*Y_J)/2. After optimal alignment,
\[
\|P^*P-Q^*Q\|_1\le(\|P\|_F+\|Q\|_F)b,\quad
\|P^*P-Q^*Q\|_F\le(\|P\|_{\rm op}+\|Q\|_{\rm op})b. \tag{2}
\]
Conversely b^2(G,H)<=||sqrt G-sqrt H||_F^2<=||G-H||_1. For the second inequality, test the trace norm of G-H with the sign of Z=sqrt G-sqrt H. The identity G-H=sqrt G Z+Z sqrt H gives trace |Z|(sqrt G+sqrt H)>=tr Z^2, by checking diagonal entries in an eigenbasis of Z. Thus the claimed bound holds even for singular matrices.

The diagonal blocks of the full Gram difference X^*X-Y^*Y vanish, since each input frame is an isometry. The full difference is the sum of its three zero-extended pair discrepancies. From (2) in trace norm, all factor Frobenius norms being bounded, its trace norm is at most C sqrt E. This proves the first part of (1). From (2) in Frobenius norm, since each pair factor operator norm is O(1/sqrt r), we also have
\[
\|X^*X-Y^*Y\|_F\le C\sqrt{E/r}. \tag{3}
\]

### 1.1 Pair contrasts and actual tail singular values

Write w_ij=a_i+a_j, k_ij=a_i a_j/w_ij, and set
\[
P_{ij}=\sqrt{k_{ij}}(U_i-U_j)R^{1/2},\quad Q_{ij}=\sqrt{k_{ij}}(V_i-V_j)R^{1/2},
\quad Z_{ij}=(\|P_{ij}\|_F^2+\|Q_{ij}\|_F^2)/2,\quad m_{ij}'=\|P_{ij}Q_{ij}^*\|_1.
\]
The mean factors are P_u=(a_i U_i+a_j U_j)R^{1/2}/sqrt(w_ij), Q_u similarly, so A_i+A_j=P_u Q_u^*+P_ij Q_ij^* exactly by the orthogonal transformation in the two-index space. The pair alignment error on the contrast alone is at least its own minimal alignment error, hence
\[
0\le Z_{ij}-m_{ij}'\le e_{ij}. \tag{4}
\]

We next show
\[
|\mu_{ij}-m_{ij}'|\le C\varepsilon Z_{ij},\qquad
\sum_{i<j}Z_{ij}\le C(M_0+E). \tag{5}
\]
Write U_i=[T_i;B_i] with T_i positive definite and B_i the bottom block. Then T_i=(I-B_i^*B_i)^{1/2}, ||B_i||_op=O(epsilon), T_i=I+O_op(epsilon^2). The Sylvester identity for T_i-T_j and the lower eigenvalue bounds imply
\[
\|T_i-T_j\|_F\le C\|B_i^*B_i-B_j^*B_j\|_F\le C\varepsilon\|B_i-B_j\|_F .
\]
The core condition number is bounded, so the same estimate holds after right multiplication by R^{1/2} (multiply the constants by sqrt(M/m)). Thus the contrast's top projection has Frobenius norm at most C epsilon times its full Frobenius norm. Any weighted mean frame with the weights normalized to sum 1 has invertible top block I+O_op(epsilon^2) and bottom block O_op(epsilon); its range is a graph of norm O(epsilon). Its orthogonal projection differs from the coordinate top projection by O_op(epsilon), as follows by writing a normalized graph isometry and expanding its projection. Consequently, the projection of any contrast onto any such mean range costs at most C epsilon times its Frobenius norm. This applies on the right as well.

Both mean factors P_u,Q_u have smallest nonzero singular value >=c/sqrt r (positive comparable weights and top blocks bounded below) and contrast operator norms <=C epsilon/sqrt r. In row and column coordinates of the pair mean ranges, the top r-by-r block of the pair sum has smallest singular value >=c/r-C epsilon^2/r>=c/(2r), whereas the bottom block has operator norm <=C epsilon^2/r. Its off-diagonal blocks have combined trace norm <=C epsilon Z_ij by the projection estimates and trace Hölder. The sum of singular values after rank r is the trace-norm distance to matrices of rank at most r (Eckart--Young--Mirsky), so it is 1-Lipschitz in trace norm. Removing the off-diagonal blocks leaves a block diagonal matrix for which the tail is exactly the bottom-block trace norm. The bottom block differs from the full contrast product by trace norm <=C epsilon Z_ij. This proves the first bound (5); (4) and absorption of C epsilon Z_ij give the second. The same argument gives uniform bounds sigma_r(A_i+A_j)>=c/r and sigma_{r+1}(A_i+A_j)<=C epsilon^2/r, the latter directly by the rank-r mean product approximation.

### 1.2 Global means and two complementary contrast blocks

Set w=(sqrt(a_1),sqrt(a_2),sqrt(a_3)), X_w=X(w tensor I_r), Y_w similarly, and X_c=X[(I-ww^*) tensor I_r], Y_c similarly. Then XY^*=X_w Y_w^*+X_c Y_c^*. The weighted variance identity gives
\[
X_c X_c^*=\sum_{i<j}(a_i+a_j)P_{ij}P_{ij}^*
\]
by expanding, and similarly Y. It also holds for the squared Frobenius norms of any projected factors. Thus the full centered energy Z_c=(||X_c||_F^2+||Y_c||_F^2)/2 is at most sum Z_ij, and the projections of X_c,Y_c onto their full mean ranges cost at most C epsilon times their respective Frobenius norms by the same identity. Remove the centered product's terms meeting those mean ranges; the trace norm error is <=C epsilon Z_c. The remaining product lives in the perpendicular row and column spaces, so its trace norm adds to the mean product's. It follows that
\[
n\le e_w+h_c+C\varepsilon Z_c,
\quad e_w=\tfrac12 b^2(X_w^*X_w,Y_w^*Y_w),
\quad h_c=Z_c-\|X_cY_c^*\|_1.
\]
The mean Grams have eigenvalues >=c/r; compression of (3) gives their difference Frobenius norm <=C sqrt(E/r). The square-root Sylvester identity and inverse lower spectral bound give their square-root difference Frobenius norm <=C sqrt E. Hence e_w<=C E.

Fix a pair and its real unit contrast v=(sqrt(a_j)e_i-sqrt(a_i)e_j)/sqrt(w_ij) in w-perp; complete to a real orthonormal basis v,v'. Set P_v=X(v tensor I_r), Q_v=Y(v tensor I_r) and analogously v'. These are P_ij,Q_ij for the selected v. We have X_cY_c^*=P_vQ_v^*+P_v'Q_v'^* and
\[
P_v^*P_v+P_{v'}^*P_{v'}=\sum_{k<l}(a_k+a_l)P_{kl}^*P_{kl},
\]
the matrix-valued weighted variance identity. Pair alignment and (2) give
\[
\|P_{kl}^*P_{kl}-Q_{kl}^*Q_{kl}\|_1\le C\sqrt{Z_{kl}e_{kl}}.
\]
Subtract the variance identities for X,Y and subtract the selected contrast difference. Cauchy--Schwarz bounds the complementary Gram difference trace norm by C sqrt(E sum Z_kl). Thus its alignment energy minus product trace norm is at most this quantity, by b^2<=||G-H||_1. The selected contrast's corresponding deficit is <=e_ij by (4). The reverse trace triangle inequality for the two product blocks now gives
\[
h_c\le2m_{ij}'+e_{ij}+C\sqrt{E\sum Z_{kl}}.
\]
Combining with (5) and the mean estimate proves the second part of (1). Crucially all errors are relative to E and M_0, not to epsilon^2 or to total input mass.

## 2. Pair entropy penalty from weak majorization, without absolute errors

Normalize all Schatten p-deficits by r^{1-1/p}; denote their pair sum by D and full deficit by N. This leaves the ratio unchanged. For a pair write d_J for its normalized p-deficit, e_J for its trace deficit, mu_J for its tail mass. Let t=(r w_J lambda_k(R))_{k<=r}, s=(r sigma_k(A_i+A_j))_{k<=r} in decreasing order. Both vectors lie in a fixed positive compact interval [c,C], by Section 1.1 and the bounds on R, and s is weakly majorized by t by the Ky Fan inequalities for singular values of a sum. Use the increasing convex scalar function x^p-p c^{p-1}x on [c,C] (extend constantly below c). The majorization inequality yields
\[
r^{-1}\sum_k(t_k^p-s_k^p)\ge p c^\delta(e_J+\mu_J).
\]
Indeed r^{-1}sum t_k=w_J and r^{-1}sum s_k=w_J-e_J-mu_J. Put u=(r^{-1}sum s_k^p)^{1/p}, v=(r^{-1}sum t_k^p)^{1/p}; both stay bounded above and below, and v>=u. Concavity of the 1/p power gives v-u>=(c/v)^delta(e_J+mu_J). The normalized output norm is (u^p+r^{p-1}sum_{k>r}sigma_k^p)^{1/p}. The increment over u is at most p^{-1}u^{-delta}sum_{k>r}sigma_k(r sigma_k)^delta. If b_J=max_{k>r} r sigma_k, then, with a uniform C_1,
\[
d_J\ge e^{-C_1\delta}\left[e_J+\mu_J\left(1-\exp[-\delta(\log(1/b_J)-2C_1)]\right)\right]. \tag{6}
\]
If the tail vanishes, interpret its term as zero. The max b_J<=C epsilon^2->0 by Section 1.1, and also b_J<=r M_0. No additive error independent of the deficits occurs. In particular E<=exp(C_1 delta)D for small epsilon.

## 3. Transfer the numerator and force logarithmically small pair tails

We use [Agent 33's density linearization inequality](density-linearization-agent33.md), Section 3, N_p<=(sqrt(n_lin)+sqrt(pD_p))^2, with n_lin the trace deficit of the power-linearized inputs of the same p-norm weights. For clarity in the present model, after the normalization by r^{1-1/p}, the linearized inputs are
\[
a_i b_p U_i R_{\rm lin} V_i^*,\qquad
b_p=(r^{-1}\operatorname{tr}(rR)^p)^{1/p}=1+O(\delta),\quad R_{\rm lin}=R^p/\operatorname{tr}R^p.
\]
The eigenvalue ratios of R_lin to R are (r lambda)^delta divided by tr R(rR)^delta, hence all are 1+O(delta), uniformly in rank. The trace-deficit variational formula as minimum squared alignment error for the isometry factors therefore bounds the normalized n_lin by (1+O(delta))n. Consequently
\[
N\le\big(\sqrt{(1+O(\delta))n}+\sqrt{pD}\big)^2. \tag{7}
\]

Consider any subsequence with delta L N/D>=kappa>0, L=log(1/delta). Equation (7) gives n>0, N<=(1+o(1))n and D=O(delta L n). From (6), E=O(D), and the first part of (1) gives n=O(delta L). Hence D=O(delta^2 L^2). Since log(1/b_J)-2C_1>=1 for all nonzero tails eventually, (6) first yields D>=c delta M_0, so M_0=O(delta L^2). The subpolynomial-rank assumption then forces r M_0<=exp(-(1-o(1))L). Thus for every nonzero tail log(1/b_J)-2C_1 >= (1-o(1))L. Equation (6) improves to
\[
D\ge(1-o(1))\delta L M_0,\qquad M_0=O(n). \tag{8}
\]
The inequality uses monotonicity of 1-exp(-delta x) and delta L->0, so arbitrarily smaller singular values are allowed. Also E=o(n). Substitution into (1) gives n<=2mu_ij+o(n) separately for every pair, since epsilon->0. Summing yields M_0>=3n/2-o(n). In particular zero tail mass is impossible along a positive-ratio subsequence. Combining (7)-(8) gives limsup delta L N/D<=2/3. All subsequences with positive lower bound obey this, and the other sequences cannot violate the upper bound.

Sharpness follows from the cyclic rank-one family tensored with R, already proved in Agent 7's common-core theorem; take epsilon^2=delta. This proves the stated result.

## 4. Remaining obstruction

The proof is relative and independent of leading tangent cancellation. The subpolynomial-rank condition is used only in Section 3 to convert trace tail mass O(delta L^2) into a bound on each normalized singular value r sigma. It can equivalently be replaced by a condition on tail effective spectral concentration (each r sigma <= delta^{1-o(1)}). Large rank with sparse concentration of contrast energy is not addressed by that step, even though Section 1's contrast inequality is uniform in arbitrary rank. A uniform spectral localization argument that charges only the tail mass contributing to actual trace cancellation may remove this restriction. Agent 7's arbitrary-rank nondegenerate theorem remains complementary. Source: Audenaert--Kittaneh Problem 7, arXiv:1201.5232v3; Lee arXiv:2611.30356. Dependencies: Agent 33 density linearization (including matrix entropy joint convexity), elementary Gram/majorization and singular-value inequalities. No unrestricted coefficient improvement, full original solution, established novelty, or formal verification is claimed.
