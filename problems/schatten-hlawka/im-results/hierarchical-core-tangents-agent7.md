# Sharp trace-endpoint bound for fixed hierarchical cores with overlapping residual perturbations

**Agent 7, 2026-11-30. Candidate analytic partial theorem; independent review and external novelty assessment pending.** Extends the [fixed two-scale residual tangent theorem](two-scale-residual-tangents-agent7.md) to any fixed finite hierarchy of intermediate singular-value scales. The order-\(\varepsilon^2\) residuals may have arbitrary entries, including coupling distinct intermediate scales, not just entries in the terminal low block. These triples need not admit a common orthogonal block decomposition.

## 1. Statement

Fix \(a_i>0\), \(i=1,2,3\), with \(\sum a_i=1\), a positive definite \(r\times r\) matrix \(R\) of trace one, fixed lower left/right row spaces, and fixed rectangular maps \(X_i,Y_i\) from the high core to the corresponding lower spaces. Decompose each lower space into \(m\) matched intermediate blocks of dimensions \(d_1,\ldots,d_m\) and a terminal space (the latter dimensions on the two sides can differ). Let
\[
 0<\alpha_1<\cdots<\alpha_m<1,\qquad
 B_\varepsilon=\bigoplus_{\ell=1}^m\varepsilon^{2\alpha_\ell}R_\ell\ \oplus\ 0 ,
\]
where each \(R_\ell>0\) is fixed on its matched block. The case \(m=0\) is allowed. Write \(P_\ell^L,P_\ell^R\) for the corresponding coordinate projections, with \(\ell=0\) denoting the terminal block, identifying the two intermediate coordinate spaces. Let \(L_i\) be arbitrary fixed rectangular matrices on the whole lower left/right spaces. Define
\[
 A_i(\varepsilon)=e^{\varepsilon Z_{X_i}}
 \begin{pmatrix}a_iR&0\\0&a_iB_\varepsilon+\varepsilon^2L_i\end{pmatrix}
 e^{-\varepsilon Z_{Y_i}},\qquad
 Z_X=\begin{pmatrix}0&-X^*\\X&0\end{pmatrix}.
\]
In particular the pre-existing larger intermediate cores are common and proportional, but their order-\(\varepsilon^2\) perturbations \(L_i\) can be noncommuting and different.

For any nonempty index subset \(J\), let \(w_J=\sum_{i\in J}a_i\), and \(\bar X_J=w_J^{-1}\sum_{i\in J}a_i X_i\), with the analogous \(\bar Y_J\). Set
\[
 T_J=\sum_{i\in J}a_i(X_i-\bar X_J)R(Y_i-\bar Y_J)^*,
 \quad T_{J,\ell}=P_\ell^L T_J P_\ell^R,
\]
\[
 q_{J,\ell}=\tfrac12\sum_{i\in J}a_i\left(
 \|P_\ell^L(X_i-\bar X_J)R^{1/2}\|_F^2+
 \|P_\ell^R(Y_i-\bar Y_J)R^{1/2}\|_F^2\right).
\]
Here and below compressed blocks are interpreted as maps between their coordinate spaces. For \(\ell\ge1\) put \(h_{J,\ell}=q_{J,\ell}-\Re\operatorname{tr} T_{J,\ell}\). Each is nonnegative, being a sum of squared differences between the two corresponding projected, centered tangents. For the terminal block write \(L_{i,0}=P_0^L L_iP_0^R\) and set
\[
 r_{J,0}=\sum_{i\in J}\|L_{i,0}\|_1,\quad
 h_{J,0}=q_{J,0}+r_{J,0}-\|T_{J,0}+\sum_{i\in J}L_{i,0}\|_1\ge0 .
\]
Let \(q_J=\sum_{\ell=0}^m q_{J,\ell}\), \(h_J=\sum_{\ell=0}^m h_{J,\ell}\). Assume \(h=h_{\{1,2,3\}}>0\), the nondegeneracy of the fixed leading total cancellation.

For every path \(\varepsilon(\delta)\downarrow0\) as \(\delta=p-1\downarrow0\), where \(D_p>0\), one has
\[
 \boxed{\limsup_{\delta\downarrow0}\delta\log(1/\delta)\frac{N_p}{D_p}\le\frac23.}
\]
The coefficient is sharp for this class, even with arbitrarily many prescribed distinct intermediate exponents.

## 2. Spectral separation lemma

