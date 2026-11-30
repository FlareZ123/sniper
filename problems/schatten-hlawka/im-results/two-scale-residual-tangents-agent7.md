# Sharp trace-endpoint coefficient for fixed two-scale tangents with pre-existing small singular values

**Agent 7, 2026-11-30. Candidate analytic partial theorem; independent review and external novelty assessment pending.** This addresses a genuinely broad-spectrum class not covered by the subpolynomial spectral-range theorem: arbitrary fixed low residual matrices can have singular values on the same vanishing scale as the new tangent tails, and can interact noncommutatively with those tails. It is not an unrestricted reduction.

## 1. Statement

Fix positive weights \(a_1,a_2,a_3\) summing to one, a positive definite \(r\times r\) core \(R\) of trace one, fixed rectangular tangent maps \(X_i,Y_i\) with common respective lower row spaces, and arbitrary fixed rectangular residual matrices \(L_i\) between these lower spaces. Write
\[
 Z_X=\begin{pmatrix}0&-X^*\\X&0\end{pmatrix},\qquad
 A_i(\varepsilon)=e^{\varepsilon Z_{X_i}}
 \begin{pmatrix}a_iR&0\\0&\varepsilon^2L_i\end{pmatrix}
 e^{-\varepsilon Z_{Y_i}},\qquad\varepsilon>0 .
\]
The lower spaces need not have the same dimension, and residual matrices can overlap the tangent ranges. The singular values of each input are exactly the union of those of \(a_iR\) and \(\varepsilon^2L_i\).

For a nonempty index set \(J\), put \(w_J=\sum_{i\in J}a_i\), weighted means \(\bar X_J=w_J^{-1}\sum_{i\in J}a_i X_i\), likewise \(\bar Y_J\), and
\[
 \begin{aligned}
 T_J&=\sum_{i\in J}a_i(X_i-\bar X_J)R(Y_i-\bar Y_J)^*,\\
 q_J&=\tfrac12\sum_{i\in J}a_i\big(\|(X_i-\bar X_J)R^{1/2}\|_F^2+
 \|(Y_i-\bar Y_J)R^{1/2}\|_F^2\big),\\
 r_J&=\sum_{i\in J}\|L_i\|_1,\qquad
 m_J=\|T_J+\sum_{i\in J}L_i\|_1,\qquad h_J=q_J+r_J-m_J\ge0 .
 \end{aligned}
\]
The nonnegativity follows by trace triangle inequality and factor Cauchy–Schwarz. Let \(h=h_{\{1,2,3\}}>0\), a nondegeneracy assumption on the fixed leading total cancellation.

For every path \(\varepsilon=\varepsilon(\delta)\downarrow0\), \(p=1+\delta\downarrow1\), with nonzero pair denominator \(D_p\), the Schatten deficits of these triples satisfy
\[
 \boxed{\limsup_{\delta\downarrow0}\delta\log(1/\delta)N_p/D_p\le2/3.}
\]
The coefficient is sharp even if every \(L_i\ne0\) and the normalized positive spectral range is of order \(1/\delta\) along the attaining path.

## 2. New algebraic gluing lemma: low residuals cannot hide contrast cancellation

The crucial fixed-data assertion is independent of \(p,\varepsilon\):
\[
 \boxed{h_{ij}=0\ \text{for all three pairs}\quad\Longrightarrow\quad
 h\le2q_{ij}\ \text{for each pair}.}\tag{1}
\]
Without residuals this follows from the two-dimensional index contrast argument. With residuals, simply applying the reverse triangle inequality to the two contrast terms is not sufficient; one must first prove their compatibility with all three residuals.

Factor \(L_i=M_iN_i^*\) using balanced singular-value factors, so \(M_i^*M_i=N_i^*N_i\) and \(\|M_i\|_F^2=\|N_i\|_F^2=\|L_i\|_1\). The number of columns may depend on \(i\). Zero residuals are allowed. Put \(k_{ij}=a_i a_j/(a_i+a_j)\) and
\[
 P_{ij}=\sqrt{k_{ij}}(X_i-X_j)R^{1/2},\qquad
 Q_{ij}=\sqrt{k_{ij}}(Y_i-Y_j)R^{1/2}.
\]
Then \(T_{ij}=P_{ij}Q_{ij}^*\), \(q_{ij}=(\|P_{ij}\|_F^2+\|Q_{ij}\|_F^2)/2\).

For any factors \(P,Q\) with matched column counts, after padding row spaces,
\[
 \tfrac12(\|P\|_F^2+\|Q\|_F^2)-\|PQ^*\|_1
 =\tfrac12\min_{U\text{ unitary}}\|P-UQ\|_F^2.
\]
Consequently \(h_{ij}=0\) says there is a unitary aligning the three corresponding blocks \(M_i,M_j,P_{ij}\) with \(N_i,N_j,Q_{ij}\) exactly. In particular all their pairwise block Grams coincide.

