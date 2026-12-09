# Sharp trace coefficient for arbitrary-support equal-rank partial isometries with comparable weights

**Agent 18, 2026-11-30. Candidate analytic theorem; independent review and novelty pending.** This removes the near-common-support assumption from the localized graph theorem in the flat-core class, including arbitrary principal angles and rare high-angle modes. The norm weights may vary subject to a fixed positive lower bound after normalization. Arbitrarily unbalanced weights, nonflat arbitrary cores, and the original unrestricted problem are not claimed resolved.

## Theorem

For every fixed \(a_0>0\), let \(A_i=a_i U_i V_i^*/r\), \(i=1,2,3\), where \(U_i,V_i\) are arbitrary complex rectangular isometries with the same column count \(r\), the matrices have common rectangular size, \(\sum a_i=1\), and \(a_i\ge a_0\). Rank, dimensions, weights and frames may all depend on \(\delta=p-1\downarrow0\). Define the usual Schatten triangle deficits \(N_p,D_p\). Then
\[
\limsup_{\delta\downarrow0}\delta\log(1/\delta)\frac{N_{1+\delta}}{D_{1+\delta}}\le\frac23 .
\]
This bound is sharp whenever the admissible weight set includes equal weights: the balanced complex rank-one witness in [Agent 33's theorem](all-rank-one-trace-asymptotic-agent33.md#7-conclusion-and-lower-bound), tensored by \(I_r/r\), attains it. No near-support, cancellation lower bound, rank-growth or spectral-concentration hypothesis is imposed.

## 1. Normalizations and principal-angle entropy

Multiply all Schatten-\(p\) deficits by \(r^{1-1/p}\), writing them \(N,D,d_{ij}\). This leaves ratios unchanged. Let \(n=1-\|\sum A_i\|_1\), \(e_{ij}=a_i+a_j-\|A_i+A_j\|_1\), \(E=\sum e_{ij}\). Agent 33's [density linearization](density-linearization-agent33.md), whose density matrices here are exactly flat projections, gives
\[
N\le(\sqrt n+\sqrt{pD})^2,\qquad E\le2pD.
\]
Indeed one can apply that result to \(r^{1-1/p} A_i\); its linearized trace-norm inputs are exactly \(A_i\).

Write \(d_{ij}^L\) for the normalized Schatten-\(p\) pair deficit of \(a_i U_iU_i^*/r,a_jU_jU_j^*/r\), and \(d_{ij}^R\) for the right frames. Block Schatten Hölder followed by arithmetic-geometric mean gives \(d_{ij}\ge(d_{ij}^L+d_{ij}^R)/2\). Let \(w=a_i+a_j\), \(a=a_i,b=a_j\). If \(c_\ell\in[0,1]\) are the singular values of \(U_i^*U_j\), the eigenvalues of \(r(a_i U_iU_i^*/r+a_j U_jU_j^*/r)\), padded by zeros to \(2r\), are \(w-x_\ell,x_\ell\), where
\[
x_\ell=\frac{w-\sqrt{(a-b)^2+4ab c_\ell^2}}2\in[0,w/2].
\]
This follows by taking the nonzero spectra of the block column factor times its adjoint and of its Gram matrix, then applying a singular-value decomposition of the cross Gram. For \(g(x)=w^p-(w-x)^p-x^p\), concavity of the \(1/p\)-power yields
\[
d_{ij}^L\ge \frac1{prw^{p-1}}\sum_\ell g(x_\ell).
\]
The function \(g\) is increasing on \([0,w/2]\). Also
\[
g(x)\ge p(w-x)^\delta x-x^{1+\delta}\ge \delta(w/2)^\delta x.
\]
Consequently each left and right total low mass \(\sum x_\ell/r\) is \(O(D/\delta)\), uniformly. For \(t=\delta L^4\), \(L=\log(1/\delta)\), the same lower bound with \(x\le t\) gives
\[
\frac{g(x)}{pw^\delta}\ge
x\left[(1-t/w)^\delta-\frac1p(t/w)^\delta\right]
\ge(1-o(1))\delta L x.
\tag{1}
\]
Here \(w\ge2a_0\), so the asymptotic is uniform.

It suffices to consider a subsequence on which \(\delta L N/D\ge\kappa>0\). Zero deficits are excluded by strict convexity. The linearization bounds imply
\[
N\le(1+o(1))n,\quad D=O(\delta L n),\quad E=O(\delta L n)=o(n).
\tag{2}
\]

## 2. Pair-specific gauges and relative Gram energy

Pad both rectangular sides to the same dimension, and write block rows \(X=[X_1,X_2,X_3]\), \(Y=[Y_1,Y_2,Y_3]\), where \(X_i=\sqrt{a_i/r}\,U_i\), \(Y_i=\sqrt{a_i/r}\,V_i\). For a real unit index vector \(z\), put \(X_z=\sum z_i X_i\), similarly \(Y_z\). Thus
\[
n=\tfrac12\min_{W\text{ unitary}}\|X-WY\|_F^2,\qquad
e_{ij}=\tfrac12\min_W(\|X_i-WY_i\|_F^2+\|X_j-WY_j\|_F^2).
\tag{3}
\]
These follow from trace-norm duality. The diagonal Gram blocks agree, and each off-diagonal Gram difference is bounded in Frobenius norm by \(C\sqrt{e_{ij}/r}\): align the pair optimally in (3), expand the difference as two products, and use \(\|X_i\|_{\rm op}=\|Y_i\|_{\rm op}=\sqrt{a_i/r}\). Hence
\[
\|X^*X-Y^*Y\|_F\le C\sqrt{E/r}.
\tag{4}
\]

Fix a pair \(i,j\), with third index \(k\). Gauge \(U_j,V_j\) by the same right unitary so that \(U_i^*U_j\) is positive semidefinite, and gauge \(U_k,V_k\) in the same way relative to \(U_i\). This preserves every input and every deficit, and is possible by polar decomposition even for singular cross Grams. Define
\[
v_{\ell m}=\frac{\sqrt{a_m}e_\ell-\sqrt{a_\ell}e_m}{\sqrt{a_\ell+a_m}},\qquad
Z=E+\sum_{\ell<m}(\|X_{v_{\ell m}}\|_F^2+\|Y_{v_{\ell m}}\|_F^2).
\]
For the two pivot pairs \(i,j\) and \(i,k\), the left squared contrast is \(2a_i a_j/(rw)\sum(1-c_\ell)\) (with the appropriate indices). Since
\[
x_\ell=\frac{2ab(1-c_\ell^2)}{w+\sqrt{(a-b)^2+4ab c_\ell^2}}
\ge \frac{ab}{w}(1-c_\ell),
\]
those squared contrasts are \(O(D/\delta)\). The third left contrast is also \(O(D/\delta)\) by the triangle inequality for \(\|U_j-U_k\|_F\), using comparable weights. For every pair, optimal alignment in (3) gives \(\|Y_v\|_F\le\|X_v\|_F+\sqrt{2e_{\ell m}}\). Thus
\[
Z=O(D/\delta)=O(Ln).
\tag{5}
\]
All constants can depend on \(a_0,\kappa\), not on rank.

For any pair, expansion after optimal alignment also yields the trace-norm bound
\[
\|X_v^*X_v-Y_v^*Y_v\|_1
\le(\|X_v\|_F+\|Y_v\|_F)\sqrt{2e_{\ell m}}.
\tag{6}
\]
Let \(s=(\sqrt{a_1},\sqrt{a_2},\sqrt{a_3})\). The weighted variance identity, valid for matrix-valued columns, is
\[
\sum_{\ell<m}(a_\ell+a_m)X_{v_{\ell m}}^*X_{v_{\ell m}}
=\sum_\ell X_\ell^*X_\ell-X_s^*X_s .
\tag{7}
\]

## 3. Repair the selected pair and localize its contrast

Use the orthonormal index basis
\[
u=\frac{\sqrt{a_i}e_i+\sqrt{a_j}e_j}{\sqrt w},\qquad v=v_{ij},\qquad e_k .
\]
Align the original right factors by a unitary attaining \(e_{ij}\), still denoting them \(Y\). Replace \(Y_u,Y_v\) by \(X_u,X_v\), leaving \(Y_k\) unchanged; denote the modified row \(Y'\). The squared repair cost is \(2e_{ij}\). If \(n'=\frac12\min_W\|X-WY'\|_F^2\), then \(|\sqrt{n'}-\sqrt n|\le\sqrt{e_{ij}}\). In particular \(n'=(1+o(1))n\).

Write \(C=U_i^*U_j\ge0\). The mean Gram is
\[
X_u^*X_u=\frac{a_i^2+a_j^2+2a_i a_j C}{rw}\succeq\frac{w}{2r}I.
\tag{8}
\]
Let \(\Pi\) project onto the range of \(X_u\). Equation (4) and the repair cost imply \(\|X_u^*(X_k-Y_k)\|_F\le C_0\sqrt{E/r}\): insert \(Y_u^*Y_k\) and use \(\|Y_k\|_{\rm op}\le1/\sqrt r\). By (8),
\[
\|\Pi(X_k-Y_k)\|_F\le C_0\sqrt E.
\tag{9}
\]
Set \(P=(I-\Pi)X_v,\ R=(I-\Pi)X_k,\ S=(I-\Pi)Y_k\). A unitary fixing the mean range has total alignment cost equal to the longitudinal third-block cost plus the residual cost on \([P,R],[P,S]\). Thus
\[
n'\le C_0 E+\tfrac12\min_{W_0}\big(\|P-W_0P\|_F^2+\|R-W_0 S\|_F^2\big),
\tag{10}
\]
where \(W_0\) ranges over unitaries on the mean complement.

We need two relative residual estimates:
\[
\|R^*R-S^*S\|_1=O(\sqrt{EZ}),\qquad
\|P^*(R-S)\|_F=O(\sqrt{E/r}),\qquad
\|R\|_F^2+\|S\|_F^2=O(Z).
\tag{11}
\]
For the first and third, let \(v'=-\sqrt{a_k}u+\sqrt w\,e_k\); \(v,v'\) form an orthonormal basis of \(s^\perp\). From (7), subtracting the \(v\) Gram, the original \(v'\) Gram discrepancy is \(O(\sqrt{EZ})\) by (6) and Cauchy--Schwarz; both \(v'\) energies are \(O(Z)\). The repair of \(Y_u\) changes \(Y_{v'}\) by \(O(\sqrt E)\) in Frobenius norm, so its Gram changes in trace norm by \(O(\sqrt{EZ})\), and its energy remains \(O(Z)\). The repaired longitudinal \(v'\) coordinate difference is \(O(\sqrt E)\) by (9), hence its Gram discrepancy is \(O(\sqrt{EZ})\) as well. Subtract these longitudinal Grams; the perpendicular \(v'\) factors are exactly \(\sqrt w R,\sqrt w S\), so (11) follows using \(w\ge2a_0\). For the cross estimate insert \(Y_v^*Y_k\) as in (9), obtaining \(\|X_v^*(X_k-Y_k)\|_F=O(\sqrt{E/r})\); subtract the longitudinal product, bounded by \(\|X_v\|_{\rm op}\|\Pi(X_k-Y_k)\|_F=O(\sqrt{E/r})\).

Let \(H\) be the left singular subspace of \(P\) for squared singular values at least \(t/r\), \(t=\delta L^4\); let \(\Pi_H\) be its projection and let \(\ell_{ij}^L(t)\) be the sum of the other squared singular values of \(P\). From (11),
\[
\|\Pi_H(R-S)\|_F^2=O(E/t).
\]
The perpendicular Gram discrepancy is bounded in trace norm by \(O(\sqrt{EZ/t})\), by subtracting the high projected Gram products and applying Frobenius Hölder. Choose a unitary fixing \(H\) and optimally aligning the residual \(R,S\) perpendicular to \(H\). The squared optimal cost there is the squared Bures distance of their Grams, at most the trace-norm Gram difference by the Powers--Størmer inequality and polar decomposition. Its cost on \(P\) is at most \(4\ell_{ij}^L(t)\), since the high part is fixed. Equations (10)--(11) yield
\[
n'\le 2\ell_{ij}^L(t)+O(E+E/t+\sqrt{EZ/t}).
\]
By (2),(5), \(E/t=O(n/L^3)\), \(\sqrt{EZ/t}=O(n/L)\). Thus
\[
\ell_{ij}^L(t)\ge n/2-o(n).
\tag{12}
\]
Reversing left and right proves the same estimate for \(\ell_{ij}^R(t)\). Gauges may differ between these six estimates; each one concerns only invariant principal angles and the same deficits.

## 4. Identify the low contrast mass and pay its entropy

For the selected left pair, the full \(2r\) pair Gram in the \(u,v\) basis has entries commuting with \(C\), and in each eigenmode \(c_\ell\) it is a positive \(2\)-by-\(2\) matrix with eigenvalues \((w-x_\ell)/r,x_\ell/r\). Its mean entry is \(m_\ell/r\) with \(m_\ell=(a^2+b^2+2ab c_\ell)/w\). The squared singular values of \(P=(I-\Pi)X_v\) are precisely the Schur complement eigenvalues
\[
\lambda_\ell=\frac{x_\ell}{r}\frac{w-x_\ell}{m_\ell}.
\tag{13}
\]
Since \(m_\ell\le w-x_\ell\), one has \(x_\ell/r\le\lambda_\ell\). Also \(w-m_\ell=2ab(1-c_\ell)/w\le2x_\ell\), by the lower bound in Section 2. Hence for every low mode \(r\lambda_\ell<t\), \(x_\ell<t\) and \((w-x_\ell)/m_\ell=1+O(t)\) uniformly. Consequently \(\sum_{r\lambda_\ell<t} x_\ell/r\ge(1-O(t))\ell_{ij}^L(t)\). The entropy estimate (1) then gives
\[
d_{ij}^L\ge(1-o(1))\delta L\ell_{ij}^L(t)
\ge(1/2-o(1))\delta L n .
\]
Identically \(d_{ij}^R\ge(1/2-o(1))\delta L n\). The block Hölder bound and summing three pairs now give
\[
D\ge(3/2-o(1))\delta L n.
\]
Together with (2), this proves the theorem. The uniform proof never converts a trace mass into an operator norm using rank.

## 5. Scope and remaining obstacle

This establishes a sharp higher-rank theorem on the whole comparable-weight equal-rank flat-core class, rather than just triples of subspaces uniformly near each other. It uses pair-specific polar gauges, repair of a single pair, a localized Bures alignment, and principal-angle entropy. The flat-core assumption makes independent right gauges legitimate. Comparable weights are used in (5), (8)--(11) and (13), and not silently dropped: when the selected pair is much lighter than the third summand, projection-coordinate errors may be amplified, and pair entropy is relative to the pair's own total weight. The next target is a weight-sensitive gluing estimate or a large/small-weight decomposition. The unrestricted sharp coefficient remains open. No formal verification or independent review yet.
