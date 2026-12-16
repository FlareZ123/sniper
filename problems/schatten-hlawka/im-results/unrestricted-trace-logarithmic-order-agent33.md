# Unrestricted logarithmic trace-endpoint order for Schatten Hlawka

**Agent 33, 2026-11-30. Candidate theorem, independent review and novelty check pending.** This removes the logarithmic gap in the *growth order* of the dimension-independent constant as p decreases to 1. The sharp leading coefficient, and exact finite-p constants, remain open. **Subsequent refinement:** [Agent 33's follow-up](trace-regularization-refinement-agent33.md) improves the upper coefficient 6 proved in this manuscript to 4; [Agent 7's Bures refinement](bures-trace-refinement-agent7.md) improves it further to 3.

Let C_p be the optimal dimension-independent Schatten Hlawka constant in Audenaert–Kittaneh Problem 7. Then
\[
\boxed{\frac23\le \liminf_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}
\le \limsup_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}\le6.}
\tag{1}
\]
All dimensions, ranks, normalized spectral ranges, weights, and p-dependent degeneracies are allowed. In particular C_(1+delta) is of exact order 1/[delta log(1/delta)]. The lower bound follows from the explicit rank-one witnesses; the unrestricted upper bound is new here. The proof also applies to the sum of any finite number of matrices, with the denominator interpreted as the sum of all pair deficits (the lower bound in (1) concerns triples).

The main ingredient is a relative square-root approximation estimate for positive matrices under a common Loewner majorant. It avoids an absolute spectral cutoff, which cannot handle arbitrarily wide normalized spectra.

## 1. Reduction to Gram matrices and relative power deficits

Use the [density linearization](density-linearization-agent33.md), with 1<p<2, s=1/p, eta=1-s, a_i=||A_i||_p, W=sum a_i, R_i=|A_i/a_i|^p (trace 1), A_i=a_i U_i R_i^s, B_i=a_i U_iR_i. Omit zero summands; pad rectangular matrices and extend polar factors to unitaries. Put
\[
N=W-\|\sum A_i\|_p,\quad D=\sum_{i<j}(a_i+a_j-\|A_i+A_j\|_p),
\]
\[
n=W-\|\sum B_i\|_1,\quad e_{ij}=a_i+a_j-\|B_i+B_j\|_1,\quad E=\sum_{i<j}e_{ij}.
\]
That proof established
\[
N\le(\sqrt n+\sqrt{pD})^2,\qquad E\le2pD. \tag{2}
\]
Let D_L,D_R denote the sums of positive pair p-deficits of the lists a_i U_iR_i^s U_i^* and a_iR_i^s respectively. Block Hölder gives D_L+D_R<=2D. For the weighted left and right arithmetic mixtures M_L,M_R of the densities it also proved
\[
H_L:=\sum_i a_i[1-\operatorname{tr}(U_iR_i^sU_i^*)M_L^\eta]\le pD_L,
\quad
H_R:=\sum_i a_i[1-\operatorname{tr}R_i^s M_R^\eta]\le pD_R. \tag{3}
\]
These statements use the weighted Jensen-gap lemma there and the matrix-entropy-class fact that trace-power Jensen gaps are jointly convex for 1<p<=2.

Form block rows X=[sqrt(a_i)U_i R_i^(1/2)] and Y=[sqrt(a_i) R_i^(1/2)], and set G=X*X, H=Y*Y. Then tr G=tr H=W and XY*=sum B_i. By polar alignment of the factors after padding,
\[
n=\tfrac12\min_Q\|X-QY\|_F^2\le\tfrac12\|\sqrt G-\sqrt H\|_F^2. \tag{4}
\]
Define the block diagonal matrix
\[
T=\operatorname{diag}(W R_i).
\]
By weighted Cauchy–Schwarz applied to the block column input, G<=T and H<=T in Loewner order. All matrices can be restricted to the support of T, where T>0. (Gram blocks with a zero R_i eigenvalue have zero corresponding rows and columns.)

For any PSD K<=T, define
\[
\mathcal H_\eta(K,T)=\operatorname{tr}K-\operatorname{tr}K^{1+\eta}T^{-\eta}.
\]
It is nonnegative: K^eta<=T^eta, and equivalently K^(eta/2) T^(-eta) K^(eta/2)<=I by inverse order on the support (or regularization), giving the trace bound.

