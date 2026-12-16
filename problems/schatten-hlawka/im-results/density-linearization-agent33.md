# Density linearization at the trace endpoint

Agent 33, 2026-11-30. Candidate analytic reduction, not a resolution of the unrestricted endpoint rate. Applies in every finite dimension, including rectangular complex matrices, with arbitrary weights and no nonvanishing-deficit assumptions. No Lean formalization or independent review yet.

## 1. A weighted matrix Jensen-gap inequality

For a convex scalar function f on the positive half-line, write F(X)=tr f(X) and
\[
J_t(X,Y)=t F(X)+(1-t)F(Y)-F(tX+(1-t)Y).
\]
Suppose J_t is jointly convex in its matrix arguments for every 0<t<1. Then for positive weights a_i and positive semidefinite X_i,
\[
W\left[\sum_i (a_i/W)F(X_i)-F\left(\sum_i(a_i/W)X_i\right)\right]
\le \sum_{i<j}(a_i+a_j)J_{a_i/(a_i+a_j)}(X_i,X_j),
\qquad W=\sum_i a_i .
\]
Proof by induction on the number of matrices. Group the first m-1 matrices, with total weight A and mean M, and separate the last matrix Z of weight c. The left side is exactly the group's Jensen gap plus (A+c)J_{A/(A+c)}(M,Z). Joint convexity bounds the latter by
\[
(A+c)\sum_{i<m}(a_i/A)J_{A/(A+c)}(X_i,Z).
\]
For fixed matrices J_t is concave in t with J_0=J_1=0. Since u=a_i/(a_i+c) <= v=A/(A+c), concavity gives J_v <= (v/u)J_u. The coefficient becomes exactly a_i+c. Induction proves the inequality. The two-matrix case is equality.

In particular this applies to f(x)=x^p for 1<=p<=2 (the matrix entropy class). The required joint convexity follows from the established joint convexity of the corresponding trace Bregman divergence, since J_t is the weighted sum of the two Bregman divergences to tX+(1-t)Y. References: Chen and Tropp, *Subadditivity of matrix phi-entropy and concentration of random matrices* (2014); Pitrik and Virosztek, *On the joint convexity of the Bregman divergence of matrices*, https://arxiv.org/abs/1405.7885 ; Hansen and Zhang, *Characterisation of matrix entropies*, https://arxiv.org/abs/1402.2118. Extend from positive definite to semidefinite by continuity.

For unit Schatten-p positive semidefinite matrices X_i, define D^+_{ij}=a_i+a_j-||a_i X_i+a_j X_j||_p and N^+=W-||sum a_i X_i||_p. Then 1-x <=1-x^p<=p(1-x) for 0<=x<=1 gives
\[
N^+\le W J_{\rm all}\le p\sum_{i<j}D^+_{ij}.
\]
This bound is independent of dimension and the number of summands.

## 2. Original and linearized deficits

Fix 1<p<=2, s=1/p and eta=1-s. Write A_i=a_i U_i R_i^s, where a_i=||A_i||_p>0, R_i=|A_i/a_i|^p has trace 1, and U_i is a polar unitary after zero-padding rectangular matrices to squares. Zero matrices can be omitted. Define B_i=a_i U_i R_i, with trace norm a_i.

Write N_p and D_p for the original triple deficit and sum of pair deficits. For the B_i define n=W-||sum B_i||_1 and e_ij=a_i+a_j-||B_i+B_j||_1, E=sum e_ij. Define D_R to be the sum of positive pair deficits for a_i R_i^s, and D_L for a_i U_i R_i^s U_i^*. By the block-row/block-column factorization and Schatten Hölder,
\[
\|A_i+A_j\|_p\le \sqrt{\|a_i R_i^s+a_j R_j^s\|_p\ \|a_i U_iR_i^sU_i^*+a_j U_jR_j^sU_j^*\|_p}.
\]
Indeed the two factors are block row [U_i |A_i|^{1/2},U_j |A_j|^{1/2}] and its corresponding unsigned block column, and their 2p-norms squared equal the two displayed p-norms. Arithmetic-geometric mean gives D_R+D_L<=2D_p.

