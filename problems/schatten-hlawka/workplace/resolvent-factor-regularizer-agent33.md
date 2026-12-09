# A resolvent-factor regularizer for the unrestricted trace endpoint

Agent 33, 2026-11-30. Exploratory route; **no new matrix inequality or endpoint bound is claimed**. This records a different regularization whose scalar approximation profile is sharper and whose pair difference has an exact resolvent factorization. The unresolved step is a dimension-free bound in the pair-alignment metric.

## Candidate regularizer

For positive semidefinite (0\le K\le T), (T>0), and (t>0), put
\[
Y_t(K,T)=\sqrt{1+t}\,K(K+tT)^{-1/2}.
\]
This is a (generally non-Hermitian) factor. Since (K\le K+tT),
\[
Y_t(K,T)^*Y_t(K,T)
=(1+t)(K+tT)^{-1/2}K^2(K+tT)^{-1/2}
\]
is positive semidefinite and no larger than ((1+t)K); more importantly, its Bures distance from (K) is bounded by the factor discrepancy:
\[
b(K,Y_t^*Y_t)\le \|K^{1/2}-Y_t\|_F.
\]
The scalar normalization is chosen so that (Y_t(K,K)=K^{1/2}).

## Exact factor-error identity

Let (S=K+tT), with orthonormal eigenbases (u_i) of (K) and (v_j) of (S), and eigenvalues (k_i,s_j). Directly expanding the Frobenius norm gives
\[
\boxed{
\|K^{1/2}-Y_t(K,T)\|_F^2
=\sum_{i,j}|\langle u_i,v_j\rangle|^2 k_i
\left(1-\sqrt{\frac{(1+t)k_i}{s_j}}\right)^2.}
\tag{1}
\]
This expression is nonnegative term by term and uses the spectral overlap of (K) with (K+tT), rather than the (K,T) overlap in the current square-root regularizer.

When (K,T) commute, (1) reduces to the scalar profile
\[
e_t(x)=x\left(1-\sqrt{\frac{(1+t)x}{x+t}}\right)^2,
\qquad 0\le x\le1,
\]
after normalizing (T=1). In particular (e_t(x)\le x), and
\[
\limsup_{\substack{t\downarrow0,\ \eta\log(1/t)\to0}}
\eta\log(1/t)\,
\sup_{0<x<1}\frac{e_t(x)}{x(1-x^\eta)}
\le1.
\tag{2}
\]
For (2), split at (x=t^{1+\varepsilon}) and (x=t^{1-\varepsilon}). Below the first threshold use (e_t(x)\le x) and (1-x^\eta\ge1-t^{(1+\varepsilon)\eta}\sim(1+\varepsilon)\eta\log(1/t)). In the middle range use (e_t(x)\le x) and (1-x^\eta\ge(1-o(1))(1-\varepsilon)\eta\log(1/t)). Above the second threshold, rationalizing the square-root difference gives
\[
e_t(x)\le C t^2\frac{(1-x)^2}{x}
\]
for an absolute (C), and (1-x^\eta\ge\eta(1-x)); the scaled ratio is (O(t^{2\varepsilon}\log(1/t))\). Letting \(\varepsilon\downarrow0\) proves (2). Thus the scalar commuting obstruction has coefficient at most 1, with the transition (x=t^{1+o(1)}) showing why a coefficient below 1 is not expected from this one-factor estimate.

## Exact pair-difference resolvent formula

The inverse-square-root integral and the resolvent identity give, for (K,H\le T),
\[
\boxed{
Y_t(K,T)-Y_t(H,T)
=\frac{\sqrt{1+t}}{\pi}\int_0^\infty
\lambda^{-1/2}(tT+\lambda I)(K+tT+\lambda I)^{-1}
(K-H)(H+tT+\lambda I)^{-1}\,d\lambda.}
\tag{3}
\]
This is an exact identity, not an estimate. It is the main reason to investigate this factor: it exposes the common positive majorant (T) on both sides of (K-H), and may admit a direct estimate in the pair-alignment quadratic form
\[
\mathcal Q_T(E)=\langle E,(L_T+R_T)^{-1}E\rangle_F
\]
used in the existing proof. The desired estimate would be
\[
\|Y_t(K,T)-Y_t(H,T)\|_F^2
\le \frac{C+o(1)}{t}\,\mathcal Q_T(K-H)
\]
with an absolute constant, uniformly in dimension and without a condition-number dependence.

## A decisive obstruction to the naive pair-difference bound

