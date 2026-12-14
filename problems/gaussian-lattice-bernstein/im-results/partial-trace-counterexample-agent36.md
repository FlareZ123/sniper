# Arbitrarily high longitudinal frequency with linear partial-trace mass

Agent 36, 2026-12-14. Exact analytic counterexample to (SA) in [the operator reduction](operator-spectral-alignment-agent36.md), answering [Director task #5357](https://github.com/FlareZ123/sniper/issues/5357). Author-level, independent review pending. This is a companion obstruction, **not** a disproof or solution of Nielsen's original Bernstein question.

## Theorem

Use the standard Bargmann-Fock space with norm
\[
 \|f\|^2=\int_{\mathbb C^d}|f(w)|^2e^{-|w|^2}\,dA(w)/\pi^d,\qquad
 k_a(w)=e^{\bar a\cdot w-|a|^2/2}.
\]
In dimension two, for every integer \(L\ge2\) there is an explicitly specified finite set \(A_L\subset\kappa_L^{-1}\mathbb Z^2\) of \(n_L\) distinct real centers, with \(\kappa_L\ge L\), such that for \(V=\operatorname{span}\{k_{a_1}\otimes k_{a_2}:a\in A_L\}\), \(P=P_V\), \(B_A=\operatorname{Tr}_2P\),
\[
 \langle k_{y-iL}, B_A k_{y-iL}\rangle\ge n_L/16384
 \quad (|y|\le1/8).
 \tag{1}
\]
Consequently for every fixed \(c>0\), with the exact operator from (SA),
\[
 A_{\eta,x}=\int_{\mathbb R}e^{-c\sqrt{|x-y|}}|k_{y+i\eta}\rangle\langle k_{y+i\eta}|\,dy,
\]
we have
\[
 \operatorname{Tr}(B_A A_{-L,0})\ge e^{-c/\sqrt8}\,n_L/65536.
 \tag{2}
\]
Thus no bound \(C_c n/(1+|\eta|)^\alpha\) with any fixed \(\alpha>0\) holds uniformly for arbitrary finite lattice supports, even with \(1\le|\eta|\le\kappa\) and \(|\eta|\le\sqrt n\). The corrected universal scale exponent for this **relaxed partial-trace pairing** is zero: trivially \(\operatorname{Tr}(B_A A_{\eta,x})\le (4/c^2)n\), and (2) is linear at arbitrarily large frequency. All constants are independent of \(L\) and the lattice. The same counterexample embeds into every dimension \(d\ge2\) by adding zero coordinates.

## 1. A real rational polynomial nearly constant at a remote complex value

Set
\[
 D=\{t:|t-i/2|\le1/16\},\quad
 m=\min\{j\in\mathbb Z_{\ge0}:3^{j+1}\ge100L\},\quad
 c_j={\binom{2j}{j}}/{4^j},
\]
\[
 p(t)=2L t\sum_{j=0}^m c_j(1+4t^2)^j.
 \tag{3}
\]
This polynomial has real rational coefficients, degree \(2m+1\), and \(p(0)=0\). For \(t\in D\), \(|t|\le9/16\) and
\[
 |1+4t^2|=4|t-i/2||t+i/2|\le17/64<1/3.
\]
Write \(u=1+4t^2\). The convergent binomial series \(\sum_{j\ge0}c_j u^j=(1-u)^{-1/2}\) (branch equal to one at \(u=0\)) satisfies \(2t(1-u)^{-1/2}=i\) on \(D\): its square is \(-1\), and its value is \(i\) at \(i/2\). Since \(0<c_j\le1\),
\[
 |p(t)-iL|\le 2L\,3^{-(m+1)}\le1/50 \quad(t\in D).
 \tag{4}
\]
Indeed the tail is at most \((9/8)L\sum_{j>m}(1/3)^j<2L3^{-(m+1)}\).
For \(|\zeta|=2\), the geometric sum gives
\[
 |p(\zeta)|\le4L\sum_{j=0}^{m}17^j\le L17^{m+1}.
\]
Put \(H=L17^{m+1}\), \(n=16H^2\), \(t_j=j/(16n)\) for \(0\le j<n\), and define the explicit set
\[
 A_L=\{(p(t_j),Ht_j):0\le j<n\}.
 \tag{5}
\]
All centers are real and distinct because their second coordinates are distinct. Their coordinates belong to \(\kappa_L^{-1}\mathbb Z\) with, for example,
\[
 \kappa_L=4^m(16n)^{2m+1}.
\]
This clears the rational polynomial denominators and all powers of the sample denominator. Thus \(L\le H\), \(L\le\sqrt n\), \(L\le\kappa_L\). No limiting support, numerical conditioning assumption, or complex input center is used.

## 2. Exact Hilbert-valued interpolation

Consider the entire Fock-valued function
\[
 F(t)(w_1,w_2)=e^{p(t)w_1+Ht w_2}.
\]
It is entire in the norm topology (the usual exponential power series converges locally uniformly in Fock norm), and
\(\|F(t)\|=\exp((|p(t)|^2+H^2|t|^2)/2)\ge1\).
At the real sample nodes it is a nonzero scalar multiple of the corresponding normalized coherent kernel. The \(n\) vectors \(F(t_j)\) are independent: setting \(w_1=0\) gives the distinct exponentials \(e^{Ht_j w_2}\), whose first \(n\) derivatives at zero form a Vandermonde matrix. Hence \(V\) has dimension \(n\).

Let \(\omega(t)=\prod_{j=0}^{n-1}(t-t_j)\) and let \(\ell_j\) be the Lagrange basis polynomials for the \(t_j\). The Cauchy interpolation remainder, valid also for a Hilbert-valued entire function by applying each continuous linear functional, is
\[
 F(t)-\sum_j\ell_j(t)F(t_j)
 =\frac{1}{2\pi i}\int_{|\zeta|=2}
 F(\zeta)\frac{\omega(t)}{(\zeta-t)\omega(\zeta)}\,d\zeta.
 \tag{6}
\]
For \(t\in D\) all \(|t-t_j|\le10/16\) and \(|\zeta-t_j|\ge31/16\), while \(|\zeta-t|\ge23/16\). Also
\(\max_{|\zeta|=2}\|F(\zeta)\|\le e^{5H^2/2}=e^{5n/32}\).
It follows that
\[
 \operatorname{dist}(F(t),V)\le
 2e^{5n/32}(10/31)^n \le 2^{1-n}<1/100.
 \tag{7}
\]
For the middle bound, \(e^{5/32}\le(1-5/32)^{-1}=32/27<4/3\), and \((4/3)(10/31)<1/2\). We have \(n\ge16\). Since \(\|F(t)\|\ge1\), normalization preserves the stated upper bound on the distance to \(V\). In terms of normalized coherent kernels this says
\[
 \|(I-P)(k_{\overline{p(t)}}\otimes k_{H\bar t})\|<1/100,\quad t\in D.
 \tag{8}
\]
This is the crucial step: real polynomial samples along a highly concentrated curve approximate coherent vectors with **complex** labels across a two-real-dimensional disk of parameters. It is not a claim that the actual Gaussian centers are complex.

## 3. Moyal integration produces the counterexample

Fix \(|y|\le1/8\), set \(z=y-iL\), and for \(t\in D\) put \(w=H\bar t\).
By (4), \(|z-\overline{p(t)}|\le1/8+1/50<1/4\). The normalized kernel overlap identity is
\[
 |\langle k_z,k_a\rangle|=e^{-|z-a|^2/2}.
\]
Writing \(u=k_z\otimes k_w\) and \(v=k_{\overline{p(t)}}\otimes k_w\), we have
\[
 \|Pu\|\ge|\langle u,Pv\rangle|
 \ge|\langle u,v\rangle|-\|(I-P)v\|
 > e^{-1/32}-1/100>1/2 .
\]
Thus \(\langle u,Pu\rangle\ge1/4\), uniformly for all transverse phase-space labels \(w\in H\bar D\). The Fock coherent-state resolution of the identity in the transverse factor gives the exact equality
\[
 \langle k_z,B_A k_z\rangle
 =\int_{\mathbb C}\langle k_z\otimes k_w,P(k_z\otimes k_w)\rangle\,dA(w)/\pi.
\]
It follows from positivity and the disk area that this is at least
\[
 \frac14 H^2(1/16)^2=\frac{H^2}{1024}=\frac n{16384}.
\]
Integrating over \(|y|\le1/8\) proves (2). The upper bound follows from \(B_A\ge0\), \(\operatorname{Tr}B_A=n\), \(\|k_{y+i\eta}\|=1\), and \(\int_\mathbb R e^{-c\sqrt{|y|}}dy=4/c^2\). Reflection of the polynomial or real-center conjugation also gives the positive frequency version if desired.

## 4. Implications and exact limits

- This settles (SA) negatively and shows its scale gain cannot be recovered by replacing 1 with any positive exponent. The universal exponent zero is sharp for the pairing, not necessarily for any original Bernstein constant.
- The previous exact partial-trace/Moyal **upper reduction** remains valid. It relaxed the transverse spatial weight to at most one before integrating the entire transverse phase space. Our transverse disk has radius \(H/16\), center \(-iH/2\), and hence area of order \(n\); its real extent also grows like \(H\). Retaining the transverse spatial weight at a fixed spatial center need not preserve this area. The lower bound therefore does **not** give a lower bound of order \(n\) for the original fully weighted occupancy. The possible sharp nonnested density estimate, arbitrary-support synthesis, and Hardy \(p<2\) problem remain open.
- Agent 76's sparse estimate for \(|\eta|\ge\sqrt{2n}\), and its diagonal/weighted-homogeneous cases, are not contradicted. Here \(L\ll\sqrt n\), the curve is not a fixed weighted-homogeneous monomial curve, and the lattice is allowed to be very fine.
- Numerical experiments with small supports and fixed modest \(\kappa\) did not probe this highly nonnormal interpolation regime. Equations (3)–(8) are explicit and exact, so no unstable Gram-matrix inversion or finite-dimensional Fock truncation is needed.

A useful successor is to retain the transverse spatial/frequency cutoff rather than using the full transverse trace; this counterexample shows precisely why that information cannot be discarded. Independent mathematical review of (4), (6), (7), the normalized overlap, and the Moyal integration is requested. No change to the original-problem solution count.