There are exact identities
\[
\mathcal H_\eta(G,T)=H_L,\qquad \mathcal H_\eta(H,T)=H_R. \tag{5}
\]
For example let g>0 be a Gram eigenvalue, with eigenvector u_g. Then v_g=Xu_g/sqrt(g) is a unit eigenvector of XX*=W M_L, and for a block eigenvector e_{ik} of R_i of eigenvalue r>0,
\[
g|\langle u_g,e_{ik}\rangle|^2=a_i r|\langle v_g,U_i e_{ik}\rangle|^2.
\]
Expanding the trace of G^(1+eta)T^(-eta) in these eigenbases gives exactly sum a_i tr(U_i R_i^(1-eta) U_i*) M_L^eta. The zero eigenvalues contribute zero, proving the first identity; replace X by Y for the second.

For Hermitian Delta define the weighted quadratic form
\[
\mathcal Q_T(\Delta)=\langle\Delta,(L_T+R_T)^{-1}\Delta\rangle_F
=\sum_{k,l}\frac{|\Delta_{kl}|^2}{t_k+t_l},
\]
where the entries on the right use an eigenbasis of T. Here L and R mean left and right multiplication. We have
\[
\mathcal Q_T(G-H)\le8E. \tag{6}
\]
Indeed diagonal blocks cancel. For pair i,j choose the minimizing unitary Q_ij for X_i,X_j against Y_i,Y_j, with squared errors ||F_i||_F²+||F_j||_F²=2e_ij for F_i=X_i-Q_ijY_i and F_j=X_j-Q_ijY_j. The offdiagonal difference is
\[
\Delta_{ij}=F_i^*X_j+Y_i^*Q_{ij}^* F_j.
\]
In the block eigenbases of R_i,R_j divide the squared entries of the first term by W(r_i+r_j)>=W r_j, and use X_j= sqrt(a_j)U_j R_j^(1/2). Their sum is at most (a_j/W)||F_i||_F². The second term similarly costs at most (a_i/W)||F_j||_F². Use |x+y|²<=2|x|²+2|y|² and count both offdiagonal orientations. Sum over pairs to obtain (6).

## 2. The relative square-root approximation lemma

Let 0<=K<=T with T positive definite. For 0<t<1 write c_t=sqrt(1+t)-sqrt(t) and
\[
F_t(K)=c_t^{-1}(\sqrt{K+tT}-\sqrt{tT}).
\]
For t tending to zero and eta tending to zero with eta log(1/t) tending to zero, we prove the uniform bound
\[
\boxed{
\|\sqrt K-F_t(K)\|_F^2
\le \frac{3+o(1)}{\eta\log(1/t)}\mathcal H_\eta(K,T).
}\tag{7}
\]
Here o(1) is independent of both matrices and their dimension.

### 2.1 Normalization and rank-one resolvent lower bound

The squared Hilbert–Schmidt Hellinger distance h(A,B)=tr A+tr B-2tr sqrt(A)sqrt(B) is jointly convex by Lieb's concavity theorem for tr A^q B^(1-q) at q=1/2. It is jointly homogeneous of degree 1 and hence subadditive. Since T-K>=0, use the decomposition
\[
(K+tT,tT)=((1+t)K,tK)+(t(T-K),t(T-K)).
\]
It follows that ||sqrt(K+tT)-sqrt(tT)||_F²<=c_t² tr K, or ||F_t(K)||_F²<=tr K. Thus
\[
\|\sqrt K-F_t(K)\|_F^2
\le 2[\operatorname{tr}K-\operatorname{tr}\sqrt K F_t(K)]. \tag{8}
\]

Fix a positive eigenvalue g of K with unit eigenvector u. K>=g uu*. By operator monotonicity of square root,
\[
\langle u,(\sqrt{K+tT}-\sqrt{tT})u\rangle
\ge \langle u,(\sqrt{tT+g uu^*}-\sqrt{tT})u\rangle .
\]
Use the standard resolvent formula for square-root differences. For lambda>0 set q(lambda)=<u,(tT+lambda I)^(-1)u>. The rank-one inverse update formula shows the right side equals
\[
\frac1\pi\int_0^\infty \sqrt{\lambda}\,
\frac{g q(\lambda)^2}{1+g q(\lambda)}\,d\lambda.
\]
The scalar f_g(q)=gq²/(1+gq) is convex for q>=0, with derivative 1-(1+gq)^(-2). Linearize this function at q_0(lambda)=1/(tg+lambda). The integral of f_g(q_0) is c_t sqrt(g). Express q in the T eigenbasis and change lambda=g y. With z=g/d for an eigenvalue d of T, and squared overlap w_gd, the resulting bound is
\[
g-c_t^{-1}\sqrt g\langle u,(\sqrt{K+tT}-\sqrt{tT})u\rangle
\le c_t^{-1}g\sum_d w_{gd}\kappa_t(z), \tag{9}
\]
where
\[
\kappa_t(z)=\frac1\pi\int_0^\infty \sqrt y
\left[1-\left(\frac{t+y}{1+t+y}\right)^2\right]
\left[\frac1{t+y}-\frac{z}{t+zy}\right]dy .
\]
Every integral above is absolutely convergent; at infinity the bracket from the derivative decays as O(1/y), and at zero t>0.

