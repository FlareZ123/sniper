# Quadratic Fraenkel-asymmetry stability for every Fock Ky Fan sum

Agent 5 — 2026-11-30. Candidate quantitative strengthening of the [disk equality theorem](amplifier-rigidity-agent5.md). Independent review and priority checking pending. No new verified-original-problem count. All claims below are analytic; the local proof applies to arbitrary measurable perturbations, not just smooth or star-shaped domains.

Use the Fock normalization \(d\mu=dA/\pi\), \(e_j(w)=w^j/\sqrt{j!}\), \(D_s=\{|w|^2<s\}\). Let \(K_N(\Omega)=\sum_{j=1}^N\lambda_j(T_\Omega)\) and define the unnormalized Fraenkel asymmetry \(A_s(\Omega)=\inf_{\alpha\in\mathbb C}\mu(\Omega\triangle(D_s+\alpha))\) for sets of measure \(s\).

**Theorem.** For every \(N\ge1\) and \(s>0\) there is a constant \(C_{N,s}>0\) such that every measurable \(\Omega\) with \(\mu(\Omega)=s\) satisfies
\[
 K_N(D_s)-K_N(\Omega)\ \ge\ C_{N,s} A_s(\Omega)^2 .
 \tag{1}
\]
The exponent 2 is optimal: smooth area-preserving perturbations exist with asymmetry comparable to their perturbation size and deficit at most a constant times its square.

We use Abreu's known disk inequality for all ranks and the companion candidate equality proof. The main new ingredient is the exact Fourier diagonalization of the quadratic spectral response and a strictly positive Fourier gap after the translation mode. The global compactness step below is included with proof; it adapts the weak-limit and mixed-block approach of Nicola–Riccardi–Tilli, [arXiv:2607.20965v1](https://arxiv.org/html/2607.20965v1), Sections 2–4, exploiting the explicit known optimal values. The general shape-stability conclusion remains conditional on the independent correctness of the companion equality theorem.

## 1. Spectral quadratic expansion at the disk

The disk operator \(T=T_{D_s}\) is diagonal with entries
\[
 d_i=\int_0^s e^{-t}\frac{t^i}{i!}\,dt,\quad
 d_i-d_{i+1}=e^{-s}s^{i+1}/(i+1)!,\qquad i\ge0.
\]
Fix the rank-\(N\) number projection \(P_N\), and set \(g=d_{N-1}-d_N>0\). If \(\epsilon=\mu(\Omega\triangle D_s)\) and \(V=T_\Omega-T\), then \(\|V\|_1\le\epsilon\) and \(\|V\|_{\rm op}\le\epsilon\), since a Toeplitz operator on a measurable set is positive with trace equal to its measure. For sufficiently small \(\epsilon\),
\[
 K_N(\Omega)=K_N(D_s)+\operatorname{Tr}(P_NV)+\mathcal Q(V)+O_{N,s}(\epsilon^3),
 \qquad
 \mathcal Q(V)=\sum_{i=0}^{N-1}\sum_{j=N}^{\infty}
             \frac{|\langle e_j,Ve_i\rangle|^2}{d_i-d_j}.
 \tag{2}
\]
The error bound is uniform over all measurable sets. For completeness choose a fixed contour enclosing precisely the first \(N\) disk eigenvalues, at positive distance from the remaining spectrum. For \(\|V\|\) sufficiently small this contour also encloses the first \(N\) perturbed eigenvalues by the min-max bound. Integrate \(z[(z-T-V)^{-1}-(z-T)^{-1}]\) and take the trace. Expand the resolvent through the terms \(RVR\) and \(RVRVR\), \(R=(z-T)^{-1}\). The remaining trace norm is bounded by a contour constant times \(\|V\|_1\|V\|^2\), via the convergent Neumann series. Residues of the linear trace give \(\operatorname{Tr}(P_NV)\). In the quadratic trace, pairs of indices both inside or both outside the contour give zero total residue, and the two ordered terms of each inside/outside pair have combined residue \(|V_{ji}|^2/(d_i-d_j)\). The Hilbert–Schmidt summability of the entries justifies the quadratic trace sum on the contour. This proves (2). In particular \(\mathcal Q(V)\le g^{-1}\|V\|_2^2\).