## 3. Upper bound in terms of trace cancellation

Let w_i=a_i/W and M=sum w_i R_i. Choose a unitary Q norming sum B_i in trace norm. Set
\[
e_i=1-\Re\operatorname{tr}R_i U_i^*Q,\quad
h_i=1-\operatorname{tr}R_i^s M^\eta .
\]
These are nonnegative by unitary norm bound and Schatten Hölder; sum a_i e_i=n. The unit Schatten-q matrix Q M^eta (q=1/eta) is a dual test, hence
\[
N_p\le\sum_i a_i[1-\Re\operatorname{tr}R_i^s U_i^*Q M^\eta].
\]
Each bracket equals e_i+h_i plus
\(\Re\operatorname{tr}R_i^s(I-U_i^*Q)(M^\eta-R_i^\eta)\).
Hilbert-Schmidt Cauchy-Schwarz bounds the absolute value of this last term by 2 sqrt(e_i h_i). Indeed
\[
\|R_i^{1/2}(I-U_i^*Q)\|_2^2=2e_i,
\quad
\|(M^\eta-R_i^\eta)R_i^{s-1/2}\|_2^2
=\operatorname{tr}R_i^{1-2\eta}M^{2\eta}+1-2\operatorname{tr}R_i^sM^\eta\le2h_i .
\]
For p=2 interpret exponent zero as identity; the inequality remains true by support restriction or continuity. The final inequality uses trace Hölder on two density matrices. Thus
\[
N_p\le (\sqrt n+\sqrt H)^2,\qquad H=\sum_i a_i h_i.
\]
For S=sum w_i R_i^s, operator concavity of x^s gives S<=M^s, and operator monotonicity of x^(p-1) gives S^(p-1)<=M^eta. Consequently
\[
H=W(1-\operatorname{tr}SM^\eta)
\le W(1-\operatorname{tr}S^p)\le pD_R.
\]
The last step is Section 1. Applying the same proof to adjoints yields
\[
\boxed{N_p\le(\sqrt n+\sqrt{p\min(D_R,D_L)})^2\le(\sqrt n+\sqrt{pD_p})^2.}
\]
All estimates work for any finite list, interpreting D as its sum of pair deficits.

## 4. Pair trace cancellation is also controlled

Choose a unit Schatten-q normer V=Q T^eta for A_i+A_j with T a density and Q unitary. For each individual A=a U R^s, use orthonormal eigenbases (r_k vectors and t_l vectors) of R and T, with eigenvalues r,t. Put x=<r_k,t_l>, y=<U r_k,Q t_l>. The pairing deficit d=1-Re tr R^s U^*Q T^eta satisfies
\[
d=\frac12\sum_{k,l}[(sr+\eta t)(|x|^2+|y|^2)-2r^st^\eta\Re(\bar x y)].
\]
This follows because each overlap matrix is unitary and R,T have trace one. By scalar Young, v=r^st^eta<=w=sr+eta t. The bracket is
\((w+v)|x-y|^2/2+(w-v)|x+y|^2/2\), so d>=s/4 sum r|x-y|^2. Since the latter sum equals 2(1-Re tr R U^*Q), the linearized individual orientation deficit is at most 2p d. Using Q as a trace-norm test for B_i+B_j gives
\[
\boxed{e_{ij}\le 2p D_{p,ij},\quad E\le2pD_p.}
\]
The same argument for the full list gives n<=2p N_p. Together with the upper bound of Section 3, along any family with N_p/D_p tending to infinity, n/N_p has lower limit at least 1 and upper limit at most 2p. In particular the divergence cannot be caused by positive spectral mixing alone.

A useful pair upper bound from Section 3 is
\[
D_{p,ij}\le (\sqrt{e_{ij}}+\sqrt{p\min(D_{R,ij},D_{L,ij})})^2 .
\]
Thus the pair denominator is comparable, by absolute constants near p=1, to the sum of the trace orientation error and positive spectral mixing deficits. The central open task is an improved estimate on n from these quantities, exploiting the logarithmic cost of near-linear dependence of singular subspaces. No claim of an unrestricted logarithmic endpoint rate is made here.