We will use the following elementary fixed-dimensional perturbation fact. Suppose a Hermitian matrix is \(A+E\), where \(A=\bigoplus_j A_j\) is block diagonal, the distance between the spectra of distinct blocks is at least \(g>0\), and \(E\) is purely off-block-diagonal with \(\|E\|_F=o(g)\). Then after unitary conjugation it differs from \(A\) in Frobenius norm by \(O(\|E\|_F^2/g)\). Indeed, solve \([A,Z]=-E\) for an off-block-diagonal skew-Hermitian \(Z\), using the entrywise Sylvester inverse in eigenbases of the blocks. This gives \(\|Z\|_F\le\|E\|_F/g\). The derivative of \(e^{-sZ}Ae^{sZ}\) is \(-e^{-sZ}Ee^{sZ}\); hence
\[
 e^{-Z}(A+E)e^Z-A=e^{-Z}Ee^Z-\int_0^1e^{-sZ}Ee^{sZ}\,ds.
\]
By differentiation of the integrand and unitary invariance its Frobenius norm is at most \(2\|Z\|_\infty\|E\|_F\). Weyl's eigenvalue perturbation bound proves the corresponding ordered eigenvalue error.

For a rectangular matrix, apply this lemma to the Hermitian dilation \(\begin{pmatrix}0&M\\M^*&0\end{pmatrix}\), grouping the matched left/right coordinates together. Its positive eigenvalues are the nonzero singular values, with zeros counted as needed. The lemma thus controls singular-value changes from inter-block couplings whenever the signed spectra of the respective diagonal-block dilations are separated.

## 3. Leading trace cancellations at every scale

Fix \(J\), abbreviating \(w=w_J\). Apply the mean graph rotations \(e^{-\varepsilon Z_{\bar X_J}}\) and \(e^{\varepsilon Z_{\bar Y_J}}\) to the subset sum. The second-order expansion from [the two-scale theorem, Section 3](two-scale-residual-tangents-agent7.md) gives
\[
 \begin{pmatrix}
 wR-\frac{\varepsilon^2}2(V_XR+RV_Y)+o(\varepsilon^2)
 &O(\varepsilon^3+\varepsilon b_\varepsilon)\\
 O(\varepsilon^3+\varepsilon b_\varepsilon)&
 wB_\varepsilon+\varepsilon^2(T_J+\sum_{i\in J}L_i)+o(\varepsilon^2)
 \end{pmatrix},\tag{1}
\]
where \(V_X=\sum a_i(X_i-\bar X_J)^*(X_i-\bar X_J)\), likewise \(V_Y\), and \(b_\varepsilon=\|B_\varepsilon\|_\infty=o(1)\). Specifically, the transformed high block has top-left contribution as in the two-scale expansion, weighted first-order off-diagonal terms cancel, and its lower-right second-order term is \(\varepsilon^2T_J\). A lower-block input of size \(O(b_\varepsilon+\varepsilon^2)\) changes its own lower block by \(O(\varepsilon^2(b_\varepsilon+\varepsilon^2))=o(\varepsilon^2)\), contributes the same order to the high block and contributes \(O(\varepsilon(b_\varepsilon+\varepsilon^2))\) to the off-diagonal blocks. This proves (1).

The high dilation has a fixed gap from the lower dilation, so Section 2 removes the high-to-low couplings at singular-value cost \(O((\varepsilon^3+\varepsilon b_\varepsilon)^2)=o(\varepsilon^2)\). The high trace singular mass is consequently \(w-\varepsilon^2q_J+o(\varepsilon^2)\), by the first-order trace-norm expansion about \(wR>0\). For completeness, if \(P>0\), the elementary polar test gives
\[
 0\le \|P+C\|_1-\operatorname{tr}P-\Re\operatorname{tr}C
 \le\|C\|_F^2/(2\lambda_{\min}(P)).
\]
Indeed, maximize the trace pairing with a unitary \(U\), use \(\operatorname{tr}P-\Re\operatorname{tr}U^*P\ge\lambda_{\min}(P)\|U-I\|_F^2/2\), and optimize the resulting quadratic bound.