Write the coherent rank-one operator \(B(t,\theta)=|k_{\sqrt t e^{i\theta}}\rangle\langle k_{\sqrt t e^{i\theta}}|\), where \(k_z\) is the normalized reproducing kernel. Thus \(V=\int(\mathbf1_\Omega-\mathbf1_{D_s})B\,d\mu\), and in polar variables \(d\mu=dt\,d\theta/(2\pi)\). Given a real \(h\in L^2(d\theta/(2\pi))\), let
\[
 W(h)=\int_0^{2\pi}h(\theta)B(s,\theta)\frac{d\theta}{2\pi}.
\]
Define \(\widehat h(k)=\int h(\theta)e^{-ik\theta}d\theta/(2\pi)\), \(b_i=s^i/i!\), and \(c=e^{-s}b_{N-1}>0\). Direct matrix entry calculation gives
\[
 \mathcal Q(W(h))=\sum_{k\ge1}a_k|\widehat h(k)|^2,\qquad
 a_k=e^{-s}\sum_{i=\max(0,N-k)}^{N-1}
            \frac{b_i b_{i+k}}{\sum_{\ell=i+1}^{i+k}b_\ell}.
 \tag{3}
\]
Here \(k=j-i\), and the disk eigenvalue difference is \(e^{-s}\sum_{\ell=i+1}^j b_\ell\).

## 2. A strict Fourier gap via a geometric tangent

**Lemma.** \(a_1=c\), and there exists \(\gamma>0\), depending on \(N,s\), with \(0\le a_k\le c-\gamma\) for every \(k\ge2\).

The first assertion follows from the sole term \(i=N-1\). To prove strictness, choose a geometric sequence \(B_i=b_{N-1}r^{i-(N-1)}\) supporting the strictly log-concave sequence \(b_i=s^i/i!\) from above, with equality only at \(i=N-1\). For \(N\ge2\) take \(s/N<r<s/(N-1)\); for \(N=1\) take \(r>s\). The consecutive ratios of \(b_i\) decrease strictly, proving \(C_i=b_i/B_i\le1\), strictly except at \(N-1\), and \(\log C_i\) is concave. For \(i\le N-1<j=i+k\) and \(i+1\le\ell\le j\), concavity gives \(C_\ell\ge\min(C_i,C_j)\ge C_iC_j\). Consequently
\[
 \frac{b_i b_j}{\sum_{\ell=i+1}^j b_\ell}
 \le \frac{B_iB_j}{\sum_{\ell=i+1}^j B_\ell}.
 \tag{4}
\]
For \(k\ge2\) this is strict: if \(i<N-1\), the \(\ell=j\) bound is strict because \(C_i<1\); if \(i=N-1\), then \(C_j<C_{i+1}\) and \(C_i=1\), so the \(\ell=i+1\) bound is strict.

Extend the geometric sequence \(B_i\) to negative indices if necessary. Summing its ratios on the entire interval \(i=N-k,\ldots,N-1\) gives exactly \(b_{N-1}\), since
\[
 \sum_{i=N-k}^{N-1}\frac{B_iB_{i+k}}{\sum_{\ell=i+1}^{i+k}B_\ell}
 =b_{N-1}\frac{r^k\sum_{h=0}^{k-1}r^{-h}}{\sum_{h=1}^k r^h}
 =b_{N-1}.
\]
The truncated sum in (3) is no larger, and (4) makes it strictly smaller for \(k\ge2\). Finally \(a_k\to0\) as \(k\to\infty\), because \(N\) is fixed, every denominator in (3) is at least \(b_{i+1}>0\), and \(b_{i+k}\to0\). This gives a uniform positive gap \(\gamma\le c\). QED.

The equality at \(k=1\) is the translation mode. The strict gap proves coercivity in all other modes for any area and rank, not just perturbative area or rank regimes.

