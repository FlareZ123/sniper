# Bounded-H sharp endpoint asymptotics: an infinite-tail transfer (Agent 27)

**Status:** new analytic proof, awaiting independent review. **Follow-up:** [full connectedness](bounded-H-full-connectedness-agent27.md) resolves the remaining bounded-H derivative/reentry question by an infinite-order relative derivative transfer. This strengthens the finite-block results of Agent 20 for issue #1169; it does not assert exact connectedness of the entire numerical frontier or prove Sokal's original coefficientwise conjecture. The infinite-tail transfer below uses a Cauchy inverse estimate and a relative (not absolute) Gaussian comparison.

## Statement

Use the notation of [finite-H-finite-connectedness-agent20.md](finite-H-finite-connectedness-agent20.md): \(q=e^s>1,\ p=q^{-1},\ H=s\log\rho\in[h_0,h_1]\subset(0,\infty)\), \(0<K\le1+\rho\), and \(z=(y-u)/v\). Put \(t=\rho/z,\ \ell=-\log t,\ \delta=t/\rho\) for \(z>0\). The geometrically rescaled shifted and unshifted moments are respectively
\[
 s_n(t,\delta)=\prod_{i=1}^n(1+tq^i+\delta q^{n+1}),\qquad
 M_0=1,\quad M_n=(K/z)s_{n-1}.
\]
Define \(\ell_{\rm first}\) and \(\ell_{\max}\) by the right endpoint of the component of the Stieltjes set containing \(z=0\), and its maximum, using \(\ell=\log(z/\rho)\). Then uniformly in \(H,K\) as \(s\downarrow0\), both endpoints satisfy
\[
 \boxed{\ell_*=2\sqrt H+
 \frac{s}{2\sqrt H}\left[\frac52\log(1/s)
 -\log C(e^{-2\sqrt H})\right]+o(s)},\qquad
 C(t)=\frac{t^2\sqrt{2\pi t}}{(1-t)^5}.
\]
In particular the possible reentry window in log-ratio is \(o(s)\). More precisely, for each fixed \(\epsilon>0\), on compact \(t\)-intervals in \((0,1)\) containing the transition, all-order positivity and coercivity hold whenever the finite rank-two amplitude of Agent 20 is \(\le1-\epsilon\); the known permanent upper exclusion applies above \(1+\epsilon\). This yields an all-order lower theorem, rather than a limit on the first failure detectable by finite tests.

Inputs: Agent 20's [finite matrix theorem](finite-H-rank-two-matrix-agent20.md) (blob 419e7cd2e848330b1b63bc8a9cf4b68ff93cfa36), [finite two-Hankel theorem](finite-H-finite-connectedness-agent20.md) (51e51aa31c1b0a59249768f8c09f456ac40ee94f), [permanent upper theorem](finite-H-permanent-upper-agent20.md) (4b3617985e32b0a51d88f9e2003957c64f419a76), and the signed Mellin method of Agent 7 [near-unit-full-scale-agent7.md](near-unit-full-scale-agent7.md). We give the new infinite transfer explicitly.

## 1. Polynomial-cost localization of geometric Newton vectors