Within the lower block, all distinct intermediate dilations and the terminal dilation have pairwise spectral distance at least \(c\varepsilon^{2\alpha_m}\) for small \(\varepsilon\) when \(m\ge1\): the positive and negative intermediate eigenvalues have magnitudes comparable to distinct powers, while terminal magnitudes are \(O(\varepsilon^2)\). Off-block couplings are \(O(\varepsilon^2)\), and Section 2 removes them at cost \(O(\varepsilon^{4-2\alpha_m})=o(\varepsilon^2)\). Any \(o(\varepsilon^2)\) perturbation already present contributes \(o(\varepsilon^2)\) by Weyl. Thus the intermediate trace mass at scale \(\ell\) equals
\[
 w\varepsilon^{2\alpha_\ell}\operatorname{tr}R_\ell+
 \varepsilon^2\Re\operatorname{tr}(T_{J,\ell}+\sum_{i\in J}L_{i,\ell})+o(\varepsilon^2),\tag{2}
\]
by the positive-core trace-norm expansion, whose quadratic error is \(O(\varepsilon^{4-2\alpha_\ell})\). Here \(L_{i,\ell}=P_\ell^L L_iP_\ell^R\). The terminal trace mass equals
\[
 \varepsilon^2\|T_{J,0}+\sum_{i\in J}L_{i,0}\|_1+o(\varepsilon^2).\tag{3}
\]
The corresponding single-input statements are (2)–(3) with \(T=0,w=a_i\), since the graph rotations preserve singular values exactly.

Write \(n_J=\sum_{i\in J}\|A_i\|_1-\|\sum_{i\in J}A_i\|_1\). Subtracting the input group masses from the output, define \(\Delta_{J,\ell}\) as the exact difference in trace singular mass of group \(\ell\), \(\ell=1,\ldots,m,0\). The intermediate linear contributions of the pre-existing perturbations cancel, even when \(L_i\) has off-diagonal couplings. Equations (1)–(3) yield
\[
 \Delta_{J,\ell}=\varepsilon^2(q_{J,\ell}-h_{J,\ell}+o(1))\quad (0\le\ell\le m),
 \qquad n_J=\varepsilon^2(h_J+o(1)).\tag{4}
\]
They also show every high or intermediate singular value differs by \(O(\varepsilon^2)\) from the corresponding positive singular value of the common proportional baseline \(w\operatorname{diag}(R,B_\varepsilon)\), and every terminal singular value is \(O(\varepsilon^2)\). Dimensions and data are fixed.

## 4. Relative finite-power entropy expansion

For a nonnegative vector \(x\), let \(\mathscr E_p(x)=\|x\|_1-\|x\|_p\). Put \(\lambda=\varepsilon^{2\delta}\), \(p=1+\delta\). Let \(x^0\) denote any of the proportional common baseline singular-value vectors, including its terminal zeros, and \(x\) the corresponding actual subset-sum or single-input vector. The segment \(x^\theta=x^0+\theta(x-x^0)\) has \(p\)-norm bounded above and bounded away from zero, uniformly in \(\varepsilon,\delta,\theta\). Its high and intermediate entries divided by their respective scale \(\varepsilon^{2\alpha}\) (high exponent \(\alpha=0\)) are bounded above and away from zero. On these entries the gradient obeys
\[
 \partial_k\mathscr E_p(x^\theta)=1-(x_k^\theta/\|x^\theta\|_p)^\delta
 =1-\lambda^\alpha+O(\delta),
\]
uniformly even if \(\delta\log(1/\varepsilon)\) is arbitrarily large, since \(0<\lambda^\alpha\le1\). The corresponding coordinate differences are \(O(\varepsilon^2)\).

A terminal coordinate has \(x^0_k=0,\ x_k=\varepsilon^2 z_k\), \(0\le z_k\le C\). Integration of its gradient times \(x_k\) gives \((1-\lambda)x_k+O(\delta\varepsilon^2)\): use \(\|x^\theta\|_p^{-\delta}=1+O(\delta)\), \(\int_0^1\theta^\delta d\theta=1/(1+\delta)\), and \(\sup_{0\le z\le C}|z^{1+\delta}-z|=O(\delta)\). Zero coordinates contribute zero. Summing this line integral over the fixed-dimensional vector proves the needed first-order expansion **relative to the small perturbation**, not relative to the larger intermediate mass.

The entropy of the proportional baseline cancels exactly by homogeneity: the baseline for the subset sum is \(w_J\) times the common vector and those for the inputs are \(a_i\) times that vector. Therefore the exact Schatten deficit \(d_J=\sum_{i\in J}\|A_i\|_p-\|\sum_{i\in J}A_i\|_p\) obeys
\[
 d_J=n_J+\sum_{\ell=1}^m(1-\lambda^{\alpha_\ell})\Delta_{J,\ell}
 +(1-\lambda)\Delta_{J,0}+O(\delta\varepsilon^2).\tag{5}
\]
In particular, setting \(\alpha_0=1\),
\[
 d_J/\varepsilon^2
 =\sum_{\ell=0}^m\left[\lambda^{\alpha_\ell}h_{J,\ell}
 +(1-\lambda^{\alpha_\ell})q_{J,\ell}\right]+o(1).\tag{6}
\]
All summands on the right before the \(o(1)\) error are nonnegative. All estimates are uniform as \(\delta,\varepsilon\downarrow0\) for the fixed data.

