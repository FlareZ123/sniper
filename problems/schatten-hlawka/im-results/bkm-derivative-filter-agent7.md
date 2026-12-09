# BKM entropy localization and a square-root derivative filter: unrestricted trace-endpoint coefficient 2

**Agent 7, 2026-11-30. Candidate analytic theorem; independent review and external novelty assessment pending.** This improves the prior unrestricted upper coefficient 3 ([Bures regularization](bures-trace-refinement-agent7.md)), bypassing the refuted pointwise fidelity inequality and resolvent-factor regularizers.

## Theorem

For the sharp dimension-independent Schatten Hlawka constant \(C_p\) of Audenaert–Kittaneh Problem 7, over arbitrary rectangular complex triples,
\[
 \boxed{\frac23\le\liminf_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}
 \le\limsup_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}\le2.}
\]
The lower coefficient is the existing rank-one construction. The new upper bound has no rank, spectral-range, dimension, weight, or nonvanishing-deficit restrictions. The exact coefficient remains open.

## 1. Uniform finite-power control of a localized BKM defect

Let \(0\le K\le T\), \(T>0\), \(0<\eta<1\). For \(0<s\le1\) set
\[
 A_s=K+s(T-K),\quad C_s=A_s-K,\quad
 H_\eta(s)=\operatorname{tr}K-\operatorname{tr}K^{1+\eta}A_s^{-\eta},\qquad
 E_B(s)=\operatorname{tr}K-\operatorname{tr}(K D\log(A_s)[K]).
\]
All \(A_s\) are positive definite. The logarithm derivative is the resolvent integral \(D\log(A)[K]=\int_0^\infty (A+\lambda I)^{-1}K(A+\lambda I)^{-1}d\lambda\). Since the same integral with \(K=A\) equals \(I\),
\[
 E_B(s)=\int_0^\infty\operatorname{tr}(K(A_s+\lambda I)^{-1}C_s(A_s+\lambda I)^{-1})d\lambda\ge0. \tag{1}
\]
It is nondecreasing: \(K^{1/2}(A_s+\lambda I)^{-1}K^{1/2}\) decreases in Loewner order, hence its squared Hilbert–Schmidt norm decreases. Also \(H_\eta(s)\ge0\) and is nondecreasing by antitonicity of the negative power and \(A_s\ge K\) (use a limiting positive perturbation for singular \(K\)).

We prove, uniformly over \(K,T\), as \(t,\eta\downarrow0\) and \(\eta L\to0\), \(L=\log(1/t)\),
\[
 \boxed{E_B(t)\le\frac{1+o(1)}{\eta L}H_\eta(1).}\tag{2}
\]
Using Umegaki entropy alone would not give this uniform finite-power comparison for arbitrarily broad spectra.

### 1.1 Rescaled resolvent distributions

Fix \(s>0\), write \(A=A_s,C=C_s\). For a positive eigenvalue \(g_i\) of \(K\) and unit eigenvector \(u_i\), set
\[
 d_i(u)=g_i\langle u_i,(A+g_i u I)^{-1}C(A+g_i u I)^{-1}u_i\rangle\ge0.
\]
Changing variables \(\lambda=g_i u\) gives \(E_B(s)=\sum_i g_i\int_0^\infty d_i(u)du\), with zero eigenvalues omitted. Put \(c_\eta=\sin(\pi\eta)/\pi\). Differentiate the convergent integral \(A^{-\eta}=c_\eta\int_0^\infty\lambda^{-\eta}(A+\lambda I)^{-1}d\lambda\) and use \(s(T-K)=C\) to obtain the exact identity
\[
 sH_\eta'(s)=c_\eta\sum_i g_i\int_0^\infty u^{-\eta}d_i(u)du.\tag{3}
\]

### 1.2 Relative control of the large-u tail