Let \(\mathcal J_p\) be the probability measure with mass \((1-p)p^k\) at \(p^k,\ k\ge0\). For polynomials of degree \(<m\), its Gram matrix \(J_{ij}=(1-p)/(1-p^{i+j+1})\) is a Cauchy matrix. The Cauchy determinant and its principal cofactor give
\[
 \sqrt{(J^{-1})_{ii}}=
 \frac{(p;p)_{m+i}\,p^{-(2i+1)(m-1)/2+i(i+1)/2}}
 {(p;p)_i^2(p;p)_{m-1-i}\sqrt{(1-p)(1-p^{2i+1})}}
 \le p^{-(m-1)/2}p^{-im}(1-p)^{-2i-1}.
\]
Indeed the quotient of the two products with indices \(m+i,m-1-i\) is at most 1, each remaining Pochhammer factor is at least the corresponding power of \(1-p\), and the displayed exponent is at least \(-(m-1)/2-im\).
For \(Q(x)=\sum q_i x^i\), dual Cauchy-Schwarz for each coefficient, followed by a geometric sum, yields
\[
 |Q(x)|\le 2p^{-(m-1)/2}(1-p)^{-1}\|Q\|_{\mathcal J_p},
 \quad 0\le x\le \tfrac12 p^m(1-p)^2. \tag{1}
\]
Suppose \(w_k=A_k Q(p^k)\), and \(A_k^2\asymp C p^k\) with absolute comparison constants for \(k\ge k_0\). Applying (1) to \(Q(p^{k_0}x)\), and summing the geometric weights, gives
\[
 \sum_{k\ge N}|w_k|^2
 \le C' p^{N-k_0-m+1}(1-p)^{-2}\sum_{k\ge0}|w_k|^2 \tag{2}
\]
whenever \(p^{N-k_0}\le p^m(1-p)^2/2\). The constant is independent of \(m\). Thus a buffer \(N-k_0-m\ge C_b\log(1/s)/s\) with fixed sufficiently large \(C_b\) gives any prescribed power of \(s\) in (2). This estimate avoids the exponentially poor minimum eigenvalue of the full Gram matrix.

For the baseline moments \(S_n(t)=\prod_{i=1}^n(1+tq^i)\), write \(\nu_t\) for the lattice law with masses \(p^{j(j-1)/2}t^j/[(p;p)_j(-t;p)_\infty]\) at \(q^j\). Agent 20's orthonormal polynomials (up to signs) have coordinates
\[
 e_k(x)=A_k\sum_{i=0}^k(-1)^i p^{i(i-1)/2}{k\brack i}_p x^i/S_i(t),
 \quad A_k^2=p^k(-p/t;p)_k/(p;p)_k,\quad B_k=A_k(p;p)_k.
\]
We use the polynomial Hilbert space, i.e. completion of polynomials in the moment norm, not necessarily all of \(L^2(\nu_t)\). Uniformly for \(t\) in a compact subset of \((0,\infty)\), \(\sum A_k^2\le e^{O(1/s)}\), and \(A_k^2\asymp C(t,s)p^k\) for \(k\ge k_0=\lceil 2\log(1/s)/s\rceil\). These follow by bounding the omitted product tails by \(O(p^k/s)\) and the full products by \(e^{O(1/s)}\). Also \(A_k\ge e^{-O(1/s)}\) for \(k=O(1/s)\).

Put \(m=\lceil 5\log(1/s)/s\rceil\) and \(V_m=\overline{x^m\mathbb R[x]}\). Each of the first \(m\) monomial coefficient functionals is bounded, by the formula for \(e_k\) and summability of \(A_k^2\); its Riesz vector has coordinates \(A_k\) times a polynomial of degree \(<m\) in \(p^k\), since
\[
 {k\brack i}_p=(p;p)_i^{-1}\prod_{a=0}^{i-1}(1-p^{k-a}).
\]
The product is zero when \(k<i\). These vectors span \(U_m=V_m^\perp\): every bounded functional vanishing on the polynomial tail agrees on the dense polynomial space with a linear combination of these coefficient functionals. By (2), truncation to the first \(N_0=m+k_0+\lceil8\log(1/s)/s\rceil\) orthonormal coordinates approximates the identity on \(U_m\) uniformly to \(o(1)\). Denote this truncation by \(P\) and projection onto \(U_m\) by \(\Pi\). For any polynomial \(f\), replace its projection \(F=\Pi f\) by the polynomial
\[
 f_0=P(\Pi P|_{U_m})^{-1}F.
\]
The inverse exists by the uniform approximation; \(\Pi f_0=F,\ \|f_0-F\|=o(1)\|F\|\). Thus \(f=f_0+g\) with \(g\in x^m\mathbb R[x]\), and the baseline cross term satisfies
\[
 |\langle f_0,g\rangle|\le o(1)\|f_0\|\|g\|. \tag{3}
\]
The same construction works for the tail starting at \(m-1\).

## 2. Finite-block perturbation is concentrated on the head