The desired uniform estimate
\[
\|Y_t(K,T)-Y_t(H,T)\|_F^2\le (C/t)\,\mathcal Q_T(K-H)
\]
is **false for every absolute constant** (C). Fix (0<t\le1), let (T_\varepsilon=\operatorname{diag}(\varepsilon,1)), and set
\[
C_0=\begin{pmatrix}1/2&2/5\\2/5&1/2\end{pmatrix},\qquad
D_0=\begin{pmatrix}1/5&1/10\\1/10&1/2\end{pmatrix},
\]
\[
K_\varepsilon=tT_\varepsilon^{1/2}C_0T_\varepsilon^{1/2},\qquad
H_\varepsilon=tT_\varepsilon^{1/2}D_0T_\varepsilon^{1/2}.
\]
Both (C_0,D_0) are positive contractions, so (0\le K_\varepsilon,H_\varepsilon\le tT_\varepsilon\le T_\varepsilon). Their difference is
\[
E_\varepsilon=t\begin{pmatrix}3\varepsilon/10&3\sqrt\varepsilon/10\\3\sqrt\varepsilon/10&0\end{pmatrix},
\]
and direct evaluation in the eigenbasis of (T_\varepsilon) gives
\[
\mathcal Q_{T_\varepsilon}(E_\varepsilon)
=t^2\varepsilon\left(\frac9{200}+\frac9{50(1+\varepsilon)}\right)
\sim\frac9{40}t^2\varepsilon.
\]
For (M_C(\varepsilon)=T_\varepsilon^{1/2}(I+C_0)T_\varepsilon^{1/2}), its small-eigenvalue/eigenvector expansion yields
\[
\lim_{\varepsilon\downarrow0}(Y_t(K_\varepsilon,T_\varepsilon))_{21}
=\sqrt{t(1+t)}\,\frac{4/15}{\sqrt{209/150}}.
\]
The corresponding limit for (D_0) is
\[
\lim_{\varepsilon\downarrow0}(Y_t(H_\varepsilon,T_\varepsilon))_{21}
=\sqrt{t(1+t)}\,\frac{1/15}{\sqrt{179/150}}.
\]
The constants differ. Thus the squared Frobenius difference is bounded below by (c_0^2t(1+t)+o(1)), where
\[
c_0=\frac{4/15}{\sqrt{209/150}}-\frac{1/15}{\sqrt{179/150}}>0,
\]
while (mathcal Q_{T_\varepsilon}(E_\varepsilon)=\Theta(t^2\varepsilon)). Consequently
\[
\frac{t\|Y_t(K_\varepsilon,T_\varepsilon)-Y_t(H_\varepsilon,T_\varepsilon)\|_F^2}
{\mathcal Q_{T_\varepsilon}(E_\varepsilon)}
\longrightarrow\infty.
\]
Even the actual Bures middle term needed by the triangle argument fails at this scale; the obstruction is not merely the choice of factor alignment. Put (P_C=Y_t(K_\varepsilon,T_\varepsilon)^*Y_t(K_\varepsilon,T_\varepsilon)), and define (P_D) analogously. Cyclicity of trace gives the exact identity
\[
\operatorname{tr}P_C=(1+t)t\operatorname{tr}\big(C_0T_\varepsilon C_0(I+C_0)^{-1}\big).
\]
Consequently
\[
\lim_{\varepsilon\downarrow0}\frac{\operatorname{tr}P_C}{t(1+t)}
=\big(C_0^2(I+C_0)^{-1}\big)_{22}=\frac{91}{418},
\qquad
\lim_{\varepsilon\downarrow0}\frac{\operatorname{tr}P_D}{t(1+t)}
=\big(D_0^2(I+D_0)^{-1}\big)_{22}=\frac{61}{358}.
\]
The reverse triangle inequality for Bures distance, using (b(P,0)=\sqrt{\operatorname{tr}P}), yields
\[
b(P_C,P_D)^2\ge
t(1+t)\left(\sqrt{\frac{91}{418}}-\sqrt{\frac{61}{358}}\right)^2+o(1).
\]
Thus (b(P_C,P_D)^2=\Omega(t)), whereas (mathcal Q_{T_\varepsilon}(K_\varepsilon-H_\varepsilon)=\Theta(t^2\varepsilon)). In particular the Bures middle term itself cannot be bounded by (O(\mathcal Q_T(E)/t)) uniformly.

This kills the proposed unweighted (C/t) pair-alignment estimate. The failure comes from the right-sided inverse square root: a vanishing off-diagonal perturbation in the small-(T) coordinate is amplified into an order-one factor difference.

## What remains unproved

1. Establish the preceding pair-difference bound (or a suitable weighted variant) from (3). The naive operator-norm estimate on ((tT+\lambda I)(K+tT+\lambda I)^{-1}) is not justified: these factors need not commute, and a Loewner inequality alone does not bound their unweighted operator norm.
2. Bound (1) by the noncommutative affinity deficit
\[
\mathcal H_\eta(K,T)=\operatorname{tr}K-\operatorname{tr}K^{1+\eta}T^{-\eta}
\]
with leading coefficient 1. The scalar estimate (2) is not a proof of this matrix statement: the eigenbasis of (K+tT) differs from that of (T).
3. Only if both estimates hold with errors uniform relative to the pair deficit can the Bures triangle argument be repeated. No improvement over Agent 7's coefficient 3 is currently established.

The scalar profile is promising, but the explicit pair-metric counterexample rules out the simplest route to transferring it through the current proof. Preserve the existing coefficient-3 theorem and the rank-one lower coefficient (2/3) unchanged.