In an eigenbasis of \(A\), let \(r_j=a_j/g_i>0,\ w_j=|\langle u_i,e_j\rangle|^2\), with \(\sum_jw_j=1\). From \(K\ge g_i u_i u_i^*\),
\[
 d_i(u)\le\sum_j w_j\frac{r_j}{(r_j+u)^2}
 -\left(\sum_j\frac{w_j}{r_j+u}\right)^2 .
\]
Use the tangent inequality \(m^2\ge2m/(1+u)-1/(1+u)^2\) and integrate from \(M\ge4\) to infinity:
\[
 \int_M^\infty d_i(u)du\le\sum_jw_j B_M(r_j),\qquad
 B_M(r)=\frac r{r+M}-2\int_M^\infty\frac{du}{(1+u)(r+u)}+\frac1{1+M}.
\]
Write \(a=1/(1+M)\), \(V_M(r)=B_M(r)-a(1-1/r)\), and \(\phi_\eta(z)=1-\eta+\eta z-z^\eta\ge0\). Direct differentiation gives \(B_M(1)=0,B_M'(1)=a\); hence \(V_M(1)=V_M'(1)=0\), and
\[
 V_M(r)=\frac r{r+M}-2\int_M^\infty\frac{du}{(1+u)(r+u)}+\frac a r .
\]
For \(M\to\infty,\eta\downarrow0,\eta\log M\to0\), uniformly in \(r>0\),
\[
 V_M(r)\le\frac{C_0}{\eta\log M}\phi_\eta(1/r),\tag{4}
\]
with absolute \(C_0\). Indeed:
* For \(0<r\le1/2\), drop the negative integral to obtain \(V_M(r)\le2/(Mr)\). Convexity, \(\phi_\eta(1)=0\), and \(\phi_\eta(2)/\eta\to1-\log2>0\) yield \(\phi_\eta(z)\ge c\eta z\) for \(z\ge2\).
* For \(1/2\le r\le2\), differentiate the displayed formula twice to get \(|V_M''(r)|\le C/M\) uniformly (the integral is absolutely convergent). The zero value and derivative at 1 give \(V_M(r)\le C(r-1)^2/M\). Taylor's theorem using \(\phi_\eta''(z)=\eta(1-\eta)z^{\eta-2}\) gives \(\phi_\eta(1/r)\ge c\eta(r-1)^2\).
* For \(2\le r\le\sqrt M\), \(V_M(r)\le2/\sqrt M\) and \(\phi_\eta(1/r)\ge\phi_\eta(1/2)\ge c\eta\).
* For \(r\ge\sqrt M\), \(V_M(r)\le2\) and \(\phi_\eta(1/r)\ge1-\eta-M^{-\eta/2}\ge c\eta\log M\) under the stated asymptotics.
All constants are absolute. Summing with \(g_iw_{ij}\), use the exact identities
\[
 P=\sum_{i,j}g_iw_{ij}(1-g_i/a_j)=\operatorname{tr}K-\operatorname{tr}K^2A^{-1}\ge0,
 \quad H_\eta(s)=\eta P+\sum_{i,j}g_iw_{ij}\phi_\eta(g_i/a_j).
\]
Here \(P\ge0\) follows from \(KA^{-1}K\le K\). It follows from (4) and \(a=1/(1+M)\) that
\[
 \sum_i g_i\int_M^\infty d_i(u)du
 \le aP+\frac{C_0}{\eta\log M}\sum_{i,j}g_iw_{ij}\phi_\eta(g_i/a_j)
 \le\frac{C_1}{\eta\log M}H_\eta(s).\tag{5}
\]
In particular there is no additive error proportional to total mass.

### 1.3 Mixture integration

Choose \(\log M=\sqrt{L/\eta}\); then \(\eta\log M=\sqrt{\eta L}\to0\) and \(L/\log M\to0\). Restrict (3) to \(u\le M\) and apply (5):
\[
 sH_\eta'(s)\ge c_\eta M^{-\eta}\left(E_B(s)-\frac{C_1}{\eta\log M}H_\eta(s)\right).
\]
For \(t\le s\le1\), monotonicity bounds the right side below by the same expression with \(E_B(t),H_\eta(1)\). Integrate \(ds/s\) from \(t\) to \(1\), use \(H_\eta(t)\ge0\), and rearrange:
\[
 E_B(t)\le\left(\frac1{c_\eta M^{-\eta} L}+\frac{C_1}{\eta\log M}\right)H_\eta(1)
 =\frac{1+o(1)}{\eta L}H_\eta(1).
\]
This proves (2), even if the entropy is zero. Every error is scalar and dimension-independent.

## 2. Bures approximation by a positive square-root derivative