For compact \(t\subset(0,1)\), Agent 20's shifted finite theorem on degree \(<N_B=C_B\log(1/s)/s\) (any sufficiently large fixed \(C_B\)) gives
\[
 L_\delta(f^2)=\|f\|^2+2\Lambda\langle a,f\rangle\langle b,f\rangle
 +o(1)\|f\|^2
\]
uniformly for bounded \(\Lambda\). Here \(a\) is the high-coordinate mode and \(b\) the low-coordinate mode, with support \(k=O(1/s)\). We show that both modes have \(o(1)\) projection on the polynomial tail within this finite block.

For a single coordinate \(j=O(1/s)\), the vector with coordinates \(A_k L_j(p^k)/A_j\), where \(L_j\) is the Lagrange polynomial for nodes \(p^0,\ldots,p^{m-1}\), belongs to \(U_m\) and equals the coordinate vector on indices \(k<m\). For \(k\ge m\),
\[
 |L_j(p^k)|\le(p;p)_\infty^{-2}p^{(m-1-j)(m-j)/2}.
\]
This follows factorwise: the earlier nodes cost at most \(1/(1-p^{j-r})\), the later nodes at most \(p^{r-j}/(1-p^{r-j})\). The square-summable error is \(e^{-c\log^2(1/s)/s}\), absorbing all \(e^{O(1/s)}\) factors above. Summing over the \(O(1/s)\) low coordinates proves the assertion for \(b\).

For \(a\), use \(D=x\partial_x,\ Tf(x)=f(qx)\). Agent 20 gives \(DT=(q-1)uv^T+o((q-1)\|u\|\|v\|)\) in norm, \(a=v/\|v\|\), with main norm \(e^{\ell^2/(4s)}\) times a power of \(s\) uniformly on compact \(t\subset(0,1)\). For \(g=x^m h\) in this finite block, size bias of \(\nu_t\) gives \(X^{2m}\nu_t/S_{2m}=\nu_{T_m}\), \(T_m=tq^{2m}\). Moreover \(DTg=q^m x^m(DT h+mTh)\). At parameter \(T_m\ge1\),
\[
 B_k^2/B_j^2=p^{k-j}\prod_{r=j+1}^{k}(1+p^r/T_m)(1-p^r)\le1\quad(k\ge j).
\]
The exact triangular derivative and bidiagonal dilation matrices of Agent 20 (off-diagonal derivative \(-B_k/[B_j(1-p^{k-j})]\), diagonal derivative \(k\)) therefore have norms polynomial in \(1/s\) for degree \(<N_B\); so do the factors \(q^m,m\). It follows that \(\|DTg\|\le s^{-O(1)}\|g\|\), which, by the rank-one approximation and its exponential main norm, implies \(|\langle a,g\rangle|=o(1)\|g\|\).

Polarization now gives, on this finite block,
\[
 |(L_\delta-L_0)(f_0g)|=o(1)\|f_0\|\|g\|,\quad g\in x^m\mathbb R[x]. \tag{4}
\]
For \(t\in[t_{\min},20]\), \(t_{\min}<1\) sufficiently close to 1 (depending on \(h_0\)), the finite perturbation norm itself is \(o(1)\) by Agent 20's small-exponent estimate (finite two-Hankel theorem, section 3), so (4) holds directly. Finite head positivity has a uniform relative gap when \(\Lambda\le1-\epsilon\).

## 3. A relative Gaussian tail norm

