# Sharp trace coefficient for all subpolynomial spectral ranges

**Agent 18, 2026-11-30. Candidate analytic theorem; independent review and novelty pending.** Improves coefficient 1 in [Agent 33's controlled-spectrum theorem](spectral-range-trace-endpoint-agent33.md) to the sharp \(2/3\), including unequal ranks and arbitrary norm weights, supports, spectra and degeneracies. The original unrestricted endpoint remains open.

## Theorem and reduction

Let \(p=1+\delta\downarrow1,\ L=\log(1/\delta)\), \(a_i=\|A_i\|_p\), and \(R_i=|A_i/a_i|^p\) (trace-one densities on singular supports). For the usual Schatten triangle deficits \(N_p,D_p\), if the ratio of the largest to smallest **positive** eigenvalue across all three \(R_i\) satisfies \(\log\mathcal R=o(L)\), then
\[
\boxed{\limsup_{\delta\downarrow0}\delta L N_p/D_p\le2/3.}
\]
The balanced complex rank-one witness attains this, with \(\mathcal R=1\). Zero summands give \(N_p=D_p\). No rank, dimension, near-support or weight restriction.

Normalize \(\sum a_i=1\), set \(s=1/p,\eta=1-s\), and write
\[
A_i=a_i U_i R_i^s V_i^*,\quad B_i=a_i U_iR_iV_i^*,\quad
X_i=\sqrt{a_i}U_iR_i^{1/2},\quad Y_i=\sqrt{a_i}V_iR_i^{1/2}.
\]
Pad the singular column domains to \(r=\max_i\operatorname{rank}A_i\) with zeros, and pad both ambient spaces equally. Thus \(X_i^*X_i=Y_i^*Y_i=a_iR_i\), including zeros. Simultaneous right gauges of each factor pair preserve all inputs, conjugating the core. Let \(n,e_{ij},E=\sum e_{ij}\) be the trace deficits of the \(B_i\); denote the original pair deficits by \(d_{ij}\), their sum by \(D\), and triple deficit by \(N\). [Density linearization](density-linearization-agent33.md) supplies
\[
N\le(\sqrt n+\sqrt{pD})^2,\quad E\le2pD,\quad
d_{ij}\ge(d_{ij}^L+d_{ij}^R)/2,
\tag{1}
\]
where the positive left/right pair deficits come from \(a_i\rho_i^s\), with \(\rho_i=X_iX_i^*/a_i\) or \(Y_iY_i^*/a_i\). For a left pair of total weight \(w\), \(M_0=(a_i\rho_i+a_j\rho_j)/w\), define
\[
H_{ij}=\sum_{\ell=i,j}a_\ell[1-\operatorname{tr}\rho_\ell^{1-\eta}M_0^\eta]\le p d_{ij}^L.
\tag{2}
\]
Indeed \(S=(a_i\rho_i^s+a_j\rho_j^s)/w\preceq M_0^s\) by operator concavity, hence \(S^{p-1}\preceq M_0^\eta\), giving \(H_{ij}\le w(1-\operatorname{tr}S^p)\le p d_{ij}^L\).

Put \(m=r\min\lambda_{\min}^+(R_i)\le1,\ M=r\max\lambda_{\max}(R_i)\ge1,\ Q=\max(M,1/m)\). The inequalities use the existence of a rank-\(r\) density, and \(\log Q=o(L)\). We prove a pair-local estimate under only \(D=O(\delta L n)\), \(n>0\), and \(w\ge1/(1+Q^2L^2)\), then remove the latter condition.

## 1. Gauges and relative contrast energy

For trace-one PSD matrices \(\rho,\sigma\), write \(b\) for Bures distance. Since \(f(u)=1-\operatorname{tr}\rho^{1-u}M_0^u\) is concave by spectral expansion and \(f(0)=0\) (support inclusion), \(f(\eta)\ge2\eta f(1/2)\). Thus \(b^2(\rho,M_0)\le 2f(1/2)\le f(\eta)/\eta\). Bures triangle inequality and (2) imply
\[
k_{ij} b^2(\rho_i,\rho_j)\le2H_{ij}/\eta=O(d_{ij}^L/\delta),\qquad k_{ij}=a_i a_j/w.
\tag{3}
\]
For the selected pair relabel so \(a_i\ge a_j\), with third index \(k\). Simultaneously right-gauge \(X_j,Y_j\) and \(X_k,Y_k\) to make \(X_i^*X_j,X_i^*X_k\) PSD. This minimizes the normalized-factor Frobenius differences to \(X_i/\sqrt{a_i}\), with squared minimum equal to Bures distance squared even for unequal ranks. The gauges can be chosen to nest each gauged column support with that of \(X_i\): for \(C=X_i^*X_j\), its polar partial isometry maps \(\operatorname{ran}C^*\subset\operatorname{supp}R_j\) onto \(\operatorname{ran}C\subset\operatorname{supp}R_i\). Extend the inverse to a unitary mapping a subspace of dimension \(\operatorname{rank}R_j\), nested with \(\operatorname{supp}R_i\) and containing \(\operatorname{ran}C\), onto \(\operatorname{supp}R_j\); then \(C\) times this unitary is PSD. Repeat for \(k\).

For \(v_{\ell m}=(\sqrt{a_m}e_\ell-\sqrt{a_\ell}e_m)/\sqrt{a_\ell+a_m}\), write \(X_z=\sum z_\ell X_\ell\) for real index vectors and similarly \(Y_z\). Define
\[
Z=E+\sum_{\ell<m}(\|X_{v_{\ell m}}\|_F^2+\|Y_{v_{\ell m}}\|_F^2).
\]
By (3) the two pivot left contrast energies are \(O(D/\delta)\). The remaining one is so by the squared triangle inequality and \(k_{jk}\le2k_{ij},2k_{ik}\) because \(a_i\ge a_j\). Each right energy is at most twice left plus \(4e_{\ell m}\), by optimal pair alignment. Thus \(Z=O(D/\delta)=O(Ln)\) with universal constants.

For the concatenated rows \(X,Y\), trace norm Procrustes gives \(n=\frac12\min_W\|X-WY\|_F^2\), with analogous pair formula for \(e_{ij}\). Align each pair optimally, expand the cross-Gram difference as two products involving its factor error, and use \(\|X_\ell\|_{\rm op},\|Y_\ell\|_{\rm op}\le\sqrt{a_\ell M/r}\). The diagonal Grams coincide, so
\[
\|X^*X-Y^*Y\|_F=O(\sqrt{ME/r}).
\tag{4}
\]
Also each contrast Gram difference in trace norm is at most \((\|X_v\|_F+\|Y_v\|_F)\sqrt{2e_{\ell m}}\). The matrix-valued variance identity, with \(s_0=(\sqrt{a_1},\sqrt{a_2},\sqrt{a_3})\), is
\[
\sum_{\ell<m}(a_\ell+a_m)X_{v_{\ell m}}^*X_{v_{\ell m}}
=\sum_\ell X_\ell^*X_\ell-X_{s_0}^*X_{s_0}.
\tag{5}
\]

## 2. Low pair eigenspace localization, including unequal ranks

Repair the selected pair: apply its optimal left unitary to \(Y\), then replace \(Y_i,Y_j\) by \(X_i,X_j\). Call the result \(Y'\) and its triple alignment deficit \(n'\). Then \(|\sqrt{n'}-\sqrt n|\le\sqrt{e_{ij}}\), so \(n'=(1+o(1))n\). Let \(F=[X_i,X_j]\), \(G=F^*F\), and set \(t=\delta Q^{12}L^8\). We have \(t\to0,\ \log(1/t)=L-o(L),\ t<mw/8\). Let \(P_{\rm low}\) project onto eigenvalues \(0<g<t/r\) of \(G\), and \(\Pi\) onto left singular directions of \(F\) of squared singular values \(\ge t/r\). Set \(\ell_{ij}^L=\operatorname{tr}GP_{\rm low}\). From (4) and the repair cost,
\[
\Delta_0=F^*(X_k-Y_k)=O_F(\sqrt{ME/r}),\quad
\|\Pi(X_k-Y_k)\|_F=O(\sqrt{ME/t}).
\tag{6}
\]
The repair contributes at most \(\sqrt{2e_{ij}}\|Y_k\|_{\rm op}\) to the first error; invert high singular values for the second.

Put \(u=(\sqrt{a_i}e_i+\sqrt{a_j}e_j)/\sqrt w\), \(v=v_{ij}\). The key estimate (index vectors act tensored with \(I_r\)) is
\[
\|u^*P_{\rm low}\|_F^2\le C MrZ/(m^2w).
\tag{7}
\]
Indeed in the \(u,v\) basis write the pair Gram blocks \(A=X_u^*X_u,\ B=X_u^*X_v,\ C_0=X_v^*X_v\). On the column support \(P_i\) of the larger-weight input, PSD cross-Gram gauge gives \(P_i A P_i\succeq(a_i^2/w)R_i\succeq mw P_i/(4r)\). Let \(P_e\) be the extra support of \(X_j\) outside \(P_i\) (possibly zero; nesting). On it \(X_uP_e=\sqrt{a_j/w}X_jP_e\), \(X_vP_e=-\sqrt{a_i/w}X_jP_e\). Therefore \(\|X_uP_e\|_F\le\sqrt Z\), and \(\|P_iAP_e\|_F,\|B\|_F\le\sqrt{MwZ/r}\), since \(\|X_u\|_{\rm op}\le\sqrt{Mw/r}\).
For a positive low eigenvector with mean/contrast coordinates \(x,y\) and eigenvalue \(g\), both coordinates lie in the union support \(P_i+P_e\), and
\[
(P_i A P_i-g)P_i x=-P_iAP_e x-P_i B y.
\]
The inverse norm is at most \(8r/(mw)\). Summing the squared bounds over an orthonormal low eigenbasis gives \(\sum\|P_i x\|^2\le C MrZ/(m^2w)\), since its coordinate matrices are contractions. On extra columns every positive eigenvector has zero first-input coordinate in the original pair basis, so its mean extra coordinate equals \(\sqrt{a_j/w}\) times its second-input extra coordinate. Hence \(\sum\|P_e x\|^2\le(a_j/w)\operatorname{rank}P_e\). But \(Z\ge\|X_vP_e\|_F^2\ge a_jm\,\operatorname{rank}P_e/(2r)\). This gives at most \(2rZ/(mw)\) for extra coordinates, proving (7). Zero eigenvectors are excluded from \(P_{\rm low}\), since \(F\) annihilates them.

## 3. Relative residual gluing without Schur-complement loss

Set \(R=(I-\Pi)X_k,\ S=(I-\Pi)Y_k,\ U_0=(I-\Pi)X_u=F P_{\rm low}u\). Choose a unitary fixing the high left subspace and optimally aligning \(R,S\) on its complement. Its squared cost on the repaired pair is at most \(4\ell_{ij}^L\). The squared Bures distance of residual Grams is at most their trace-norm difference by Powers--Størmer, giving
\[
n'\le2\ell_{ij}^L+\tfrac12\|\Pi(X_k-Y_k)\|_F^2+\tfrac12\|R^*R-S^*S\|_1 .
\tag{8}
\]
To estimate the last term, let \(v'=-\sqrt{a_k}u+\sqrt w e_k\). The pair \(v,v'\) spans \(s_0^\perp\). By (5) and the contrast Gram estimates, the original \(v'\) Gram discrepancy is \(O(\sqrt{EZ})\), and both energies are \(O(Z)\). Repair changes the right \(v'\) coordinate by \(O(\sqrt E)\), preserving both bounds. Write \(\widehat X=X_{v'},\widehat Y=Y'_{v'}\). Their high projected difference is \(\sqrt w\,\Pi(X_k-Y_k)\) because the pair is now common. By (6), subtracting high Gram products gives
\[
\|[(I-\Pi)\widehat X]^*[(I-\Pi)\widehat X]-[(I-\Pi)\widehat Y]^*[(I-\Pi)\widehat Y]\|_1
=O(\sqrt{EZ}+\sqrt{wMEZ/t}).
\]
Now \(R=((I-\Pi)\widehat X+\sqrt{a_k}U_0)/\sqrt w\) and identically for \(S\). The pure \(U_0\) Gram cancels; its cross difference is relative by (7),(6):
\[
\|U_0^*(\widehat X-\widehat Y)\|_1
=\sqrt w\,\|u^*P_{\rm low}\Delta_0\|_1
\le C(M/m)\sqrt{EZ}.
\]
Consequently (8) implies
\[
n'\le2\ell_{ij}^L+O\big(ME/t+(1+M/m)w^{-1}\sqrt{EZ}
+\sqrt{MEZ/(tw)}\big).
\tag{9}
\]
For \(w\ge(1+Q^2L^2)^{-1}\), \(E=O(\delta Ln),Z=O(Ln)\), the three errors divided by \(n\) are \(O(Q^{-11}L^{-7})\), \(O(Q^4L^3\sqrt\delta)\), \(O(Q^{-9/2}L^{-2})\), all \(o(1)\). Thus \(\ell_{ij}^L\ge n/2-o(n)\). Repeat with reversed frames for the right pair. The direct low pair Gram mass avoids any factor lost in a contrast Schur-complement comparison.

## 4. Entropy charge

On the support of \(T=\operatorname{diag}(wR_i,wR_j)\), \(G\preceq T\) by weighted Cauchy--Schwarz, and spectral expansion (use the nonzero eigenvector correspondence \(F/\sqrt g\) between \(F^*F\) and \(FF^*=wM_0\)) gives
\[
H_{ij}=\operatorname{tr}G-\operatorname{tr}G^{1+\eta}T^{-\eta}.
\]
For positive eigenvalues \(g,d\) of \(G,T\), let \(q_{gd}\) be squared eigenbasis overlaps. Put \(\phi_\eta(z)=1-\eta+\eta z-z^\eta\ge0\). Then
\[
H_{ij}=\eta(\operatorname{tr}G-\operatorname{tr}G^2T^{-1})
+\sum_{g,d}gq_{gd}\phi_\eta(g/d).
\]
The first term is nonnegative by \(G\preceq T\). For \(g<t/r\), every \(d\ge wm/r\), so \(\phi_\eta(g/d)\ge1-\eta-(t/(wm))^\eta=(1-o(1))\eta L\), since \(\log(wm/t)\ge L-o(L)\) and \(\eta L\to0\). Thus \(H_{ij}\ge(1-o(1))\eta L\ell_{ij}^L\). Equations (2),(9) and the identical right estimate prove the pair-local result \(d_{ij}\ge(1/2-o(1))\delta L n\).

## 5. Arbitrary weights and conclusion

On a positive-scaled-ratio subsequence \(\delta L N/D\ge\kappa>0\), (1) implies \(N\le(1+o(1))n,\ D=O(\delta Ln)\). If the selected pair is light, reduce only the third weight \(a_k\) to \(a_k'=Q^2L^2w\) whenever \(a_k\) exceeds this number. Denote the modified deficits by tildes before renormalizing. Monotonicity of each pair deficit in each weight gives \(\widetilde D\le D,\widetilde E\le E\), and weighted alignment gives \(\widetilde n\le n\).

For an optimal modified-triple unitary \(W\), \(a_k'\|(U_k-WV_k)R_k^{1/2}\|_F^2\le2\widetilde n\), so on its support the unweighted frame squared error is at most \(2r\widetilde n/(ma_k')\). The [unitary correction lemma](flat-core-all-weights-agent18.md#2-truncating-a-heavy-third-summand-without-losing-trace-cancellation) maps \(WV_k\) to \(U_k\) exactly by \(T_0\) with \(\|T_0-I\|_F\le\sqrt2\|U_k-WV_k\|_F\) on the isometry columns. Its extra half-weighted squared cost on the selected pair is at most \(Mw\|T_0-I\|_F^2/(2r)\). Direct-sum triangle inequality gives
\[
n\le(1+\sqrt{2Mw/(ma_k')})^2\widetilde n
\le(1+\sqrt2/L)^2\widetilde n.
\]
Thus \(\widetilde n=(1+o(1))n,\widetilde D=O(\delta L\widetilde n)\). Normalize the modified weights by \((1+Q^2L^2)w\) so the pair meets the local weight condition. The densities and \(Q\) are unchanged. Undo normalization after the local estimate; the selected pair was unchanged, proving \(d_{ij}\ge(1/2-o(1))\delta Ln\) in the original triple. Do this separately for all light pairs. Summing gives \(D\ge(3/2-o(1))\delta L n\), and (1) proves the theorem.

## Scope

The low-eigenspace mean-overlap estimate (7) and the direct pair Gram localization prove the sharp controlled-spectrum coefficient with arbitrary unequal ranks and norm weights. No assumption that all density cores agree. The global spectral ratio enters the operator norm estimates, the lower mean eigenvalue on the larger-weight support, the relative entropy cutoff and weighted unitary correction. For exponentially broad spectra a genuinely scale-localized replacement of these bounds remains necessary. No original unrestricted solution, independent review, formal verification or established novelty claimed.