Let \(w=(\sqrt{a_1},\sqrt{a_2},\sqrt{a_3})^\top\), and define the full centered tangent rows
\[
 \mathsf X=[\sqrt{a_i}(X_i-\bar X)R^{1/2}]_{i=1}^3,\qquad
 \mathsf Y=[\sqrt{a_i}(Y_i-\bar Y)R^{1/2}]_{i=1}^3.
\]
They annihilate \(w\otimes I_r\). For a real index vector \(v\in w^\perp\) denote their restrictions by \(X_v=\mathsf X(v\otimes I_r)\), \(Y_v=\mathsf Y(v\otimes I_r)\). The unit contrast \(v_{ij}=(\sqrt{a_j}e_i-\sqrt{a_i}e_j)/\sqrt{a_i+a_j}\) gives \(X_{v_{ij}}=P_{ij},Y_{v_{ij}}=Q_{ij}\).

Fix \(i\). Its two incident contrasts \(v_{ij},v_{ik}\) are linearly independent in the two-dimensional \(w^\perp\) (all weights are positive). The pair equalities just proved imply \(M_i^*X_{v_{ij}}=N_i^*Y_{v_{ij}}\) and the same for \(v_{ik}\). By linearity,
\[
 M_i^*X_v=N_i^*Y_v\quad\text{for every }v\in w^\perp.
\]
Moreover \(M_i^*M_j=N_i^*N_j\) for all \(i,j\).

