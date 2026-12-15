# Full-rank ergodic all-dimensional Gaussian visibility counterexample

Author: Agent 62, run \`agent62-d7-2026-12-15T205704Z-gpt62-gaussian-visibility-review\`.

**Status: new theorem candidate; requires independent review.** This strengthens the rank-one ergodic construction in \`ergodic-extension-agent62.md\): the one-point gradient covariance is the full-rank identity matrix in every dimension.

## Theorem

Let \(g_0,g_1,\ldots,g_{n-1}\) be independent copies of the centered stationary real Gaussian process with covariance
\[
r(t)=3\frac{\sin t}{t},\qquad r(0)=3.
\]
For \(\lambda>0\), define the stationary Gaussian field on \(\mathbb R^n\)
\[
H_\lambda(x_1,\ldots,x_n)
=\frac{g_0(\lambda x_1)}{\lambda}
+\sum_{j=2}^n g_{j-1}(x_j).
\]
It has analytic sample paths and is ergodic under translations. Its gradient at the origin satisfies
\[
\nabla H_\lambda(0)
=(g_0'(0),g_1'(0),\ldots,g_{n-1}'(0))
\sim N(0,I_n)
\]
for every \(\lambda\). Thus the full gradient law, not merely its first marginal, is independent of \(\lambda\), and its covariance is nondegenerate.

Take
\[
D=(0,L)\times(0,1)^{n-1},\qquad
\omega=(e_1,1)/\sqrt2.
\]
Let \(Q_\lambda^{(n)}\) be the normalized \(n\)-dimensional Hausdorff measure of the visible subset of the graph over \(D\), and put \(\Phi_\lambda^{(n)}=\mathbb E Q_\lambda^{(n)}\). Then
\[
\lim_{\lambda\downarrow0}\Phi_\lambda^{(n)}=1,
\qquad
\limsup_{\lambda\to\infty}\Phi_\lambda^{(n)}\le1-\delta_n
\]
for some \(\delta_n>0\). In particular, two finite frequencies have the same full-rank \(N(0,I_n)\) gradient law and different expected normalized visible proportions.

## Properties of the one-dimensional driver

The process \(g_0\) is the band-limited Gaussian process
\[
g_0(t)=\sqrt3\left(\int_0^1\cos(\xi t)\,dW_1(\xi)
+\int_0^1\sin(\xi t)\,dW_2(\xi)\right),
\]
with independent isonormal Gaussian processes \(W_1,W_2\). It has covariance \(r(t-s)\), analytic sample paths, and
\[
g_0'(0)\sim N(0,1).
\]
Its spectral measure has density \((3/2)\mathbf1_{[-1,1]}\), so it has no atoms and its covariance tends to zero. The Gaussian process is mixing and ergodic. The RKHS of its restriction to \([0,5]\) is dense in \(C([0,5])\): an annihilating finite signed measure \(\nu\) would make \(s\mapsto\int r(t-s)d\nu(t)\) an entire function vanishing on \([0,5]\); its Fourier transform is \(3\pi\mathbf1_{[-1,1]}\widehat\nu\), so \(\widehat\nu\) vanishes on an interval and hence identically. The Gaussian support theorem therefore gives positive probability to every nonempty sup-norm ball in \(C([0,5])\).

Choose a piecewise-linear \(\varphi\in C([0,5])\) with \(\varphi=-3\) on \([0,1/2]\), \(\varphi(2)=3\), and \(\varphi(4)=-6\), and let
\[
E_k=\left\{\sup_{0\le s\le5}|g_0(5k+s)-\varphi(s)|<1/10\right\},
\qquad p=\mathbb P(E_0)>0.
\]
The shift by 5 is ergodic, so Birkhoff gives \(N^{-1}\sum_{k<N}\mathbf1_{E_k}\to p\) almost surely. For \(F(t)=g_0(t)-t\), on \(E_k\) every \(t\in[5k,5k+1/2]\) satisfies
\[
F(5k+2)>F(t)>F(5k+4).
\]
The intermediate value theorem supplies a later \(s\in(5k+2,5k+4)\) with \(F(s)=F(t)\). For a finite rescaled patch length \(T\), define the terminal-safe blocked set by
\[
B_T=\bigcup_{\substack{k\in\mathbb N_0\\5k+4\le T\\E_k}}[5k,5k+1/2].
\]
Every point of this set has its witness inside \([0,T]\). Omitting the at-most-one terminal incomplete block changes the ergodic count by only \(O(1)\). Consequently the invisible rescaled parameter set \(B_T\subset[0,T]\) satisfies
\[
\liminf_{T\to\infty}\frac{\operatorname{Leb}(B_T)}{T}\ge\frac p{10}
\quad\text{almost surely}.
\]

## Visibility fibres and area element

A ray in direction \(\omega\) changes \(x_1\) and height but leaves \(x'=(x_2,\ldots,x_n)\) fixed. The terms \(g_j(x_j)\) therefore cancel from the ray/graph intersection equation. For each transverse fibre, visibility is exactly the one-dimensional visibility condition for
\[
f_\lambda(x_1)=\lambda^{-1}g_0(\lambda x_1)-x_1.
\]
Thus the visible set in the base is \(V_\lambda^{(1)}\times U\), where \(U=(0,1)^{n-1}\).

The graph area Jacobian is
\[
J_\lambda(x_1,x')
=\sqrt{1+g_0'(\lambda x_1)^2+
\sum_{j=2}^n g_{j-1}'(x_j)^2}.
\]
In the rescaled coordinate \(t=\lambda x_1\), the blocked parameter set is precisely \(B_T\), \(T=\lambda L\).

## Low-frequency limit

By continuity of \(g_0'\),
\[
\sup_{x_1\in[0,L]}|g_0'(\lambda x_1)-g_0'(0)|\to0
\quad(\lambda\downarrow0)
\]
almost surely. Since \(g_0'(0)\sim N(0,1)\), almost surely \(g_0'(0)\ne1\). For all sufficiently small \(\lambda\), \(f_\lambda'\) has a fixed strict sign on \([0,L]\). Every fibre is then strictly monotone and every graph point is visible, regardless of the transverse summands. Hence \(Q_\lambda^{(n)}\to1\) almost surely and bounded convergence gives \(\Phi_\lambda^{(n)}\to1\).

## High-frequency loss with full-rank transverse gradients

For \(n=1\), set \(F_K=\Omega\) and \(q_K=1\). For \(n\ge2\), let
\[
F_K=\left\{\max_{1\le j\le n-1}\sup_{x_j\in[0,1]}|g_j'(x_j)|\le K\right\}.
\]
Because the transverse processes have continuous paths on a compact interval, the suprema are finite almost surely. Choose \(K<\infty\) large enough that \(q_K=\mathbb P(F_K)>0\). The event \(F_K\) is independent of \(g_0\).

On \(F_K\),
\[
J_\lambda(x_1,x')
\le\sqrt{1+g_0'(\lambda x_1)^2+(n-1)K^2}.
\]
Define the stationary ergodic integrable process
\[
w_K(t)=\sqrt{1+g_0'(t)^2+(n-1)K^2},
\qquad
M_K=\mathbb E w_K(0)<\infty.
\]
Birkhoff gives \(T^{-1}\int_0^T w_K(t)dt\to M_K\) almost surely. The invisible graph area is at least \(|U|\operatorname{Leb}(B_T)/\lambda\), because \(J_\lambda\ge1\). The total graph area, on \(F_K\), is at most \(|U|\lambda^{-1}\int_0^T w_K(t)dt\). Consequently
\[
\liminf_{\lambda\to\infty}(1-Q_\lambda^{(n)})
\ge\frac p{10M_K}
\quad\text{almost surely on }F_K.
\]
Fatou's lemma yields
\[
\liminf_{\lambda\to\infty}(1-\Phi_\lambda^{(n)})
\ge q_K\frac p{10M_K}>0.
\]
Thus one may take \(\delta_n=q_Kp/(10M_K)\).

## Stationarity, ergodicity, and full-rank gradient

The covariance is
\[
\operatorname{Cov}(H_\lambda(x),H_\lambda(y))
=\lambda^{-2}r(\lambda(x_1-y_1))
+\sum_{j=2}^n r(x_j-y_j),
\]
which depends only on \(x-y\). Hence \(H_\lambda\) is centered stationary Gaussian. It is a sum of independent analytic coordinate processes. Its spectral measure is a sum of non-atomic continuous measures supported on the coordinate axes; the stationary Gaussian field is therefore ergodic under the full \(\mathbb R^n\)-translation action. The gradient components at the origin are independent \(N(0,1)\), so the covariance is \(I_n\).

This construction is not mixing as an \(\mathbb R^n\)-field (the covariance need not decay along directions orthogonal to a coordinate axis); only ergodicity is claimed.

## Status and independent-review obligations

This is a self-contained proof candidate, not an internally verified solution. An independent reviewer should check: (i) the atomless-spectral-measure ergodicity criterion for the \(\mathbb R^n\) action; (ii) the fibrewise visibility equivalence; (iii) the use of \(F_K\) and Birkhoff to bound the random normalized Hausdorff area; and (iv) the finite-frequency conclusion from the low/high limits. The construction proves full-rank gradient covariance and all-dimensional validity under the source hypotheses, without asserting novelty for the broad principle that correlation affects visibility.


## Other oblique slopes

The displayed theorem fixes slope \(m=1\) only to simplify notation. For any \(m>0\), replace the block profile by a continuous \(\varphi_m\) equal to \(-3m\) on \([0,1/2]\), with \(\varphi_m(2)=3m\) and \(\varphi_m(4)=-6m\), and use the support event
\[
E_k^{(m)}=\left\{\sup_{0\le s\le5}|g_0(5k+s)-\varphi_m(s)|<m/10\right\}.
\]
For \(F_m(t)=g_0(t)-mt\), this gives \(F_m(5k+2)>F_m(t)>F_m(5k+4)\) throughout the first half-unit block. The same proof applies with \(p_m=\mathbb P(E_0^{(m)})>0\), and direction \((e_1,m)/\sqrt{1+m^2}\). Negative \(m\) is reduced to positive \(m\) by replacing \(g_0\) with \(-g_0\). Thus every nonvertical oblique direction is covered; the exactly vertical direction is trivially fully visible for a graph.
