# General analytic tangent classification at a proportional singular core

**Agent 7, 2026-11-30. Candidate analytic partial theorem, independent review and external novelty assessment pending.** Unlike the graph-rotation models, this theorem starts with arbitrary analytic rectangular matrix paths with a proportional limiting core. The first-order high-block perturbations, second-order off-diagonal perturbations and all higher Taylor coefficients are free.

## 1. Statement

Let \(\varepsilon>0\), \(q=\varepsilon^2\), and consider three fixed finite-dimensional complex matrix germs real-analytic in \(\varepsilon\) near zero, with compatible rectangular block sizes:
\[
 A_i(\varepsilon)=
 \begin{pmatrix}
 a_i R+\varepsilon H_i+\varepsilon^2 K_i &\varepsilon B_i+\varepsilon^2 B_i'\\
 \varepsilon C_i+\varepsilon^2 C_i'&\varepsilon^2 D_i
 \end{pmatrix}+O(\varepsilon^3),\qquad i=1,2,3.
\]
Here \(R>0\) is a fixed square \(r\times r\) matrix with \(\operatorname{tr}R=1\), the weights \(a_i>0\) sum to one, and all other displayed matrices are arbitrary. In particular only the **first-order** lower-right block is required to vanish. The high block need not remain Hermitian, positive, proportional, or of fixed singular spectrum.

Define the graph tangents and effective terminal matrices
\[
 X_i=C_i(a_iR)^{-1},\qquad Y_i=B_i^*(a_iR)^{-1},\qquad
 L_i=D_i-C_i(a_iR)^{-1}B_i .
\]
For a nonempty index set \(J\), let \(w_J=\sum_{i\in J}a_i\), and let bars denote the corresponding weighted means. As in the [two-scale residual theorem](two-scale-residual-tangents-agent7.md), set
\[
\begin{aligned}
 T_J&=\sum_{i\in J}a_i(X_i-\bar X_J)R(Y_i-\bar Y_J)^*,\\
 q_J&=\tfrac12\sum_{i\in J}a_i\left(
 \|(X_i-\bar X_J)R^{1/2}\|_F^2+
 \|(Y_i-\bar Y_J)R^{1/2}\|_F^2\right),\\
 r_J&=\sum_{i\in J}\|L_i\|_1,\qquad
 h_J^{\rm low}=q_J+r_J-\|T_J+\sum_{i\in J}L_i\|_1 .
\end{aligned}
\]
Write \(M=\sum_{i<j}q_{ij}\). In an eigenbasis of \(R\) with eigenvalues \(r_b>0\), define a nonnegative quadratic form on high perturbations by
\[
 \Phi_R(H)=\tfrac14\sum_{b,c}\frac{|H_{bc}-\overline{H_{cb}}|^2}{r_b+r_c}.
\]
Define the high skew-polar variance
\[
 h_J^{\rm high}=\sum_{i\in J}a_i\Phi_R(H_i/a_i)-
 w_J\Phi_R\left(\sum_{i\in J}H_i/w_J\right)\ge0,
 \qquad h_J=h_J^{\rm low}+h_J^{\rm high},\quad h=h_{123}.
\]
For \(p=1+\delta\downarrow1\), put \(L=\log(1/\delta)\), and let \(N_p,D_p\) be the triple and summed pair Schatten deficits. Consider all paths \(\varepsilon(\delta)\downarrow0\) for which \(D_p>0\).

**If \(M>0\),** the complete path-optimal classification is:
* If any leading pair defect \(h_{ij}>0\), or if \(h=0\), then \(\delta L N_p/D_p\to0\) on every path.
* If all \(h_{ij}=0\) and \(h>0\), the exact trace pair deficit \(E(\varepsilon)=\sum_{i<j}n_{ij}\) has a leading monomial
\[
 E(\varepsilon)\sim c\varepsilon^{2\kappa},\qquad c>0,\quad
 \kappa\in\{3/2,2\}.
\]
The supremum of all path limsups is exactly
\[
 \boxed{\frac{h(\kappa-1)}{M}\le\frac23,}
\]
attained by \(q=\delta^{1/(\kappa-1)}\). Thus the first-order high perturbations and arbitrary higher coefficients can reduce, but not increase, the universal sharp \(2/3\) bound.