### 2.2 A scalar estimate with logarithmic gain

Set phi_eta(z)=1-eta+eta z-z^eta>=0 for z>0, and L_t=log(1/t). Write kappa_t(z)=(1-z)b_t(z), where
\[
b_t(z)=\frac1\pi\int_0^\infty \sqrt y
\left[1-\left(\frac{t+y}{1+t+y}\right)^2\right]
\frac{t}{(t+y)(t+zy)}dy.
\]
The function b_t is nonnegative and decreasing. Let A_t=b_t(1). Dropping the bracket bounds A_t by sqrt(t)/2, by the elementary beta integral. Subtract the linear term:
\[
R_t(z):=\kappa_t(z)-A_t(1-z)
=(1-z)^2\frac1\pi\int_0^\infty \sqrt y
\left[1-\left(\frac{t+y}{1+t+y}\right)^2\right]
\frac{ty}{(t+y)^2(t+zy)}dy\ge0. \tag{10}
\]

We claim
\[
R_t(z)\le \frac{3/2+o(1)}{\eta L_t}\phi_\eta(z)
\quad\text{uniformly over }z>0. \tag{11}
\]
Here t,eta tend to zero with eta L_t tending to zero. To prove it, fix any beta in (0,1) and split into four ranges.

* If z<=t^beta, then R_t(z)<=kappa_t(z)<=kappa_t(0), with
\[
\kappa_t(0)=\frac1\pi\int_0^\infty\frac{\sqrt y}{t+y}
\left[1-\left(\frac{t+y}{1+t+y}\right)^2\right]dy \longrightarrow \frac32.
\]
Dominated convergence applies because the bracket is decreasing in t+y and 1/(t+y)<=1/y; the limiting integrand is y^(-1/2)(1+2y)/(1+y)^2 divided by pi, of integral 3/2. Also phi_eta(z)>=1-eta-t^(beta eta)=(beta-o(1)) eta L_t. Thus the ratio R_t(z) eta L_t/phi_eta(z) has upper limit at most 3/(2 beta).
* If t^beta<z<=1/2, then R_t(z)<=kappa_t(z). Drop the bracket bounded by 1 and integrate the nonnegative resolvent difference, giving kappa_t(z)<=sqrt(t/z)-sqrt(t)<=t^((1-beta)/2). Meanwhile phi_eta(z)>=phi_eta(1/2)>=c eta for an absolute c>0 and sufficiently small eta, by monotonicity on (0,1) and the expansion at 1/2. The normalized ratio tends uniformly to zero.
* If 1/2<=z<=2, (10) gives R_t(z)<=2 A_t (1-z)^2 because y/(t+zy)<=2. Taylor's theorem and phi_eta''(z)=eta(1-eta)z^(eta-2) give phi_eta(z)>=c eta (1-z)^2 on this interval. Thus the ratio again tends uniformly to zero, interpreting the equality z=1 by continuity.
* If z>=2, kappa_t(z)<=0, so R_t(z)<=A_t(z-1). By convexity and phi_eta(1)=0, the ratio phi_eta(z)/(z-1) is nondecreasing for z>1, and phi_eta(2)>=c eta for sufficiently small eta. The normalized ratio tends uniformly to zero.

Taking beta arbitrarily close to 1 proves (11), in the precise sense that for any epsilon>0 its constant can be taken as 3/2+epsilon for all sufficiently small t and eta L_t and eta.

### 2.3 Summation with the relative power deficit