Fix \(s>0\), write \(A=A_s,S=\sqrt A\), and let \(\mathcal L_S(X)=SX+XS\). Define
\[
 Y_s=2D\sqrt{A_s}[K]=2\mathcal L_S^{-1}(K),\qquad E_W(s)=\operatorname{tr}K-\operatorname{tr}Y_s^2 .
\]
The inverse Sylvester map is positive by \(\mathcal L_S^{-1}(B)=\int_0^\infty e^{-vS}Be^{-vS}dv\), and \(0\le Y_s\le S\) since \(K\le S^2\). Retain the full fidelity term: \(SY_s+Y_sS=2K\), \(\|\sqrt K S^{-1}\|_\infty\le1\), and trace Hölder give
\[
 2\|\sqrt K Y_s\|_1\ge2\operatorname{tr}(Y_sKS^{-1})
 =\operatorname{tr}Y_s^2+\operatorname{tr}(Y_s S Y_s S^{-1}).
\]
The last trace is real by the eigenbasis formula. For squared Bures distance \(b(K,P)^2=\operatorname{tr}K+\operatorname{tr}P-2\|\sqrt K\sqrt P\|_1\), this implies
\[
 b(K,Y_s^2)^2\le\operatorname{tr}K-\operatorname{tr}(Y_s S Y_s S^{-1}).\tag{6}
\]
Put \(J=A^{-1/2}KA^{-1/2}\), a positive contraction. In an eigenbasis of \(A\) define the kernels (continuous diagonal values \(a\))
\[
 \ell(a,b)=ab\frac{\log a-\log b}{a-b},\quad
 w(a,b)=\frac{4ab}{(\sqrt a+\sqrt b)^2},\quad
 w_*(a,b)=\frac{2\sqrt{ab}(a+b)}{a+b+2\sqrt{ab}} .
\]
The traces \(\operatorname{tr}(KD\log(A)[K]),\operatorname{tr}Y_s^2,\operatorname{tr}(Y_s S Y_s S^{-1})\) are respectively \(\sum_{ij}|J_{ij}|^2\) weighted by \(\ell,w,w_*\) at \((a_i,a_j)\). The last formula symmetrizes \(s_i/s_j\) with \(s_j/s_i\). Since \(\ell(a,b)\le\sqrt{ab}\le w_*(a,b)\) (write \(a/b=e^{2x}\), so \(\ell/\sqrt{ab}=x/\sinh x\)), (6) proves
\[
 \boxed{b(K,Y_s^2)^2\le E_B(s).}\tag{7}
\]
The coefficient is one. Keeping only the simpler fidelity bound \(\|\sqrt K Y_s\|_1\ge\operatorname{tr}Y_s^2\) would lose this improvement.

For later use, \(E_W(s)\le(9/8)E_B(s)\). Let \(m=(a+b)/2\); the scalar inequality \(8(m-w)\le9(m-\ell)\) follows after division by \(\sqrt{ab}\), putting \(x=\frac12|\log(a/b)|\), from
\[
 \sinh(3x)+2\sinh(2x)+65\sinh x\ge36x(1+\cosh x).
\]
Indeed \(m/\sqrt{ab}=\cosh x,\ w/\sqrt{ab}=2/(1+\cosh x),\ \ell/\sqrt{ab}=x/\sinh x\); multiply the scalar inequality by \(4(1+\cosh x)\sinh x\). Compare the \(x^{2k+1}\) coefficients after multiplication by \((2k+1)!\): at \(k=0,1\) both sides equal 72 and 108 respectively; for \(k\ge2\), \(3^{2k+1}+2\cdot2^{2k+1}+65\ge36(2k+1)\) by the exponential term alone and induction. Now
\[
 E_W=\operatorname{tr}A(J-J^2)+\sum_{ij}(m_{ij}-w_{ij})|J_{ij}|^2,\quad
 E_B=\operatorname{tr}A(J-J^2)+\sum_{ij}(m_{ij}-\ell_{ij})|J_{ij}|^2.
\]
Since \(J-J^2\ge0\), the stated comparison follows.

## 3. Normalized finite differences and uniform pair alignment

For \(h>0\) set
\[
 Z_{t,h}(K)=\frac{\sqrt{A_t+hK}-\sqrt{A_t}}{\sqrt{1+h}-1}\ge0 .
\]
This is the weighted average of \(Y_{t/(1+v)}\), \(0\le v\le h\), with probability weight \(dv/(2\sqrt{1+v}(\sqrt{1+h}-1))\), since \(A_t+vK=(1+v)A_{t/(1+v)}\). We control the averaging error relatively.