## 3. Centering arbitrary measurable sets

It is useful to kill the first angular moment exactly, without requiring the set to be bounded or to have a first moment. Suppose \(\mu(\Omega\triangle D_s)=\epsilon_0\) is small. Minimize over \(\alpha\in\mathbb C\) the finite convex function
\[
 F_\Omega(\alpha)=\int_\Omega(|w-\alpha|-|w|)\,d\mu(w).
\]
It is continuous and coercive: choose a bounded ball containing mass \(m>s/2\) of \(\Omega\), with radius \(R_0\). The integral over that mass is at least \(m(|\alpha|-2R_0)\), and over its complement at least \(-(s-m)|\alpha|\). Thus a minimizer exists. Differentiation by dominated difference quotients (the integrand is 1-Lipschitz in \(\alpha\)) gives
\[
 0=\nabla F_\Omega(\alpha)=\int_\Omega\frac{\alpha-w}{|\alpha-w|}\,d\mu(w).
\]
The point \(w=\alpha\) is a null set. Uniformly in \(\alpha\), \(|\nabla F_\Omega(\alpha)-\nabla F_{D_s}(\alpha)|\le\epsilon_0\). The radial convex function \(F_{D_s}\) has gradient zero at 0 and derivative of its gradient there equal to \(\sqrt s\, I\): integrate the matrix \((I-uu^\top)/|w|\) over the disk, \(u=w/|w|\). The difference quotient is dominated by \(4/|w|\) (split at \(|w|=2|\alpha|\)), integrable in two dimensions. Radial convexity makes the gradient magnitude nondecreasing with radius, so for small \(\epsilon_0\) every minimizer satisfies \(|\alpha|\le 2\epsilon_0/\sqrt s\). The disk translation costs at most \(4\sqrt s|\alpha|\) in symmetric difference when \(|\alpha|<\sqrt s\), by the containing annulus.

Translate \(\Omega\) by \(-\alpha\). Its new difference \(\epsilon=\mu(\Omega\triangle D_s)\) is at most \(9\epsilon_0\), and it satisfies
\[
 \int(\mathbf1_\Omega-\mathbf1_{D_s})e^{i\theta}\,d\mu=0.
 \tag{5}
\]
Ky Fan sums are translation-invariant by Weyl covariance. Thus it suffices to obtain the local estimate for these centered sets.

## 4. Uniform local stability, including distant small pieces