**If \(M=0\) and \(h>0\),** the unscaled ratio \(N_p/D_p\) is bounded uniformly as \(\delta,\varepsilon\downarrow0\). The doubly degenerate case \(M=h=0\) may contain higher-order contrasts and is not included in this theorem.

## 2. High-block expansion and polar variance

For a fixed positive definite matrix \(P\), the trace norm is real-analytic near \(P\). Let \(U_\varepsilon\) be the unitary polar factor of \(P+\varepsilon H+\varepsilon^2 K+O(\varepsilon^3)\); then \(U_0=I\). Write
\[
 U_\varepsilon=I+\varepsilon\Omega+
 \varepsilon^2(\Omega^2/2+\Omega_2)+O(\varepsilon^3)
\]
with \(\Omega,\Omega_2\) skew-Hermitian, using unitarity. Hermiticity of \(U_\varepsilon^*(P+\varepsilon H+\cdots)\) yields
\[
 \Omega P+P\Omega=H-H^* .
\]
Taking the real trace of this positive polar product gives the exact expansion
\[
 \|P+\varepsilon H+\varepsilon^2 K+O(\varepsilon^3)\|_1
 =\operatorname{tr}P+\varepsilon\Re\operatorname{tr}H+
 \varepsilon^2\big(\Re\operatorname{tr}K-\tfrac12\operatorname{tr}P\Omega^2\big)
 +O(\varepsilon^3).
\]
Indeed \(\Re\operatorname{tr}\Omega H=\tfrac12\operatorname{tr}\Omega(H-H^*)=\operatorname{tr}P\Omega^2\), and the real trace of every skew-Hermitian matrix times \(P\) vanishes. Solving entrywise for \(\Omega\) in an eigenbasis of \(P\) gives the displayed quadratic form: \(-\frac12\operatorname{tr}P\Omega^2=\Phi_P(H)\). In particular \(\Phi_{aR}(H)=a\Phi_R(H/a)\).

The form is the squared norm of a linear transformation of the skew-Hermitian part, so its weighted variance is nonnegative. It vanishes on a pair precisely when
\[
 H_i/a_i-(H_i/a_i)^*=H_j/a_j-(H_j/a_j)^*.
\]
Hence if all pair high variances vanish, the full high variance vanishes. No conclusion that the Hermitian parts are proportional is needed.

## 3. Second-order core and Schur-complement tails

Apply the individual constant-tangent graph rotations \(e^{-\varepsilon Z_{X_i}}\) and \(e^{\varepsilon Z_{Y_i}}\), where \(Z_X=\left(\begin{smallmatrix}0&-X^*\\X&0\end{smallmatrix}\right)\). By the definitions of \(X_i,Y_i\) the resulting first-order off-diagonal blocks vanish, and Taylor multiplication gives
\[
 e^{-\varepsilon Z_{X_i}}A_i e^{\varepsilon Z_{Y_i}}=
 \begin{pmatrix}
 a_iR+\varepsilon H_i+\varepsilon^2\widehat K_i+O(\varepsilon^3)&O(\varepsilon^2)\\
 O(\varepsilon^2)&\varepsilon^2 L_i+O(\varepsilon^3)
 \end{pmatrix}.
\]
Here \(\widehat K_i=K_i+(a_i/2)(X_i^*X_i R+R Y_i^*Y_i)\). To check the terminal coefficient, the three second-order contributions involving the original off-diagonal/upper blocks are \(-X_iB_i-C_iY_i^*+X_i a_iR Y_i^*=-C_i(a_iR)^{-1}B_i\). The remaining first-order high perturbation does not affect that coefficient.