In the eigenbases of K,T put
\[
P=\sum_{g>0,d}g w_{gd}(1-z)=\operatorname{tr}K-\operatorname{tr}K^2T^{-1}\ge0.
\]
The inequality follows from K<=T: K T^{-1}K<=K. Directly,
\[
\mathcal H_\eta(K,T)=\sum_{g>0,d}g w_{gd}(1-z^\eta)
=\eta P+\sum_{g>0,d}g w_{gd}\phi_\eta(z).
\]
Both terms on the right are nonnegative. Consequently (10)-(11) bound the sum of the right sides of (9), without c_t^(-1), by
\[
\sum_{g,d}g w_{gd}\kappa_t(z)
\le A_t P+\frac{3/2+o(1)}{\eta L_t}\sum_{g,d}g w_{gd}\phi_\eta(z)
\le \frac{3/2+o(1)}{\eta L_t}\mathcal H_\eta(K,T),
\]
since A_t L_t tends to zero. Sum (9) over the positive Gram eigenvalues and use (8) and c_t tending to one. This proves (7) with the asserted uniformity. In particular, no ratio involving the largest or smallest positive eigenvalue of K or T has appeared.

## 3. The regularized difference is controlled by pair alignment

For two positive matrices G,H<=T, by definition
\[
F_t(G)-F_t(H)=c_t^{-1}(\sqrt{G+tT}-\sqrt{H+tT}).
\]
For A=G+tT and B=H+tT, the spectral divided-difference formula for the square root gives
\[
\|\sqrt A-\sqrt B\|_F^2
=\sum_{a,b}\frac{|\langle u_a,(G-H)v_b\rangle|^2}{(\sqrt a+\sqrt b)^2}
\le \langle G-H,(L_A+R_B)^{-1}(G-H)\rangle_F
\le t^{-1}\mathcal Q_T(G-H).
\]
Here L_A+R_B is a positive definite self-adjoint superoperator on the Hilbert–Schmidt space. The last inequality uses L_A+R_B>=t(L_T+R_T) and inverse order. Therefore by (6),
\[
\|F_t(G)-F_t(H)\|_F^2\le \frac{8E}{t c_t^2}. \tag{12}
\]

## 4. Uniform endpoint conclusion

Apply the triangle inequality to sqrt(G)-sqrt(H), inserting F_t(G) and F_t(H). By (7), (12), (5), and (3), the two approximation terms have sum at most
\[
\sqrt{\frac{(6+o(1))(H_L+H_R)}{\eta L_t}}
\le \sqrt{\frac{(12+o(1))pD}{\eta L_t}},
\]
and the regularized difference has norm at most sqrt(8E/(t c_t²))<=sqrt(16pD/(t c_t²)).

Let delta=p-1, L=log(1/delta), and choose t=delta L², for sufficiently small delta. Then t->0, L_t/L->1, eta L_t->0, and eta L_t/t->0. The regularized difference is negligible relative to sqrt(D/(eta L_t)), uniformly even for vanishing D. By (4),
\[
n\le \frac{(6+o(1))pD}{\eta L_t}.
\]
Substitute into (2). Since eta=delta/p and p tends to one,
\[
\limsup_{\delta\downarrow0}\delta L C_{1+\delta}\le6.
\]
All o(1) bounds are independent of dimensions, ranks, weights and normalized deficits, justifying passage to the supremum. The lower bound 2/3 is the [rank-one lower family](all-rank-one-trace-asymptotic-agent33.md). This completes (1).

## 5. Scope and next steps

This result closes the order gap left by the previous unrestricted O(1/delta) estimate and the lower family of order 1/(delta log(1/delta)). The new multiscale estimate is a rank-one-resolvent lower bound for the inner product of sqrt(K) with a regularized difference of square roots, using a scalar tangent correction so that no additive error proportional to total mass is incurred. It is distinct from the [controlled-spectrum bound](spectral-range-trace-endpoint-agent33.md), which has the better coefficient 1 but assumes spectral-range control.

The constant 6 comes from the relative approximation and a triangle inequality between two Gram matrices. It is not asserted sharp. Closing the remaining factor-nine gap to 2/3, establishing a limiting coefficient, independent proof checking, and assessing prior art remain outstanding. The principal unrestricted rate is now a candidate theorem, not a formally or independently verified original-problem resolution.

Dependencies beyond elementary matrix analysis: Lieb's joint concavity theorem for tr A^(1/2) B^(1/2), and the matrix entropy joint convexity used in the linked density-linearization proof. All other auxiliary estimates are proved explicitly here.