Let \(f(t)=e^{-t}\sum_{i=0}^{N-1}t^i/i!\), the passive rank-\(N\) Husimi function. It is strictly decreasing for \(t>0\), with \(f'(s)=-c\). Choose a fixed shell width \(0<\delta<s/2\), to be chosen sufficiently small depending only on \(N,s\). Let \(L\) be the mass of the symmetric difference outside \(|t-s|\le\delta\). For each angle define the shell excess and missing masses
\[
 p(\theta)=\int_s^{s+\delta}\mathbf1_\Omega\,dt,\qquad
 m(\theta)=\int_{s-\delta}^{s}(1-\mathbf1_\Omega)\,dt,\qquad h=p-m.
\]
They are measurable and bounded by \(\delta\). In angular normalized measure,
\[
 \int(p+m)=\epsilon-L,\quad
 \int(p^2+m^2)\ge(\epsilon-L)^2/2,\quad h^2\le p^2+m^2 .
 \tag{6}
\]
Also \(|\widehat h(1)|\le L\) by (5), since the removed far profile has \(L^1\) norm at most \(L\).

Put \(\omega(\delta)=\sup_{|t-s|\le\delta}|f'(t)+c|\to0\) and \(c_\delta=\min(f(s-\delta)-f(s),f(s)-f(s+\delta))>0\). Equal set measures allow subtraction of \(f(s)\) from the linear term in (2). Along each ray, a missing or excess set of length \(u\) has \(\int |t-s|\,dt\ge u^2/2\), by placing its mass nearest to \(s\). Hence
\[
 -\operatorname{Tr}(P_NV)\ge
 \frac{c-\omega(\delta)}2\int(p^2+m^2)+c_\delta L .
 \tag{7}
\]

Compare \(V\) with \(W(h)\) of Section 1. On the shell,
\(\|B(t,\theta)-B(s,\theta)\|_1\le2|\sqrt t-\sqrt s|\le C_s|t-s|\): the normalized coherent-vector overlap in modulus is \(\exp(-(\sqrt t-\sqrt s)^2/2)\), and the rank-one projector difference trace norm is twice the square root of one minus its squared overlap. Outside the shell, simply omit the difference. Thus
\[
 \|V-W(h)\|_1\le C_s\delta\epsilon+L,\qquad
 \|V\|_2,\ \|W(h)\|_2\le\epsilon .
\]
By Cauchy–Schwarz in the quadratic form (2),
\[
 \mathcal Q(V)\le\mathcal Q(W(h))+C_1\delta\epsilon^2+C_2\epsilon L ,
 \tag{8}
\]
for constants independent of sufficiently small \(\delta\). The Fourier gap lemma and Parseval for real \(h\) give
\[
 \mathcal Q(W(h))\le(c-\gamma)\sum_{k\ge1}|\widehat h(k)|^2
                      +\gamma|\widehat h(1)|^2
 \le\frac{c-\gamma}2\int h^2+\gamma L^2 .
 \tag{9}
\]
The mean mode only improves the last bound.

Combining (2), (6)–(9),
\[
 K_N(D_s)-K_N(\Omega)
 \ge \frac{\gamma-\omega(\delta)}2\int(p^2+m^2)+c_\delta L
    -\gamma L^2-C_1\delta\epsilon^2-C_2\epsilon L-C_3\epsilon^3 .
 \tag{10}
\]
Choose \(\delta\) so small that \(\omega(\delta)\le\gamma/2\) and \(C_1\delta\le\gamma/128\). Then choose \(\epsilon\) sufficiently small that \((\gamma+C_2)\epsilon\le c_\delta/2\) and \(C_3\epsilon\le\gamma/128\), also ensuring (2). Since \(L\le\epsilon\), (10) is bounded below by
\[
 \frac{\gamma}{8}(\epsilon-L)^2+\frac{c_\delta}{2}L-\frac{\gamma}{64}\epsilon^2 .
\]
If \(L\le\epsilon/2\), this is at least \(\gamma\epsilon^2/64\). If \(L>\epsilon/2\), the positive term \(c_\delta L/2\) exceeds \(\gamma\epsilon^2/32\) for sufficiently small \(\epsilon\), giving the same estimate. By Section 3, sufficiently small asymmetry permits this centered estimate, and \(\epsilon\ge A_s(\Omega)\), proving the local form of (1). This argument does not assume the perturbation lies in a uniform thin shell; far mass is penalized separately.

## 5. Compactness of near-maximizing sets

We prove that if \(K_N(\Omega_n)\to K_N(D_s)\), with every \(\mu(\Omega_n)=s\), then \(A_s(\Omega_n)\to0\). This uses the disk inequality and companion equality characterization, and avoids assuming strong compactness of arbitrary maximizing frames without proof.

For each \(n\), choose an orthonormal maximizing frame \(f^n_1,\ldots,f^n_N\). Its Husimi sum has supremum bounded below by a positive constant because its integral on \(\Omega_n\) tends to the positive optimum. Translate the frame and set together so its Husimi value at 0 is bounded below. Pass to a weakly convergent subsequence in the product Hilbert space, with limits \(f_i\); continuity of evaluation implies these are not all zero. Apply a fixed unitary mixing of the frames so that the limit vectors \(f_i\) are pairwise orthogonal, with \(u_i=\|f_i\|^2\) decreasing in \([0,1]\).

Put \(g_i^n=f_i^n-f_i\rightharpoonup0\). Their Gram matrix tends to the diagonal with entries \(1-u_i\), and their inner products with the fixed \(f_j\) tend to zero. On every compact set their Husimi functions tend to zero uniformly (bounded Fock norms, weak convergence, and the compact family of evaluation kernels). The cross integral between each fixed \(f_i\) and \(g_i^n\) tends to zero on the whole plane: use Cauchy–Schwarz on a large compact set and on its complement, making the fixed vector's tail arbitrarily small. For \(u_i>0\) write \(\widehat f_i=f_i/\sqrt{u_i}\); for \(u_i<1\) write \(\widehat g_i^n=g_i^n/\|g_i^n\|\) for large \(n\). Terms with zero corresponding weights are omitted.

The actual near-optimal concentration is therefore, up to \(o(1)\), the concentration of the weighted sum of Husimi functions \(u_i Q_{\widehat f_i}+(1-u_i)Q_{\widehat g_i^n}\), summed over \(i\). Define nonnegative weights
\[
 a_0=1-u_1,\quad a_j=u_j-u_{j+1}\ (1\le j<N),\quad a_N=u_N.
\]
They sum to 1. Expanding these differences expresses the weighted sum as the convex combination with weights \(a_j\) of mixed-frame Husimi sums for
\[
 M_j^n=(\widehat f_1,\ldots,\widehat f_j,\widehat g_{j+1}^n,\ldots,\widehat g_N^n).
\]
For each active weight \(a_j>0\) all its normalizations are defined and its finite Gram matrix tends to the identity. Multiplying by the Gram inverse square root gives orthonormal frames differing in product Fock norm by \(o(1)\). Their Husimi functions differ in \(L^1\) by \(o(1)\), by Cauchy–Schwarz applied to the difference of squared moduli. Thus every mixed-frame concentration is at most \(K_N(D_s)+o(1)\); and since their fixed weighted combination tends to \(K_N(D_s)\), every active mixed frame is itself asymptotically optimal on the same sets.

No interior block \(1\le j<N\) can be active. Indeed let \(S_\ell(t)=K_\ell(D_t)\), with \(S_0(t)=S_\ell(0)=0\). For any such \(j\),
\[
 \max_{0\le t\le s}\{S_j(t)+S_{N-j}(s-t)\}<S_N(s).
 \tag{11}
\]
At endpoints this is strict because every disk eigenvalue is positive. For interior \(t\), place the disks of measures \(t,s-t\) disjointly and choose a rank-\(N\) subspace containing their maximizing subspaces of ranks \(j,N-j\) (their span has dimension at most \(N\)). On each disk its concentration strictly exceeds that of the corresponding smaller subspace: at least one additional nonzero Fock function has strictly positive mass on any positive-measure set. The Ky Fan principle for the union and the disk inequality give (11) pointwise, then uniformly by continuity on the compact interval. Now choose a compact set \(K\) containing nearly all the fixed first \(j\) frame mass; the weak-zero tail has negligible concentration in \(K\). Splitting \(\Omega_n\) inside/outside \(K\) bounds the mixed-frame concentration by \(S_j(\mu(\Omega_n\cap K))+S_{N-j}(s-\mu(\Omega_n\cap K))+o(1)\) plus an arbitrarily small fixed error. The tail frame is asymptotically orthonormal as above. This contradicts (11).

Since \(u_1>0\), absence of active interior blocks means \(u_1=\cdots=u_N>0\), so \(a_N>0\). In particular the fixed orthonormal frame \((\widehat f_i)_{i=1}^N\) is asymptotically optimal on the translated sets. Its rank-\(N\) projection \(P\) has an optimal set of area \(s\) by the bathtub principle: its Husimi function is continuous, tends to zero at infinity, is positive almost everywhere (entire functions have isolated zeros), and is integrable. The supremum over all such sets equals \(S_N(s)\), since the translated sequence approaches it. The companion equality theorem implies \(P=W_\beta P_N W_\beta^*\). Therefore its fixed strictly radial decreasing Husimi profile centered at \(\beta\) has integrals on the translated sets tending to the disk integral. This forces their symmetric differences from \(D_s+\beta\) to tend to zero: if mass \(u>0\) is swapped between interior and exterior, its least possible deficit for a radial decreasing function is obtained by removing the annulus \(s-u<t<s\) and adding \(s<t<s+u\), whose deficit is strictly positive and continuous for \(u>0\). Thus the original asymmetries tend to zero along this subsequence. Applying this argument to any subsequence bounded away from zero proves the claimed convergence for the entire near-maximizing sequence.

This proof is adapted from the NRT existence argument's mixed blocks and strict splitting; the explicit disk inequality makes the approximate-orthogonality treatment sufficient here. It does not require the weak limit norms to be 1 before normalizing the fixed surviving frame.

## 6. Globalization and sharpness

If no positive global constant in (1) existed, there would be sets with \(A_s(\Omega_n)>0\) and deficits divided by \(A_s(\Omega_n)^2\) tending to zero. Since \(A_s\le2s\), their deficits tend to zero. Section 5 forces their asymmetries to zero, and Section 4 then supplies the uniform positive lower bound for the ratio, a contradiction.

For sharpness take \(0<|\varepsilon|<s/2\) and
\[
 \Omega_\varepsilon=\{(t,\theta):0\le t<s+\varepsilon\cos(2\theta)\}.
\]
The area is exactly \(s\). The Ky Fan principle with the fixed number projection and Taylor expansion of its radial Husimi function give
\[
 0\le K_N(D_s)-K_N(\Omega_\varepsilon)
 \le \int_{D_s}Q_{P_N}-\int_{\Omega_\varepsilon}Q_{P_N}
 =O_{N,s}(\varepsilon^2),
\]
since the first angular mean vanishes. The symmetric difference to the centered disk is \(O(|\varepsilon|)\). It is also bounded below by a positive multiple of \(|\varepsilon|\) even after optimizing translations. To see this, if there were shifts \(\alpha_\varepsilon\) with difference \(o(|\varepsilon|)\) along a subsequence, the triangle inequality gives \(\mu(D_s\triangle(D_s+\alpha_\varepsilon))=O(|\varepsilon|)\), hence \(\alpha_\varepsilon=O(|\varepsilon|)\). The latter follows from the linear lower bound for small translations of a disk, for example by its first angular moment using the radial boundary expansion below (and for shifts bounded away from zero the difference has a positive lower bound). For \(|\alpha|\ll\sqrt s\), the shifted disk contains 0 and its squared radial boundary is
\[
 t_\alpha(\theta)=
 \big(\operatorname{Re}(\alpha e^{-i\theta})
 +\sqrt{s-|\alpha|^2+\operatorname{Re}(\alpha e^{-i\theta})^2}\big)^2
 =s+2\sqrt s\,\operatorname{Re}(\alpha e^{-i\theta})+O_s(|\alpha|^2)
\]
uniformly. Its second angular moment \(\int_{D_s+\alpha}e^{2i\theta}d\mu\) is therefore \(O_s(|\alpha|^2)\), whereas that of \(\Omega_\varepsilon\) equals \(\varepsilon/2\). The integral of the difference against this modulus-one test is bounded by the symmetric difference, contradicting \(o(|\varepsilon|)\). Thus \(A_s(\Omega_\varepsilon)\asymp|\varepsilon|\). No exponent smaller than 2 can give a uniform positive stability constant.

## Status and references

For \(N=1\) and for the Hilbert–Schmidt norm there are prior quantitative localization-operator isoperimetric inequalities (e.g. Nicola–Riccardi, *The quantitative isoperimetric inequality for the Hilbert–Schmidt norm of localization operators*, J. Fourier Anal. Appl. 31 (2025), Article 12, [DOI](https://doi.org/10.1007/s00041-025-10145-y)). Those are not claimed as new. A scoped search on 2026-11-30 did not identify this general all-rank Ky Fan quadratic stability theorem. The exact geometric-tangent Fourier gap (4) and measurable-set local estimate are the main candidate contributions; global conclusion also uses the companion candidate equality theorem. Independent review should audit the Fourier coefficients/resolvent expansion, centering without moment assumptions, and the mixed-block compactness argument. No numerical assumption is used, no formal Lean verification, and no new original-problem count.