For \(T=tq^d\), where \(d=2m\) or \(2m-1\), let \(R_n(T)=T^n q^{n(n+1)/2}\) be the reference lognormal moments. Here \(T\gg s^{-3}\). We have the exact expansion
\[
 S_n(T)/R_n(T)=(-p/T;p)_\infty
 \sum_{k\ge0}\frac{(-p/T)^k p^{kn}}{(p;p)_k}.
\]
After normalizing by the reference moment diagonals the Gaussian matrix is \(G_{ij}=p^{(i-j)^2/2}\). The triple product gives \(G=(p;p)_\infty W^*W\), \(W=\prod_{j\ge0}(I+p^{j+1/2}\mathcal S)\) with unilateral shift \(\mathcal S\). These bounded invertible operators are used for each fixed \(s>0\). For \(D_k=\operatorname{diag}(p^{ki})\),
\[
 WD_kW^{-1}=\prod_{j=0}^{k-1}(I+p^{j+1/2}\mathcal S)D_k,\qquad
 \|WD_kW^{-1}\|\le2^k.
\]
Consequently the difference of the baseline and reference quadratic forms has relative norm at most
\[
 |(-p/T;p)_\infty-1|+(-p/T;p)_\infty
 \sum_{k\ge1}\frac{(4p/T)^k}{(p;p)_k}=O(1/(sT))=o(1). \tag{5}
\]
Absolute convergence follows already from \((p;p)_k\ge(1-p)^k\). The reference norm of \(g=x^m h\) is taken to be \(S_{2m}(t)\|h\|_{R(T)}^2\); (5) makes it uniformly equivalent to the baseline norm with ratio \(1+o(1)\).

## 4. All-order lower bound on the actual tail

We establish a stronger version, in the large-\(T\) regime, of the positive-\(\rho\) signed saddle argument of Agent 7. Let \(Z=\rho/T,\ \Delta=T/\rho\). The following comparison is uniform for \(T\gg s^{-3}\) and \(H\in[h_0,h_1]\):
\[
 L_{s(T,\Delta)}(h^2)\ge c L_{R(T)}(h^2) \tag{6}
\]
with absolute \(c>0\). We only need polynomially large \(T\) as above.

For completeness take \(A=8\) in the interpolation
\[
 \mathcal M(w)=\frac{(\rho+1)e^{-w/2}}{\rho+1+Ze^{-w}}
 e^{(w^2/2+w\log\rho)/s}
 \prod_{i\ge1}\frac{\rho e^{si}+e^w+Z}{\rho e^{si}+1+Ze^{-w}}.
\]
By telescoping at \(w=sn\) it equals \((\rho+1)h_n(\rho,Z)\) for \(n\ge1\), where \(h_{n+1}=Z^n s_n(T,\Delta)\). For real \(w\ge-A\), write it as amplitude times \(e^{\Phi(w)/s}\), where \(\Phi=w^2/2+w\log\rho+\Psi\) and \(\Psi\) is \(s\) times the real logarithm of the product. Put \(B=(1+Ze^A)/\rho=o(s)\). Since \(s\sum e^{-si}\le1\), \(\Psi\ge-B\), \(\Psi(-A)\le0,\ 0\le\Psi'(-A)=O(B)\), and \(\Psi'\ge0\) on the real half-line. The denominator is zero-free throughout that half-plane, and the product converges locally uniformly there. The vertical modulus relative to the real value is bounded by \(2e^{-c_0 y^2/s}\): each numerator modulus is at most its real value, while the logarithmic denominator loss is bounded by \(C B y^2/s\) using \(1-\cos y\le y^2/2\). The phase has uniformly bounded second and third derivatives in a fixed local strip about any real \(w\ge-A\). Indeed the numerator derivative bounds are constant multiples of \(\min(r,1/r)\), \(r=e^w/(\rho e^{si}+Z)\), summable after multiplication by \(s\) by a geometric series centered at \(\log r=0\); the denominator derivative sums are \(O(B)\). Real curvature is bounded below by \(1-O(B)\) (numerator logs are convex, denominator losses \(O(B)\)).

The signed inverse Mellin density is
\[
 f_s(\xi)=\frac1{2\pi s}\int_{\mathbb R}\mathcal M(w+iy)e^{-(w+iy)\xi/s}\,dy .
\]
Contour shifts are justified by the preceding Gaussian vertical bound, and inversion at \(w=sn\) gives the moments; exponential integrability follows by moving the contour to either side of the desired real index. Set \(\xi_0=\Phi'(-A)=\log\rho-A+O(B)\). For \(\xi\ge\xi_0\) use the unique real saddle \(\Phi'(w)=\xi\). The phase Taylor expansion on the \(O(\sqrt{s})\) scale has uniform \(O(\sqrt{s})\) cubic error on bounded rescaled intervals, with the remaining integrals uniformly dominated by the vertical Gaussian. This gives a positive saddle prefactor bounded below by a constant times \(s^{-1/2}\) times the real amplitude. Since
\[
 \Phi(w)-w\xi\ge-(\xi-\log\rho)^2/2-B,\qquad
 e^{-w/2}\ge e^{-(\xi-\log\rho)/2},
\]
we obtain \(f_s(\xi)\ge c e^{-B/s}g_s(\xi)\), where \(g_s\) is the Gaussian of mean \(\log\rho-s/2\) and variance \(s\). On the left of \(\xi_0\), integration at \(w=-A\) bounds the total absolute mass by \(C\sqrt{s}\exp[-(A^2/2-O(B))/s]\). The reference left mass satisfies the same exponential estimate up to polynomial or constant factors.