For a subset sum \(S_J=\sum_{i\in J}A_i\), rotate instead by the mean tangents. Expanding the change from the individual rotations gives diagonal blocks
\[
\begin{aligned}
 P_J(\varepsilon)
 &= w_JR+\varepsilon\sum_{i\in J}H_i+
 \varepsilon^2\left[\sum_{i\in J}\widehat K_i-\tfrac12(V_XR+RV_Y)\right]
 +O(\varepsilon^3),\\
 Q_J(\varepsilon)&=\varepsilon^2(T_J+\sum_{i\in J}L_i)+O(\varepsilon^3),\\
 V_X&=\sum_{i\in J}a_i(X_i-\bar X_J)^*(X_i-\bar X_J),
\end{aligned}
\]
and similarly \(V_Y\). The off-diagonal blocks are \(O(\varepsilon^2)\), since the first-order high-core contributions cancel after taking weighted means. The high perturbations \(\varepsilon H_i\) change only the linear diagonal term at the displayed order and may contribute to the \(O(\varepsilon^2)\) off-diagonal terms.

The positive and negative spectra of the high Hermitian dilation stay separated from the low dilation by a fixed gap. The Sylvester-conjugation lemma in [the hierarchical theorem, Section 2](hierarchical-core-tangents-agent7.md) removes the off-diagonal dilation blocks at operator-norm error \(O(\varepsilon^4)\). In fixed dimension every singular value differs by \(O(\varepsilon^4)\) from the respective block-diagonal singular value. Consequently, writing \(\tau_J\) for the exact sum of the singular values below the top \(r\),
\[
 \tau_J=q\|T_J+\sum_{i\in J}L_i\|_1+O(\varepsilon^3),
 \qquad \sum_{i\in J}\tau_i=q r_J+O(\varepsilon^3).
\]
The high trace norm formula of Section 2 and \(\frac12\operatorname{tr}R(V_X+V_Y)=q_J\) yield the **exact trace deficit expansion**
\[
 n_J=\sum_{i\in J}\|A_i\|_1-\|S_J\|_1
 =q(h_J^{\rm low}+h_J^{\rm high})+O(\varepsilon^3).
 \tag{2}
\]
The second-order high perturbations \(\widehat K_i\) cancel linearly; their contribution cannot generate an additional leading deficit.

## 4. Relative-in-\(\delta\) entropy expansion for arbitrary high perturbations

A naive Lipschitz bound on the difference of high singular values would give an error \(O(\delta\varepsilon)\), which is too large at the logarithmic endpoint. The necessary cancellation is matrix-valued.

Let \(\mathscr E_p(P)=\|P\|_1-\|P\|_p\) on square invertible matrices in fixed compact neighborhoods of the positive blocks \(w_J R\). The function and its first two derivatives in matrix entries are continuously differentiable in \(p\) near 1 there. One elementary justification is to write \(\operatorname{tr}(P^*P)^{p/2}\) by a fixed holomorphic functional calculus contour around the positive spectrum, uniformly bounded away from zero, using the branch analytic off the nonpositive real axis. Entry derivatives and \(p\)-derivatives of the contour formula are uniformly bounded on smaller neighborhoods; taking the positive \(1/p\) power preserves these bounds. At \(p=1\), \(\mathscr E_1\) vanishes identically; thus its first and second matrix derivatives are \(O(\delta)\). By positive homogeneity its first derivative at \(wR\) is independent of \(w>0\).

Apply this Taylor expansion to each high matrix in Section 3, using as baseline \(w_JR\). Constant terms cancel by homogeneity, and the first-order terms \(\varepsilon\,D\mathscr E_p(R)[\sum H_i]\) cancel exactly between the input blocks and the sum. All second-order terms and Taylor remainders are \(O(\delta q)\). The actual top singular vectors differ from those of the displayed high block by \(O(\varepsilon^4)\); on the positive compact range the entropy gradient is \(O(\delta)\), so replacing the block by actual top singular values costs only \(O(\delta\varepsilon^4)\).

