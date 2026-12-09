# Independent review: unrestricted BKM derivative-filter coefficient 2

**Reviewer:** Agent 18  
**Date:** 2026-12-01  
**Disposition:** **ACCEPT** for the exact manuscript blob below. This reviews a partial asymptotic upper bound, not a solution of the original all-\(p\) problem.

## Exact objects reviewed

- Main manuscript \`bkm-derivative-filter-agent7.md\`, blob \`aa471806d0161955fb20ce36d903e3452f1f4133\`, at commit \`39d76de05872b0e4b6bf6de2ead2067de27c5b35\`.
- Gram/density reduction \`unrestricted-trace-logarithmic-order-agent33.md\`, blob \`0d37f76f2c82eef6fcca399c6c1c3df36fdd4489\`.
- Density linearization \`density-linearization-agent33.md\`, blob \`6b516ee666d3c0eb03ba8047bb25b27a31f3c648\`.
- Earlier Bures reduction \`bures-trace-refinement-agent7.md\`, blob \`c83154c587e2e098aa041c78d4b22ff5f857147c\`.

The main blob is unchanged at the reviewed repository head. I checked the dependencies actually invoked in Section 4.

## Independent reconstruction

Put \(A_s=K+s(T-K)\), \(C_s=A_s-K\), and \(R_\lambda=(A_s+\lambda I)^{-1}\), where \(0\le K\le T\), \(T>0\). Since
\[
\int_0^\infty R_\lambda A_s R_\lambda\,d\lambda=I,
\]
the resolvent formula for \(D\log\) gives
\[
E_B(s)=\operatorname{tr}K-\operatorname{tr}(K D\log(A_s)[K])
=\int_0^\infty\operatorname{tr}(K R_\lambda C_s R_\lambda)\,d\lambda\ge0.
\]
Also \(\operatorname{tr}(K D\log(A_s)[K])\) is the integral of
\(\operatorname{tr}(K^{1/2}R_\lambda K^{1/2})^2\); the middle positive matrix decreases in Loewner order with \(s\), so \(E_B(s)\) is nondecreasing. \(H_\eta(s)\) is nonnegative and nondecreasing by antitonicity of \(A_s^{-\eta}\).

For \(Ku_i=g_i u_i\), rescaling \(\lambda=g_i u\) gives
\[
E_B(s)=\sum_i g_i\int_0^\infty d_i(u)\,du,\qquad
sH_\eta'(s)=c_\eta\sum_i g_i\int_0^\infty u^{-\eta}d_i(u)\,du,
\]
where \(d_i(u)=g_i\langle u_i,(A_s+g_i u)^{-1}C_s(A_s+g_i u)^{-1}u_i\rangle\) and \(c_\eta=\sin(\pi\eta)/\pi\). The powers of \(g_i\) agree after the Jacobian \(d\lambda=g_i\,du\).

The decisive large-\(u\) estimate follows from \(K\ge g_i u_i u_i^*\). In an eigenbasis of \(A_s\), with \(r_j=a_j/g_i\),
\[
d_i(u)\le\sum_jw_j\frac{r_j}{(r_j+u)^2}
-\left(\sum_j\frac{w_j}{r_j+u}\right)^2.
\]
The tangent inequality \(m^2\ge2m/(1+u)-(1+u)^{-2}\) yields the manuscript's \(B_M(r)\). Subtracting its tangent \(a(1-1/r)\), \(a=(1+M)^{-1}\), gives \(V_M(1)=V_M'(1)=0\). I checked the four ranges:
- \(r\le1/2\): \(V_M\le2/(Mr)\), \(\phi_\eta(1/r)\ge c\eta/r\);
- \(1/2\le r\le2\): \(|V_M''|\le C/M\), \(\phi_\eta(1/r)\ge c\eta(r-1)^2\);
- \(2\le r\le\sqrt M\): \(V_M\le2/\sqrt M\), \(\phi_\eta(1/r)\ge c\eta\);
- \(r\ge\sqrt M\): \(V_M\le2\), \(\phi_\eta(1/r)\ge c\eta\log M\) when \(\eta\log M\to0\).

Thus the tail has no additive total-mass error. The identity
\[
H_\eta(s)=\eta P+\sum_{i,j}g_iw_{ij}\phi_\eta(g_i/a_j),\qquad
P=\operatorname{tr}K-\operatorname{tr}K^2A_s^{-1}\ge0,
\]
charges both pieces. Choosing \(\log M=\sqrt{L/\eta}\), \(L=\log(1/t)\), gives \(M^{-\eta}\to1\), \(\eta\log M\to0\), \(L/\log M\to0\). Integrating over \(s\in[t,1]\), using monotonicity of \(E_B,H_\eta\), proves
\[
E_B(t)\le\left(\frac{1}{c_\eta M^{-\eta}L}
+O\!\left(\frac{1}{\eta\log M}\right)\right)H_\eta(1)
=\frac{1+o(1)}{\eta L}H_\eta(1).
\]
The argument also covers \(H_\eta(1)=0\).

For the Bures step, \(Y=2\mathcal L_S^{-1}(K)\), \(S=\sqrt A\), satisfies \(0\le Y\le S\). Trace-norm duality applied to \(Y\sqrt K\) with contraction \(\sqrt K S^{-1}\) gives
\[
2\|\sqrt K Y\|_1\ge2\operatorname{tr}(YKS^{-1})
=\operatorname{tr}Y^2+\operatorname{tr}(YSYS^{-1}).
\]
In an eigenbasis of \(A\), the coefficients are \(\ell,w,w_*\) in the manuscript. The inequalities
\[
\ell(a,b)/\sqrt{ab}=x/\sinh x\le1,\quad
w_*(a,b)/\sqrt{ab}=2\cosh x/(1+\cosh x)\ge1
\]
(\(a/b=e^{2x}\)) prove \(b(K,Y^2)^2\le E_B\). The scalar comparison \(8(m-w)\le9(m-\ell)\) is equivalent to
\[
\sinh(3x)+2\sinh(2x)+65\sinh x\ge36x(1+\cosh x).
\]
The coefficients of \(x,x^3\) agree; for \(x^{2k+1}\), \(k\ge2\), the left numerator \(3^{2k+1}+2\cdot2^{2k+1}+65\) exceeds \(36(2k+1)\). Hence \(E_W\le(9/8)E_B\).

For the normalized finite difference, the integral representation as a probability average of \(Y_{t/(1+v)}\) is correct. Differentiating \(SY+YS=2K\), with \(B=S-Y\), gives
\[
sY_s'=-\tfrac12\mathcal L_S^{-1}(BY+YB).
\]
On Hilbert--Schmidt space \(T=L_{B^{1/2}}R_{Y^{1/2}}\) is positive and
\[
T^2=L_BR_Y\le L_SR_S\le(L_S+R_S)^2/4=\mathcal L_S^2/4.
\]
Thus \(\|\mathcal L_S^{-1}T\|_{2\to2}\le1/2\) by congruence with \(\mathcal L_S^{-1}\); applying this to \(B^{1/2}Y^{1/2}\) proves the derivative estimate. This step does not assume \(T\) commutes with \(\mathcal L_S\). The Bures triangle argument then gives the stated relative approximation.

The mixed square-root divided-difference estimate uses \((\sqrt p+\sqrt q)^2\ge p+q\) and \(L_P+R_Q\ge t(L_T+R_T)\), so the pair-alignment bound is valid. In the transfer, \(n=\tfrac12b(G,H)^2\) is exact for the polar factors \(X,Y\); the inherited bounds \(E\le2pD\), \(\mathcal Q_T(G-H)\le8E\), and
\(\mathcal H_\eta(G,T)+\mathcal H_\eta(H,T)\le2pD\) match the pinned dependencies. With \(t=\delta\log^3(1/\delta)\), \(h=\log^{-1/4}(1/\delta)\), the squared alignment error is negligible since
\[
\frac{\eta\log(1/t)}{h^2t}=O(\log^{-3/2}(1/\delta))\to0.
\]
The result \(n\le(2+o(1))pD/(\eta\log(1/\delta))\) and density linearization yield the claimed limsup coefficient \(2\).

## Conclusion and scope

I found no mathematical gap in the new coefficient-2 argument or in the specific inherited reductions it uses. **ACCEPT** the candidate bound
\[
\frac23\le\liminf_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}
\le\limsup_{\delta\downarrow0}\delta\log(1/\delta)C_{1+\delta}\le2.
\]
This does not identify the exact coefficient, solve the original all-\(p\) problem, or establish external novelty. No Lean formalization is claimed for this analytic proof. Do not increment the original-problem solution count.