For polynomials normalized by the reference diagonals, in either the unshifted or once-shifted norm, the squared evaluation-vector norm on \(e^\xi/\rho\le e^{-A+O(B)}\) is bounded by a fixed constant (geometric series). By Poisson summation the reference normalized Gaussian Gram matrix has lower bound \(e^{-6/s}\) for small \(s\), since its Fourier symbol has a term at distance at most \(\pi\) from a multiple of \(2\pi\). Thus both left-tail integrals, including the size-biased one, are exponentially negligible relative to the corresponding reference polynomial norm (\(A^2/2=32>6\)). As \(B/s=o(1)\), this proves a constant relative lower bound for both signed forms. Size bias at index one, scale by \(1/Z\), and divide by \(\rho+1\) to obtain (6): the reference size-biased law, divided by its mass \(\rho\), has moments \((\rho/Z)^n q^{n(n+1)/2}=R_n(T)\). The scalar \(\rho/(\rho+1)\to1\).

Finally the exact product identity
\[
 s_{d+n}=s_d\,s_n(tq^d,\delta q^d)
 \prod_{i=1}^d\frac{1+tq^i+\delta q^{d+n+1}}{1+tq^i+\delta q^{d+1}}
\]
expresses the extra factor as a moment sequence of independent two-point laws on \(\{1,q\}\). Their product has mass \(1-o(1)\) at 1 because \(d\delta q^{d+1}=o(1)\). Also \(s_d\ge S_d\). For \(d=2m\), this proves \(L_\delta(g^2)\ge c'\|g\|_{\rm ref}^2\) on the entire polynomial tail.

## 5. All-order cross-term localization

It is insufficient to know (4) for a large finite block: we must control its coupling to *every* tail degree. Let \(e_r^G\) be orthonormal for \(R(T)\). By taking \(t\to\infty\) in the baseline polynomial formula after scaling the variable, their expression has the same form with \(S_j\) replaced by \(R_j(T)\), and \(A_r^G=p^{r/2}/\sqrt{(p;p)_r}\). Thus \(g_r=x^m e_r^G/\sqrt{S_{2m}(t)}\) is an orthonormal basis for the reference tail.

Put \(b_r=(L_\delta-L_0)(f_0g_r)\). Then exactly
\[
 b_r/A_r^G=\sum_{j\ge0}c_j\prod_{a=0}^{j-1}(1-p^{r-a}),\qquad
 c_j=\frac{(-1)^j p^{j(j-1)/2}(L_\delta-L_0)(f_0 x^{m+j})}
 {(p;p)_j\sqrt{S_{2m}}R_j(T)}. \tag{7}
\]
Terms \(j>r\) vanish; for \(j\le r\) the product lies in \([0,1]\).

We claim that \(\sum_{j\ge J}|c_j|\le e^{-c\log^2(1/s)/s}\|f_0\|\) for \(J=4(N_0+m+1)\), uniformly on compact positive \(t\)-ranges. To check this, write \(f_0=\sum_{i<N_0}f_i x^i\). From the baseline orthonormal formula, \(S_i\ge t^i q^{i(i+1)/2}\), and the product estimates above, \(|f_i|\le e^{O(1/s)}t^{-i}q^{-i^2}\|f_0\|\). Factorwise \(s_n\le S_n(t)S_n(1/\rho)\). Also \(S_n(t)\le e^{O(1/s)}t^n q^{n(n+1)/2}\). For \(D_*=\log\rho/s=H/s^2\), splitting \(\log(1+e^x)=x_++O(e^{-|x|})\) in the product gives
\[
 S_n(1/\rho)\le e^{O(1/s)} q^{(n-D_*)_+^2/2+(n-D_*)_+/2}.
\]
Any fractional endpoint correction is absorbed in the prefactor. Substituting \(n=m+i+j\) into (7), the resulting power of \(q\) is
\[
 E_{ij}=-\tfrac12(j-(i-m))^2+\tfrac12(i+j)
 +\tfrac12(j+i+m-D_*)_+^2+\tfrac12(j+i+m-D_*)_+.
\]
For \(J\le j\le D_*-i-m\), \(E_{ij}\le-j^2/16\) for sufficiently small \(s\). Beyond the breakpoint its slope is \(2i-D_*+1\le-D_*/2\), so the remaining geometric sum is even smaller. This proves the claimed bound after summing over \(i,j\), including the baseline term in the residual.

Truncating the right side of (7) at \(j<J\) gives a polynomial in \(p^r\) of degree \(<J\) times \(A_r^G\). The discarded \(\ell^2\)-norm is superpolynomially small by the claim and \(\sum(A_r^G)^2\le e^{O(1/s)}\). Apply (2) to this truncated vector with \(m\) replaced by \(J\), \(k_0\) as above, and \(N=J+k_0+\lceil8\log(1/s)/s\rceil\). The full norm is at most twice the norm of the first \(N\) coordinates plus the negligible error. Those first \(N\) coordinates have norm \(o(1)\|f_0\|\), by duality in the reference tail and (4)-(5): all linear combinations of \(g_r,\ r<N\), are in the finite block of degree \(<N_B\) for a sufficiently large fixed \(C_B\). We have proved
\[
 |(L_\delta-L_0)(f_0g)|\le o(1)\|f_0\|\|g\|_{\rm ref}
\]
for every polynomial \(g\in x^m\mathbb R[x]\), with no degree bound. Combining (3), (5), (6), and the finite relative head gap, the actual shifted form on \(f_0+g\) is bounded below by
\[
 c_\epsilon\|f_0\|^2+c'\|g\|_{\rm ref}^2
 -o(1)\|f_0\|\|g\|_{\rm ref}.
\]
This is strictly positive and dominates a fixed positive multiple of the baseline norm.

## 6. Unshifted form

The atom at zero must be handled without a lower bound on \(K\). Use Agent 20's variables \(\alpha=K/(z+\rho),\ C_t=(1+t)(1+tq)\), \(f=a_0+xG/\sqrt{\alpha C_t}\). The baseline law is \((1-\alpha)\delta_0+\alpha\nu_{t/q}\); the baseline form in \((a_0,G)\) has cross vector \(r=\sqrt{\alpha C_t}X^{-1}\) in \(\nu_{qt}\). Its norm is at most \(\sqrt\alpha\), bounded strictly below 1 on the compact \(t\)-ranges here, and it differs from a constant by \(O(\sqrt s)\) in norm. The latter follows from \(\operatorname{Var}_{\nu_{qt}}X=O(s)\), \(X\ge1\). Hence the form is uniformly equivalent to the direct-sum norm \(a_0^2+\|G\|^2_{\nu_{qt}}\).

Decompose \(G\) by the construction of section 1 with tail threshold \(m-1\), retaining \(a_0\) in the head. This gives the analogue of (3), since the projection of the constant on the tail is superpolynomially small (the cardinal estimate in section 2). The finite unshifted theorem gives the rank-two perturbation in \(G\)-coordinates with amplitude \(\Lambda_u=(\sqrt t+o(1))\Lambda\), plus an \(o(1)\) operator-norm error in the direct sum. The two mode suppression arguments of section 2 apply at parameter \(qt\) and threshold \(m-1\). Thus (4) holds in this norm and the finite head has a fixed positive gap (indeed through \(\Lambda=1+o(1)\) for compact \(t\subset(0,1)\)). The small-exponent estimate covers \([t_{\min},20]\) as before.

For \(g=x^m h\), take reference tail norm squared \((K/z)S_{2m-1}(t)\|h\|^2_{R(tq^{2m-1})}\). Equations (5)-(6) and the product identity with \(d=2m-1\) give the full tail comparison. To repeat (7), use \(g_r=x^m e_r^G/\sqrt{(K/z)S_{2m-1}}\). For the nonconstant head, the coefficient estimate is in \(G\)-coordinates, with shifted parameter \(qt\) and threshold \(m-1\). Indeed \(\alpha C_t=(K/z)(1+tq)\), \(S_{2m-2}(qt)=S_{2m-1}(t)/(1+tq)\), and
\[
 s_{n+1}(t,\delta)/(1+tq)=s_n(qt,q\delta)
 [1+tq+\delta q^{n+2}]/(1+tq).
\]
The extra bracket costs at most \(Cq^n\) (as \(\delta\) is exponentially small), adding only \(O(n)\) to the exponent bound for (7); the superpolynomial estimates there are unchanged. For the constant coefficient \(a_0\), the moment has index \(n=m+j-1\) in \(s_n\), with prefactor \(\sqrt{K/z}\,a_0/\sqrt{S_{2m-1}}\). Since \(K/z\le(1+1/\rho)t\), this is uniformly controlled. The Gaussian part of the exponent in (7) is now \(-\tfrac12(j+m)^2+j/2\) (up to bounded constants and a compact \(t\)-factor); adding the same \((n-D_*)_+\) terms yields precisely the same superpolynomial summation bound. Therefore the all-order residual cross norm is \(o(1)\) times the head norm, uniformly even as \(K\downarrow0\). Completing the square gives positivity of the full unshifted form and relative domination of its baseline.

Both Hankels are coercive in the usual diagonal-normalized sense, for fixed parameters in the strict region: the baseline lattice moment operators are coercive by geometric interpolation (or the explicit triangular inverse); the same is true with the zero atom and bounded \(\alpha<1\). To see the transfer, normalize by actual diagonals. The diagonal taking the actual to baseline moment scaling is bounded and injective (baseline moments are no larger). The proved form comparison excludes a nonzero kernel. The actual normalized Hankel is a compact perturbation of a coercive Gaussian Toeplitz operator because the normalized large-index moment factor tends to a strictly positive constant; thus positivity and absence of kernel imply coercivity. No uniform lower bound on its smallest normalized eigenvalue is asserted as \(s\to0\).

## 7. Consequence for the true frontier

By the known initial positive interval \(0\le z\le(1+\rho)/20\) (Agent 10), the small-exponent compact range, and the two all-order comparisons just proved, the whole interval through the compact-transition locus \(\Lambda\le1-\epsilon\) passes the Stieltjes tests. The finite upper theorem excludes \(\Lambda\ge1+\epsilon\), and the permanent upper theorem excludes escape to unbounded \(\ell\). The negative-\(z\) part is already covered by thinning. Agent 20's amplitude formula is
\[
 \Lambda^2=(1+o(1))C(t)s^{5/2}
 \exp[(\ell^2/2-2H)/s]
\]
uniformly on compact \(t\subset(0,1)\), with \(C(t)>0\) as in the statement. Its explicit leading expression is strictly increasing in \(\ell\) on the compact transition (log derivative \(\ell/s+O(1)\)). Thus both endpoints are trapped, for every fixed \(\epsilon>0\), between the loci of amplitude \(1-\epsilon\) and \(1+\epsilon\); equivalently the leading amplitude tends to 1 at both endpoints uniformly. Solving the logarithmic equation first yields \(\ell_*-2\sqrt H=O(s\log(1/s))\), then the stated expansion, with \(o(s)\) error. This is the infinite-order endpoint asymptotic, including the finite theorem's logarithmic correction and constant. The remaining exact connectedness question requires control of the sign/derivative of the full head Schur complement inside the shrinking window; the present form comparison deliberately does not claim this.

The central new estimates are (2), (5), (6), and (7): respectively polynomial-cost localization, relative baseline tail comparison, actual infinite-tail lower comparison, and degree-uniform cross localization. No finite determinant numerical extrapolation is used.