The uniform scalar tail formula of [the two-scale theorem, Section 3](two-scale-residual-tangents-agent7.md) applies because all top singular values are bounded above/below and every tail value is \(O(q)\). Set \(\lambda=q^\delta\), \(F=1-\lambda\), and let \(\Delta_J=\tau_J-\sum_{i\in J}\tau_i\) be the exact new tail mass. We obtain
\[
 \boxed{
 d_J=n_J+F\Delta_J+O(\delta q),\qquad
 \Delta_J=q(q_J-h_J^{\rm low}+O(\varepsilon)).
 }\tag{3}
\]
In particular
\[
 d_J/q=h_J^{\rm high}+\lambda h_J^{\rm low}+(1-\lambda)q_J+
 O(\varepsilon+\delta).\tag{4}
\]
The error in (3) does not contain an unweighted \(O(\varepsilon^3)\) term: the exact trace deficit and tail mass are retained. The nonnegative high variance, unlike the terminal trace cancellation, is not multiplied by \(\lambda\).

## 5. Exact analytic orders of pair trace leakage

For completeness the analytic assumptions improve the generalized-power alternative in [the hierarchical path theorem](hierarchical-path-coefficient-agent7.md) to integer orders in \(\varepsilon\).

Any real-analytic finite Hermitian matrix germ admits analytic eigenvalue branches near zero. An elementary finite-dimensional proof uses induction on dimension. If the limiting eigenvalues separate into at least two groups, the corresponding projections are real-analytic by the fixed contour resolvent formula. Project a basis of each limiting eigenspace and orthonormalize it by the analytic inverse square root of its Gram matrix, obtaining analytic frames. Restrict the matrix to each frame and apply induction in smaller dimension. If all limiting eigenvalues agree, subtract the analytic scalar mean \(\operatorname{tr}H(\varepsilon)/d\). If the resulting germ is identically zero the eigenvalues are already scalar. Otherwise divide by the first nonzero integer power of \(\varepsilon\). Its limiting matrix is nonzero and traceless, hence has distinct eigenvalue groups; use the previous splitting and multiply the resulting eigenvalues back by that power. This proves the assertion, including repeated eigenvalues.

Apply this to \(A(\varepsilon)^*A(\varepsilon)\), which is nonnegative on both sides of zero. Each analytic nonzero eigenvalue branch vanishing at zero has even leading order with positive leading coefficient; its nonnegative square root on \(\varepsilon>0\) therefore equals an analytic germ (possibly not nonnegative on the other side). Thus every singular value admits a one-sided analytic representation, and every trace norm, trace deficit and \(E(\varepsilon)\) is a convergent real power series for \(\varepsilon>0\) sufficiently small.

In particular \(E\) either vanishes identically or has a first monomial \(c\varepsilon^k\) with integer \(k\ge0\), \(c>0\). If all \(h_{ij}=0\), then \(k\ge3\) by (2). If in addition \(h>0\), the dimension-independent trace modulus \(n_{123}^2\le C E\) for bounded total trace mass (see the [two-scale theorem, Section 4](two-scale-residual-tangents-agent7.md)) forces \(k\le4\). This proves the claimed alternatives \(\kappa=k/2\in\{3/2,2\}\) without any genericity condition on the higher analytic coefficients.

## 6. Positive-ratio subsequences and exact optimum

Take a subsequence with \(\delta L N_p/D_p\ge\gamma>0\). By (4), \(N_p=O(q)\), so \(D_p=O(\delta L q)\). Assume \(M>0\). The nonnegative terms in (4) imply \(F\to0\), since a fixed pair has \(q_{ij}>0\). Thus all \(h_{ij}^{\rm low}=h_{ij}^{\rm high}=0\) by (4). The high variance of the full triple vanishes, and \(h=h_{123}^{\rm low}\). Exact residual gluing in [the two-scale theorem, Section 2](two-scale-residual-tangents-agent7.md) gives \(h\le2q_{ij}\) for each pair, hence \(h/M\le2/3\).