## 5. Excluding the no-contrast case, including superexponential paths

Suppose \(q_{ij}=0\) for all pairs. Then the graph rotations are common to all inputs and can be removed exactly; the high and intermediate baseline remains proportional. Since \(h>0\), the terminal residuals \(L_{i,0}\) have strictly positive triple trace deficit, hence at least one pair trace deficit is strictly positive by the exact balanced-factor Gram identity (zero pair deficits imply equal full left/right Grams).

We require a more precise estimate than (6) if \(\lambda\to0\). Let \(P_\varepsilon=\operatorname{diag}(R,B_\varepsilon)\), and let \(L_{J,\ell}=\sum_{i\in J}L_{i,\ell}\). Section 2 removes the intermediate off-diagonal couplings in the unrotated subset sum at singular-value error \(O(\varepsilon^{4-2\alpha_m})\) when \(m\ge1\) (no error if \(m=0\)). On each intermediate positive block \(P=w\varepsilon^{2\alpha_\ell}R_\ell\), with \(C=\varepsilon^2L_{J,\ell}\), one has uniformly for \(1<p\le2\)
\[
 \operatorname{tr}|P+C|^p
 =\operatorname{tr}P^p+p\Re\operatorname{tr}P^{p-1}C+
 O(\varepsilon^{4-2\alpha_\ell}).
\]
To justify the error, use the Hermitian dilation and the trace Taylor formula for \(f(x)=|x|^p\). The dilation spectra along the segment avoid \((-\lambda_{\min}(P)/2,\lambda_{\min}(P)/2)\), and the divided differences of \(f'\) on these bounded spectra have magnitude \(O(1/\lambda_{\min}(P))\), also for opposite signs. The second trace derivative is therefore bounded by \(O(\|C\|_F^2/\lambda_{\min}(P))\). The first derivative is \(p\Re\operatorname{tr}P^{p-1}C\), obtained by diagonalizing the unperturbed dilation. The high block is exact. The terminal block contributes \(\varepsilon^{2p}\|\sum L_{i,0}\|_p^p\).

Taylor expand the \(1/p\)-root about \(w^p\|P_\varepsilon\|_p^p\), which is bounded away from zero. All first-order intermediate shifts in the norm have coefficient independent of \(w\), since \((w\|P_\varepsilon\|_p)^{1-p}(w\varepsilon^{2\alpha_\ell}R_\ell)^{p-1}=\|P_\varepsilon\|_p^{1-p}(\varepsilon^{2\alpha_\ell}R_\ell)^{p-1}\). They cancel exactly from the deficit. The norm expansion error is \(O(\varepsilon^{4-2\alpha_m}+\varepsilon^4)=o(\varepsilon^{2p})\), since \(\alpha_m<1\) is fixed and \(p\downarrow1\); for \(m=0\) take \(\alpha_m=0\) in this error. The singular-value coupling errors are also harmless in the \(p\)-norm by its Lipschitz bound in fixed dimension. We obtain
\[
 d_J=\frac{\varepsilon^{2p}}{p\|P_\varepsilon\|_p^{p-1}}
 \left[\sum_{i\in J}a_i^{1-p}\|L_{i,0}\|_p^p
       -w_J^{1-p}\|\sum_{i\in J}L_{i,0}\|_p^p\right]
 +o(\varepsilon^{2p}).
\]
The bracket converges to the terminal trace deficit. Consequently \(D_p\ge c\varepsilon^{2p}\) and \(N_p=O(\varepsilon^{2p})\), excluding any positive scaled-ratio subsequence in the no-contrast case. In particular a superexponentially small terminal scale cannot evade the theorem.

## 6. Pair compatibility and the sharp coefficient

Take any subsequence with \(D_p>0\) and \(\delta L N_p/D_p\ge\kappa>0\), where \(L=\log(1/\delta)\). Equation (6) implies \(N_p=O(\varepsilon^2)\), so \(D_p=O(\delta L\varepsilon^2)\) and each \(d_{ij}/\varepsilon^2\to0\).

By Section 5 some pair has \(q_{ij,\ell}>0\) at some scale, hence (6) forces \(\lambda\to1\), because \(\alpha_\ell>0\) for every lower block. Equation (6) now gives \(h_{ij,\ell}=0\) for every pair and scale. On each intermediate block the equality \(h_{ij,\ell}=0\) says that the projected tangent differences of the two sides are equal for that pair. Therefore all centered projected tangents of the full triple coincide there, and \(h_{\{1,2,3\},\ell}=0\) for every \(\ell\ge1\). Thus the entire positive leading cancellation \(h\) is terminal.

Apply the exact residual gluing lemma (Section 2 of the [two-scale theorem](two-scale-residual-tangents-agent7.md)) to the terminal projected tangents and residuals. Since all three terminal \(h_{ij,0}=0\),
\[
 q_{ij,0}\ge h/2>0\quad\text{for every pair}.\tag{7}
\]
Equations (4)–(5) and \(1-\lambda^{\alpha_\ell}\le1-\lambda\) now imply, pair by pair,
\[
 \sum_{\ell=1}^m(1-\lambda^{\alpha_\ell})\Delta_{ij,\ell}
 +(1-\lambda)\Delta_{ij,0}
 \ \ge\ (1-\lambda)\varepsilon^2(q_{ij,0}+o(1)).
\]
Indeed every intermediate leading \(q_{ij,\ell}-h_{ij,\ell}=q_{ij,\ell}\ge0\), so the only possibly negative terms are \(o(\varepsilon^2)\) errors multiplied by at most \(1-\lambda\). By (7) the resulting lower bound is positive eventually. Writing \(E=\sum n_{ij}\), (5) gives \(E\le D_p+O(\delta\varepsilon^2)=O(\delta L\varepsilon^2)\).

The elementary Gram trace modulus \(n^2\le C E\) for bounded total trace mass (as proved in Section 4 of the two-scale theorem) and \(n=\varepsilon^2(h+o(1))\) imply \(\varepsilon^2\le C\delta L\). Hence \(L_\varepsilon=\log(1/\varepsilon^2)\ge L-\log L-O(1)\). Also \(\lambda=e^{-\delta L_\varepsilon}\to1\), so \(1-\lambda=(1+o(1))\delta L_\varepsilon\). Summing (5), using \(E\ge0\) and (7), we obtain
\[
 D_p\ge(1-o(1))\delta L_\varepsilon\varepsilon^2\sum_{i<j}q_{ij,0},
 \qquad N_p=\varepsilon^2(h+o(1)).
\]
The \(O(\delta\varepsilon^2)\) error is negligible because \(L_\varepsilon\to\infty\). Therefore
\[
 \delta L N_p/D_p\le(1+o(1))\frac{L}{L_\varepsilon}
     \frac{h}{\sum_{i<j}q_{ij,0}}\le 2/3+o(1).
\]
This covers every positive scaled-ratio subsequence, proving the theorem.

For sharpness take the balanced conjugate rank-one graph tangents from Section 5 of the two-scale theorem, supported entirely in the terminal space, with \(\varepsilon^2=\delta\). Add the prescribed proportional positive intermediate cores and, if desired, a proportional nonzero terminal residual on a separate subspace. They contribute no trace deficit, while the terminal tangent contrast has \(h=1,q_{ij,0}=1/2\) and trace pair deficits \(O(\varepsilon^4)\). Equations (5)–(6) then give \(N_p=(1+o(1))\delta\), \(D_p=(3/2+o(1))\delta^2L\), attaining \(2/3\).

## 7. Scope

This theorem allows genuinely coupled fixed spectral hierarchies with intermediate exponents spanning any prescribed finite set in \((0,1)\), and order-\(\varepsilon^2\) residuals interacting with all the lower blocks. No condition number of the complete core is assumed bounded. It explains why such intermediate scales cannot hide terminal cancellation: equality on positive intermediate cores forces compatibility there, their leading entropy shifts are nonnegative, and the terminal scale retains the full pairwise charge. It also excludes paths with superexponentially small terminal scales in the no-contrast case.

The proof requires fixed finite-dimensional data, fixed weights and exponents, proportional leading intermediate cores, and \(h>0\). It does not settle the unrestricted leading coefficient or arbitrary varying hierarchies. The unrestricted candidate upper coefficient 2 is in [the BKM derivative-filter theorem](bkm-derivative-filter-agent7.md). No original-problem-count increment.