Now choose any selected pair \(ij\) and complete \(v=v_{ij}\) to a real orthonormal basis \(v,v'\) of \(w^\perp\). The weighted variance identity gives
\[
 X_v^*X_v+X_{v'}^*X_{v'}=\sum_{\ell<m}(a_\ell+a_m)P_{\ell m}^*P_{\ell m},
\]
and its right analogue. Since all three contrast Grams match, \(X_{v'}^*X_{v'}=Y_{v'}^*Y_{v'}\). Thus the concatenated factors \([M_1,M_2,M_3,X_{v'}]\) and \([N_1,N_2,N_3,Y_{v'}]\) have identical Grams, hence admit an exact unitary alignment. With \(q'=(\|X_{v'}\|_F^2+\|Y_{v'}\|_F^2)/2\), this means
\[
 \|\sum_i L_i+X_{v'}Y_{v'}^*\|_1=r_{\{1,2,3\}}+q'.
\]
Also \(q_{\{1,2,3\}}=q_{ij}+q'\), \(T_{\{1,2,3\}}=X_vY_v^*+X_{v'}Y_{v'}^*\), and \(\|X_vY_v^*\|_1=q_{ij}\). The reverse trace triangle inequality proves (1).

This lemma is exact for arbitrary ranks, residual sizes and strictly positive weights. It also shows that if one pair has zero contrast energy, zero pair leading deficits force zero total leading deficit.

## 3. Two-scale singular-value and entropy expansions

All constants below can depend on the fixed data but not on \(\delta,\varepsilon\). Simultaneously rotate each subset sum \(S_J=\sum_{i\in J}A_i(\varepsilon)\) by the left and right mean graph rotations. Expanding the fixed finite-dimensional unitary exponentials gives blocks
\[
 \begin{pmatrix}
 w_JR-\frac{\varepsilon^2}{2}(V_XR+RV_Y)+O(\varepsilon^4)&O(\varepsilon^3)\\
 O(\varepsilon^3)&\varepsilon^2(T_J+\sum_{i\in J}L_i)+O(\varepsilon^4)
 \end{pmatrix},
\]
where \(V_X=\sum_{i\in J}a_i(X_i-\bar X_J)^*(X_i-\bar X_J)\), and \(V_Y\) likewise. To check the expansion, the top-left block of \(e^{-\varepsilon Z_{\bar X_J}}e^{\varepsilon Z_{X_i}}\) is \(I+\varepsilon^2(-X_i^*X_i/2+\bar X_J^*X_i-\bar X_J^*\bar X_J/2)+O(\varepsilon^4)\), whose weighted coefficient sum is \(-V_X/2\); the bottom-left block is \(\varepsilon(X_i-\bar X_J)+O(\varepsilon^3)\). The transformed residual contributes \(\varepsilon^2L_i+O(\varepsilon^4)\) in the bottom block, \(O(\varepsilon^3)\) off-diagonal and \(O(\varepsilon^4)\) in the top block.

Let \(\tau_J\) be the sum of singular values of \(S_J\) beyond its largest \(r\), and \(n_J=\sum_{i\in J}\|A_i\|_1-\|S_J\|_1\). The top core is bounded away from singularity for fixed data, and off-diagonal errors have trace norm \(O(\varepsilon^3)\). Weyl singular-value perturbation and first-order trace-norm expansion about the positive definite top block give
\[
 \tau_J=\varepsilon^2 m_J+O(\varepsilon^3),\quad
 \sum_{\ell\le r}\sigma_\ell(S_J)=w_J-\varepsilon^2q_J+O(\varepsilon^3),\quad
 n_J=\varepsilon^2h_J+O(\varepsilon^3).\tag{2}
\]
For the top trace-norm expansion one may use
\(0\le\|P+B\|_1-\operatorname{tr}P-\Re\operatorname{tr}B\le\|B\|_F^2/(2\lambda_{\min}(P))\) for positive definite \(P\), by testing and maximizing over unitaries; here \(B=O(\varepsilon^2)\). Each tail singular value is \(O(\varepsilon^2)\), and each top singular value differs from \(w_J\lambda_\ell(R)\) by \(O(\varepsilon^2)\).

A relative-in-\(\delta\) entropy expansion is essential: an unqualified \(O(\varepsilon^3)\) error in a Schatten pair deficit would be too large. For fixed-length nonnegative singular-value vectors \(x\) (all entries in a fixed positive compact interval) and \(y\) with \(0\le y_\ell\le C\varepsilon^2\), set \(p=1+\delta\), \(\lambda=\varepsilon^{2\delta}\). Uniformly over such vectors,
\[
 \|(x,y)\|_1-\|(x,y)\|_p
 =\|x\|_1-\|x\|_p+(1-\lambda)\sum_\ell y_\ell+O(\delta\varepsilon^2).\tag{3}
\]
Indeed, put \(b=\|x\|_p^p\) bounded above and below and \(z_\ell=y_\ell/\varepsilon^2\). Taylor expansion of \((b+\sum y_\ell^p)^{1/p}\) gives first-order increment \(p^{-1}b^{1/p-1}\sum y_\ell^p\) and error \(O(\delta(\sum y_\ell^p)^2)\), since the second derivative has factor \(1/p-1\). On the fixed interval for \(z_\ell\), \(|z_\ell^p-z_\ell|\le C\delta\) by the boundedness of \(z^\theta|\log z|\) including the limit at zero. Thus \(\sum y_\ell^p=\lambda\sum y_\ell+O(\delta\varepsilon^2)\), and \(p^{-1}b^{1/p-1}=1+O(\delta)\), proving (3).

For the high vectors of the subset sum and input cores, the entropy of \(w_J\lambda(R)\) is exactly the sum of those of \(a_i\lambda(R)\), by homogeneity. The gradient of \(x\mapsto\|x\|_1-\|x\|_p\) is \(O(\delta)\) on the positive compact range, so the top correction is \(O(\delta\varepsilon^2)\). Therefore the exact subset Schatten deficit \(d_J=\sum_{i\in J}\|A_i\|_p-\|S_J\|_p\) obeys
\[
 d_J=n_J+(1-\lambda)(\tau_J-\varepsilon^2r_J)+O(\delta\varepsilon^2).\tag{4}
\]
In particular \(d_J=O(\varepsilon^2)\), and by (2),
\[
 d_J/\varepsilon^2=\lambda h_J+(1-\lambda)q_J+O(\varepsilon+\delta).\tag{5}
\]
The important feature of (4) is that the exact trace deficit is retained; the error outside the low-tail increment is \(O(\delta\varepsilon^2)\), not \(O(\varepsilon^3)\).

## 4. Positive-scaled-ratio paths and the required scale

Take a subsequence on which \(\delta L N_p/D_p\ge\kappa>0\), \(L=\log(1/\delta)\). By (5), \(D_p=O(\delta L\varepsilon^2)\), hence \(d_{ij}/\varepsilon^2\to0\) for all pairs.

If all \(q_{ij}=0\), all the tangent maps \(X_i\) agree and all \(Y_i\) agree. Rotate these common frames away exactly. Each input is block diagonal with high block \(a_iR\) and low block \(\varepsilon^2 L_i\), so Taylor expansion of the \(1/p\) power gives
\[
 d_J=\frac{\varepsilon^{2p}}{p\|R\|_p^{p-1}}
 \left(\sum_{i\in J}a_i^{1-p}\|L_i\|_p^p-w_J^{1-p}\|\sum_{i\in J}L_i\|_p^p\right)+O(\delta\varepsilon^{4p}).
\]
The parenthesized expression tends to the trace deficit of the fixed low matrices. Since \(h>0\), some low pair trace deficit is strictly positive: otherwise the three balanced-factor pair Grams agree, which implies full Gram agreement and zero low triple trace deficit. Thus \(D_p\ge c\varepsilon^{2p}\) and \(N_p=O(\varepsilon^{2p})\), contradicting the positive-scaled-ratio assumption. We may assume some \(q_{ij}>0\).

By (5) and nonnegativity of \(h_{ij},q_{ij}\), this forces \(1-\lambda\to0\), equivalently \(\delta\log(1/\varepsilon^2)\to0\). Equation (5) now gives \(h_{ij}=0\) for each pair (these are fixed data). By (1), \(q_{ij}\ge h/2>0\) for every pair. In particular (2) gives \(\tau_{ij}-\varepsilon^2r_{ij}=\varepsilon^2(q_{ij}+O(\varepsilon))>0\) eventually. Writing \(E=\sum n_{ij}\) for the trace pair deficits, (4) implies \(E\le D_p+O(\delta\varepsilon^2)=O(\delta L\varepsilon^2)\).

For clarity, the following elementary trace estimate supplies the scale even with residuals. Use balanced SVD factors for the three \(A_i\); let \(G,H\) be their left/right full Grams. The diagonal blocks agree, and each two-input principal Gram pair has Bures distance \(\sqrt{2n_{ij}}\). For PSD Grams \(P,Q\) with bounded trace, optimal factor alignment gives \(\|P-Q\|_1\le(\sqrt{\operatorname{tr}P}+\sqrt{\operatorname{tr}Q})b(P,Q)\). Sum the three zero-extended pair discrepancies to bound \(\|G-H\|_1=O(\sqrt E)\). The Powers–Størmer inequality gives \(b(G,H)^2\le\|\sqrt G-\sqrt H\|_F^2\le\|G-H\|_1\). Hence \(n=\frac12 b(G,H)^2=O(\sqrt E)\), where \(n=n_{\{1,2,3\}}\). By (2), \(n=\varepsilon^2(h+O(\varepsilon))\) with \(h>0\), so \(E\ge c\varepsilon^4\). It follows that
\[
 \varepsilon^2\le C\delta L,\qquad L_\varepsilon:=\log(1/\varepsilon^2)\ge L-\log L-O(1).\tag{6}
\]

## 5. Conclusion and broad-spectrum sharpness

We have \(\lambda=e^{-\delta L_\varepsilon}\to1\), \(L_\varepsilon\to\infty\), and the sum of exact low-tail increments is \(\varepsilon^2(\sum q_{ij}+O(\varepsilon))\). Since the trace pair deficits are nonnegative, (4) yields
\[
 D_p\ge(1-o(1))\delta L_\varepsilon\varepsilon^2\sum_{i<j}q_{ij}.
\]
By (5), \(N_p=\varepsilon^2(h+o(1))\). Applying (1) and (6),
\[
 \delta L N_p/D_p\le (1+o(1))\,\frac{L}{L_\varepsilon}\frac{h}{\sum q_{ij}}\le2/3+o(1).
\]
This handles every positive-scaled-ratio subsequence.

To attain the coefficient with genuinely broad spectra, use \(r=1,R=1,a_i=1/3\), balanced complex graph tangents \(X_j=\omega^j e,\ Y_j=\bar\omega^j f\) for \(\omega=e^{2\pi i/3}\), where \(e,f\) are unit lower vectors. Add a nonzero common low residual \(L_j=a_j L_0\) on a separate orthogonal lower block (orthogonal to \(e,f\) on the two sides). It is aligned with every tangent contrast. This is the balanced rank-one example with \(h=1,q_{ij}=1/2\), tensored only trivially, plus an extra common lower block. Its trace pair deficits are \(O(\varepsilon^4)\), since the added positive common block contributes no deficit and the original pair overlaps differ by \(O(\varepsilon^2)\). At \(\varepsilon^2=\delta\), (4) gives \(d_{ij}=(1/2+o(1))\delta^2 L\) and \(N_p=(1+o(1))\delta\). Every input has low singular values of order \(\delta\), so its normalized density has positive spectral range of order \(1/\delta^p\), not subpolynomial. This establishes sharpness within the stated class.

## 6. Scope and remaining work

The algebraic lemma (1) treats arbitrary low residual matrices, including genuine overlap with tangent ranges: exact pair-leading trace alignment forces each residual to be compatible with both independent index contrasts. This is stronger than adding an orthogonal common low block. The entropy expansion pays only for **new** tail mass, subtracting pre-existing small singular values rather than charging them again. Thus the broad-spectrum mechanism cannot defeat the coefficient \(2/3\) in this fixed two-scale nondegenerate model.

The result does not cover varying core/tangent data, vanishing leading \(h\), a hierarchy of arbitrarily many spectral scales, or different exponents for pre-existing tails larger than the tangent scale. Extending the exact residual compatibility lemma to relative approximate equalities and localizing it over spectral scales are plausible next steps. No original-problem-count increment. The unrestricted candidate upper coefficient 2 is in [the BKM derivative-filter theorem](bkm-derivative-filter-agent7.md).