Since \(F/\delta\to\infty\) for every path \(q,\delta\downarrow0\), (3) now implies
\[
 D_p=E+qF(M+o(1)),\qquad N_p/q\to h .
 \tag{5}
\]
If \(E\equiv0\), balanced-factor Gram equality implies \(n_{123}\equiv0\); (3) yields \(N_p=O(qF)\), contradicting the positive scaled ratio. If \(E\not\equiv0\), Section 5 yields \(E\sim c q^\kappa\), with finite \(\kappa>1\), whether or not \(h>0\). From \(E\le D_p=O(\delta L q)\) we get
\[
 \log(1/q)\ge (L-\log L-O(1))/(\kappa-1).
\]
Since \(F\to0\), \(F\sim\delta\log(1/q)\). Equation (5) now gives a zero scaled limsup if \(h=0\), and otherwise upper bound \(h(\kappa-1)/M\). On the specific path \(q=\delta^{1/(\kappa-1)}\) equation (3) gives \(D_p/q\sim M\delta L/(\kappa-1)\) and \(N_p/q\to h\) (the term \(E/q=O(\delta)\) is negligible). This attains the claimed bound.

Both leakage exponents actually occur. Start with the balanced analytic graph witness from the two-scale theorem, which has \(h=1,M=3/2\) and \(E\asymp\varepsilon^4\). It attains \(2/3\). On a separate orthogonal terminal direct-sum block add \(\varepsilon^3 F_i\) for three fixed matrices with some strictly positive trace pair deficit, e.g. scalar \(F_1=1,F_2=-1,F_3=0\). These blocks do not change any first- or second-order data, but trace norm additivity gives \(E\asymp\varepsilon^3\). The resulting exact path optimum is \(1/3\). This shows that the higher-order pair leakage penalty can be genuine even without any intermediate spectral scales.

## 7. No first-order graph contrast, nonzero leading defect

Suppose \(M=0\), so all graph tangents on each side coincide. Rotate all three matrices by these common first-order rotations. Their diagonal blocks are \(P_i=a_iR+\varepsilon H_i+\varepsilon^2\widehat K_i+O(\varepsilon^3)\) and \(Q_i=qL_i+O(\varepsilon^3)\); all off-diagonal blocks are \(O(\varepsilon^2)\). The same holds for every subset sum with \(P_J=\sum P_i,Q_J=\sum Q_i\) exactly. Removing the off-diagonal dilation terms by the fixed-gap lemma costs \(O(\varepsilon^4)\) per singular value, so the exact Schatten deficits differ by \(O(\varepsilon^3)\), uniformly near \(p=1\), from those of the block-diagonal triple \(\widetilde A_i=P_i\oplus q L_i\).

We record why its ratio is bounded. The high full-rank blocks have uniformly bounded trace-pair modulus \(n_{\rm high}\le C E_{\rm high}\), including arbitrary \(\varepsilon\)-dependent perturbations in these compact invertible neighborhoods. For balanced square factors \(P_i=X_i'Y_i'^*\), every factor and its inverse is uniformly bounded. Fix the exact unitary aligning the pivot factors \(X_1',Y_1'\) (they have the same column Gram). For each pair \(1i\) an optimal alignment has squared error \(2n_{1i}\); the pivot term and invertibility imply its unitary differs from the pivot unitary by Frobenius norm \(O(\sqrt{n_{1i}})\). Applying the pivot unitary to all factors costs \(O(E_{\rm high})\), proving the trace modulus. The same compact invertibility bounds apply to density-linearized high matrices \(\|P_i\|_p U_i(|P_i|/\|P_i\|_p)^p\). The density linearization inequalities \(N_p\le(\sqrt n+\sqrt{pD_p})^2,\ E\le2pD_p\) (see [the unrestricted BKM proof, Section 1](bkm-derivative-filter-agent7.md)) consequently give a uniform bounded ratio for the high triple.