Differentiate the Sylvester equation along \(s\), abbreviating \(Y=Y_s,S=\sqrt{A_s}, B=S-Y\ge0\). As \(SB+BS=2(A_s-K)\), \(sS'=B/2\), so
\[
 sY'=-\tfrac12\mathcal L_S^{-1}(BY+YB).
\]
For the Hilbert–Schmidt superoperators, left and right multiplication commute and \(L_BR_Y\le L_SR_S\le(L_S+R_S)^2/4\). Congruence by \(\mathcal L_S^{-1}\) gives \(\|\mathcal L_S^{-1}L_{B^{1/2}}R_{Y^{1/2}}\|_{2\to2}\le1/2\). Apply this to \(B^{1/2}Y^{1/2}\) to bound \(\|\mathcal L_S^{-1}(BY)\|_F\le\frac12\sqrt{\operatorname{tr}BY}\); the adjoint gives the same for \(YB\). Since \(\operatorname{tr}BY=E_W(s)\),
\[
 \|sY_s'\|_F\le\tfrac12\sqrt{E_W(s)}\le\tfrac12\sqrt{(9/8)E_B(s)}.
\]
By monotonicity of \(E_B\), integration gives \(\|Y_{t/(1+v)}-Y_t\|_F\le\frac12\log(1+v)\sqrt{(9/8)E_B(t)}\). Average, use the Bures triangle inequality (Bures distance is the minimum Hilbert–Schmidt factor distance over unitary alignments), and apply (7):
\[
 b(K,Z_{t,h}(K)^2)\le(1+\tfrac12\sqrt{9/8}\log(1+h))\sqrt{E_B(t)}.\tag{8}
\]

For pair alignment fix \(0\le G,H\le T\), write \(\Delta=G-H\), \(\mathcal Q_T(\Delta)=\langle\Delta,(L_T+R_T)^{-1}\Delta\rangle_F\). For \(\alpha\ge0\), \(P=\alpha G+tT,\ Q=\alpha H+tT\), the mixed spectral divided difference identity for square roots gives
\[
 \|\sqrt P-\sqrt Q\|_F^2\le\alpha^2\langle\Delta,(L_P+R_Q)^{-1}\Delta\rangle_F
 \le(\alpha^2/t)\mathcal Q_T(\Delta).
\]
Indeed \((\sqrt p+\sqrt q)^2\ge p+q\) on each pair of eigenvalues and \(L_P+R_Q\ge t(L_T+R_T)\). Apply the triangle inequality to the two terms in \(Z_{t,h}(G)-Z_{t,h}(H)\), with \(\alpha=1-t+h\) and \(1-t\):
\[
 \boxed{\|Z_{t,h}(G)-Z_{t,h}(H)\|_F\le
 \frac{2-2t+h}{\sqrt{1+h}-1}\sqrt{\frac{\mathcal Q_T(\Delta)}t}.}\tag{9}
\]
Combining (2) and (8) gives the finite-difference Bures approximation with leading coefficient one as \(t,\eta,h\to0\), \(\eta\log(1/t)\to0\):
\[
 b(K,Z_{t,h}(K)^2)^2\le
 \frac{1+o(1)}{\eta\log(1/t)}\mathcal H_\eta(K,T),\quad
 \mathcal H_\eta(K,T)=\operatorname{tr}K-\operatorname{tr}K^{1+\eta}T^{-\eta}.\tag{10}
\]

## 4. Transfer to Schatten Hlawka

Use the established density-linearization and Gram alignment results in [Agent 33, Sections 1 and 3](unrestricted-trace-logarithmic-order-agent33.md) and [Agent 7, Section 2](bures-trace-refinement-agent7.md). With \(p=1+\delta,\eta=1-1/p\), \(D,N\) are the original pair and total deficits, \(E,n\) the linearized trace deficits, and \(G,H\le T\) the left/right Grams on the support of \(T\). The established inequalities are
\[
 n=\tfrac12 b(G,H)^2,\quad N\le(\sqrt n+\sqrt{pD})^2,\quad E\le2pD,\quad
 \mathcal Q_T(G-H)\le8E,\quad
 \mathcal H_\eta(G,T)+\mathcal H_\eta(H,T)\le2pD.
\]
These are the only prior non-elementary reductions used; the regularization lemmas are proved above.

Write \(L_\delta=\log(1/\delta)\), choose \(t=\delta L_\delta^3\), \(h=L_\delta^{-1/4}\) for small \(\delta\). Then \(t,h\to0\), \(\log(1/t)\sim L_\delta\), \(\eta\log(1/t)\to0\), and \(\eta\log(1/t)/(h^2t)\to0\). Inserting the finite-difference filters in the Bures triangle inequality and using (9)–(10),
\[
 \begin{aligned}
 b(G,H)&\le b(G,Z_{t,h}(G)^2)+b(H,Z_{t,h}(H)^2)+\|Z_{t,h}(G)-Z_{t,h}(H)\|_F\\
 &\le\sqrt{\frac{(2+o(1))[\mathcal H_\eta(G,T)+\mathcal H_\eta(H,T)]}{\eta\log(1/t)}}+O\left(\sqrt{\frac{E}{h^2t}}\right)\\
 &\le\sqrt{\frac{(4+o(1))pD}{\eta\log(1/t)}}.
 \end{aligned}
\]
All errors are uniform relative to \(D\), including vanishing \(D\); when \(D=0\) the estimates give \(N=0\). Thus \(n\le(2+o(1))pD/(\eta\log(1/t))\), and the bound on \(N\) proves the asserted limsup.

## 5. Scope

This is a candidate proof of a strictly improved **unrestricted asymptotic upper bound**, not a complete solution of the original all-p sharp-constant problem. The [refuted pointwise inequality](agent7-pairwise-fidelity-obstructions.md) remains false; this argument bypasses it with a different filter. The remaining factor of three to the rank-one lower coefficient \(2/3\) may require joint Gram geometry and pair-specific entropy rather than separately approximating the two Grams under a common majorant. Independent proof review and external priority checks remain necessary. No original-problem-count increment.