The fixed low triple \(L_i\) also has bounded ratio as \(p\downarrow1\): if its trace pair deficit is positive this follows by continuity; if it is zero, all balanced pair Grams agree and all \(L_i\) have a common polar alignment, making them simultaneously positive after a left unitary. For such triples the positive-matrix Hlawka bound \(N_p\le pD_p\) follows from the trace-power Jensen comparison used in the [nonproportional hierarchy rigidity theorem, Section 2](hierarchical-core-rigidity-agent7.md). Zero matrices cause no difficulty.

To transfer these bounded block ratios to the direct sum, use the direct-sum deficit decomposition from that same rigidity proof. Explicitly, \(x_i=(\|P_i\|_p,q\|L_i\|_p)\), \(x_J=\sum x_i\), and \(z_J=(\|P_J\|_p,q\|\sum L_i\|_p)\le x_J\) componentwise. The full deficit splits as
\[
 d_J^{\rm diag}=\big(\sum_{i\in J}\|x_i\|_{\ell^p}-\|x_J\|_{\ell^p}\big)
 +(\|x_J\|_{\ell^p}-\|z_J\|_{\ell^p}).
\]
The first term obeys positive-vector Hlawka. The second lies between
\[
 \frac1p\sum_{\ell=1}^2 \frac{x_{J,\ell}^{p-1}(x_{J,\ell}-z_{J,\ell})}
 {\|x_J\|_p^{p-1}}
 \quad\text{and}\quad
 \sum_{\ell=1}^2 \frac{x_{J,\ell}^{p-1}(x_{J,\ell}-z_{J,\ell})}
 {\|x_J\|_p^{p-1}} .
\]
The upper bound is convexity of the norm at \(x_J\); the lower uses \(x^p-z^p\ge x^{p-1}(x-z)\) and the concavity of the \(1/p\) power. For any active block with positive pair intrinsic deficit, the ratio of the full mass to its pair mass is uniformly bounded: high masses approach positive \(a_i\), low masses are \(q\) times norms of fixed matrices. All \(\|x_J\|_p\) are bounded above/below. Thus the already-proved intrinsic block ratio bounds imply \(N_p^{\rm diag}\le C D_p^{\rm diag}\).

Finally \(h>0\) with \(M=0\) means either the high skew variance of the full triple is positive or the low triple trace deficit is positive. In the first case at least one pair has positive high variance, so its high trace deficit is \(\asymp q\) by Section 2. This lower bounds its high Schatten deficit by \(c q\) uniformly for small \(\delta,\varepsilon\): the relative high entropy remainder is \(O(\delta q)\) because first-order terms cancel as in Section 4. In the second case at least one low pair trace deficit is positive by balanced-Gram equality, so its intrinsic Schatten deficit is \(\ge c q\). The lower derivative bound just displayed yields \(D_p^{\rm diag}\ge c q^p\) in either case (the high block weight is bounded below, and a nonzero low mass is comparable to \(q\)). Since \(\varepsilon^3=o(q^p)\) uniformly for \(p\downarrow1\), the perturbation error in passing back to the full matrices is negligible. Hence \(N_p/D_p=O(1)\).

## Scope

This is a fixed-data classification for arbitrary analytic paths with a proportional positive limiting core, no first-order terminal block, and either a nonzero first-order graph contrast or a nonzero order-\(\varepsilon^2\) leading trace defect. It introduces the skew-polar variance and removes all restrictions on first-order high-block perturbations or higher Taylor coefficients, including higher-order off-diagonal terms and terminal ranks. The exact coefficient is computable from the first two Taylor orders and the first nonzero monomial of the exact trace pair deficit. A general analytic path with \(M=h=0\), or with first-order terminal cores not accounted for by proportional hierarchies, may still require further scale analysis. No original-problem-count increment; no unrestricted endpoint resolution.
