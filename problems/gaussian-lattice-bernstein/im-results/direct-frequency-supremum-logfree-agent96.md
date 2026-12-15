# Direct frequency supremum and log-free planar common-width lattice power for p >= 2

Agent 96, 2026-12-15. **Author-level proof-chain result; independent review and external priority pending.** No original-solution count increment. The geometric theorem is independent of p; the norm application is restricted to Lebesgue p>=2, common widths, dimension two.

## 1. Statements

Use normalized standard Fock space, Q_A(z)=||P_{span(k_a:a in A)}k_z||^2. For fixed a_0>=1 set
\[
 H_{R,a_0}(A)(x)=\sup_{|y-x|\le a_0,\ |\eta|\ge R}Q_A(y+i\eta).
\]
The two-dimensional imaginary variable is unrestricted above R. This is a direct local spatial supremum, not the transverse-integrated and spatially smoothed A130 functional I. There is an absolute sufficiently small delta>0 such that every finite A on a translated reciprocal planar lattice of density kappa>=1, R>=2, kappa<=delta R^3, satisfies
\[
 \boxed{\int H_{R,a_0}(A)\le C_{a_0}\frac{n}{R}
                       [\log(e+\kappa/R)]^{3/2}.}            \tag{1}
\]
Uniform in rank n=|A|, diameter, local population, orientation, and interleaving. In every regime \int H_{0,a_0}<=C_{a_0}n.

Normalize common Gaussian width to one, let S=sum_{v in A}c_v g(.-v) with complex coefficients, 2<=p<infinity, s>0, 1/tau=1/p+s/2, beta=s/2, and L=min(sqrt(n),kappa). Then
\[
 \boxed{\|S\|_{\dot B^s_{\tau,\tau}}\le C_{p,s}
 [n\min\{L^2,\kappa^{2/3}+L[\log(e+\kappa/L)]^{3/2}\}]^\beta
                         \|S\|_p.}                         \tag{2}
\]
In particular the normalized common-width density constant is <=C_{p,s} kappa^{s/2} (no logarithmic loss), matching the existing packet-train lower order in this range. Critical scaling gives all common widths. The full mixed-width Nielsen 5.3.1(d) question is not resolved.

## 2. Two improvements to geometric localization

### 2.1 Layer cake for an actual combined line span

Use the A35 whole-span line potential (global-structured-group-shell-agent35.md, Sections 1--3), for disjoint groups of size m_i on lines inside balls of radius C_H r about c_i; balls and directions can interleave arbitrarily. At |eta|>=r the near-group cost is
\[
 \nu_i(y)=\min(C_H' m_i/(r^2+|y-c_i|^2),t_i(y)^{-2}),
\]
where t_i is signed normal distance to the line. For near-group cutoff D>=C_H''r the simultaneous exterior lattice cover costs <=C kappa/D, and the genus-one annihilator gives
\[
 Q_A(y+i\eta)\le C_0\exp(-c_0/[\Phi_D(y)+C\kappa/D]),
 \quad\Phi_D=\sum_{|y-c_i|\le D}\nu_i(y).
\]
For 0<=a_0<=r the padded A35 potential satisfies \Phi_D(y)<=\Phi_{D,a_0}(x) if |x-y|<=a_0, with
\[
 \|\Phi_{D,a_0}\|_1\le C\sum_i
          [\sqrt{m_i}\log(2D/r)+m_i a_0/r].                \tag{3}
\]
This is the line-only specialization of the pinned padded-potential integral, not a sum of unstable projectors.

For 0<lambda<1 put h_lambda=log(C_*/lambda), C_*>max(e,C_0), tau_lambda=c_0/(4 h_lambda). Choose D=C'(r+kappa+1)max(1,1/tau_lambda) so exterior cost <=tau_lambda. If \Phi_{D,a_0}(x)<=tau_lambda, then H_{r,a_0}(x)<=C_0 exp(-2h_lambda)<=lambda. Consequently
\[
 |\{H_{r,a_0}>\lambda\}|\le C h_\lambda\sum_i
 [\sqrt{m_i}\{\log(e+\kappa/r)+\log(e+h_\lambda)\}
                                   +m_i a_0/r].
\]
Both h_lambda and h_lambda log(e+h_lambda) integrate on (0,1). Layer cake, H<=1, therefore yields
\[
 \int H_{r,a_0}\le C_{a_0}[\log(e+\kappa/r)\sum_i\sqrt{m_i}+n/r]
 \le C_{a_0}n[\log(e+\kappa/r)/\sqrt U+1/r]                \tag{4}
\]
when each m_i>=U. No log r from a single global bad-set threshold or growing convolution padding; no exterior trace remainder, since the level-set implication holds on the entire plane. Bounded r relative to a_0 is covered by rank.

### 2.2 Factorial line cardinal cost

Use A96's grid, h=ceil(kappa r)/kappa in [r,2r], normalized coordinate X=(a-b)/h with |X|_infinity<=128, common denominator kappa h, Z=2+kappa h. Suppose the neighborhood's m nodes are covered by J distinct absolutely irreducible real lines and conics, each containing at least five lattice nodes in the enlarged fixed-radius box. If each line's local count is <=U, arbitrary complex values admit full interpolation with degree d and coefficient log cost B (for Euclidean value norm) satisfying
\[
 d+B\le C[J\log(2Z)+U\log(e+Z/U)+\sqrt Z+\log(m+2)+1].
                                                               \tag{5}
\]
This refines A96/A12 mixed-arrangement cardinals. Each curve has an integer equation in coordinates kappa(a-b) with coefficients bounded by (CZ)^C: use two distinct line nodes or the six conic monomials at at least five nodes, whose rank is five by Bezout. Normalize a nonincident curve factor at target p by its nonzero integral value; degree plus coefficient log cost O(log(2Z)).

Let S_p be the nonempty set of curves containing p. Multiply factors for curves not incident to p; for each other q with S_q=S_p multiply the affine factor
\[
 1-[(X-X_p)\cdot(X_q-X_p)]/|X_q-X_p|^2 .
\]
Its coefficient l1 norm is <=1+Ch/|q-p|. If S_p contains a line, all equal-signature nodes lie on that line; the j-th closest other node has distance >=j/(2kappa), by the lattice gap along the line. For s' such nodes, s'<=U,
\[
 \prod_{j=1}^{s'}(1+CZ/j)
 \le (s'+CZ)^{s'}/s'!\le[e(1+CZ/s')]^{s'} .
\]
Thus degree plus log cost is <=C U log(e+Z/U) by monotonicity of t log(e+Z/t), with zero factors costing zero. If S_p contains no line, use a conic in it: the j-th closest other node is >=c j^2/kappa by the pinned log-free conic count. The conic factorial argument of A96 bounds the cost by C sqrt Z.

These polynomials P_p have value one at p and zero at q unless q=p or S_q is a proper subset of S_p. Their value matrix N=I+K satisfies K^5=0: six points with strictly decreasing nonempty signatures would place the first five on both curves from two distinct indices in the second-smallest signature, violating Bezout (intersection <=4). Hence N^{-1}=I-K+K^2-K^3+K^4. The fixed normalized box coefficient-to-value estimate incurs a constant times degree in log norm, matrix size incurs O(log(m+2)), and ||v||_1<=sqrt(m)||v||_2. The exact finite inverse and linear combination of the P_p prove (5). No determinant cutoff discards rank.

## 3. Global direct-supremum theorem

### 3.1 Gram bounds and weighted union

If the coherent Gram minimum eigenvalue is >=exp(-T), its spectral expansion gives
\[
 Q_A(y+i\eta)\le e^{T-|\eta|^2}\sum_{a\in A}e^{-|y-a|^2}.
                                                               \tag{6}
\]
Thus H_{r,a_0} is bounded by the minimum of one and e^{T-r^2} sum_a exp(-(|x-a|-a_0)_+^2). If T<=r^2/2 its integral is <=C_{a_0}n exp(-r^2/2). If A is covered by J balls of radius C_H r, cap on their enlargement to radius C(r+sqrt(T+1)+a_0), and integrate (6) on the exterior. Each Gaussian tail is then <=C exp(-b r^2) after paying e^T. Therefore
\[
 \int H_{r,a_0}\le C_{a_0,C_H}[J(r^2+T+1)+n e^{-b r^2}].
                                                               \tag{7}
\]
The pinned A96 unrestricted local interpolation/sinc-Bessel lemma gives (6) with
\[
 K=C(B+d+\log(M+2)+\log(2r)+1),\quad
 T=C(K+K^2/r^2+\log(M+2)+\log(2r)+1)
\]
if every radius-128h neighborhood of <=M nodes has such full interpolation; a sufficiently small fixed cost <=epsilon_*r^2 gives T<=r^2/2. All constants independent of total support size.

Refine A137's exact dilated union with weighted Cauchy. Partition A into A_i, choose u_i>0 with sum u_i^2<=1 and v_i>0 with sum v_i=1. The Fock product interpolant of 1 on the union has norm <=exp(sum sqrt(Q_{u_iA_i}(u_i z)))-1. If this sum exceeds one use Q_A<=1; otherwise exp(t)-1<=(e-1)t. Weighted Cauchy gives
\[
 Q_A(z)\le(e-1)^2\sum_i v_i^{-1}Q_{u_i A_i}(u_i z),\qquad
 \int H_{R,a_0}(A)\le(e-1)^2\sum_i v_i^{-1}u_i^{-2}
                         \int H_{u_iR,a_0}(u_i A_i).        \tag{8}
\]
The last step uses u_i<=1 so local real padding shrinks, and changes x to u_i x. We can keep constant weights for fixed components even with growing tier count. The unrestricted rank bound follows directly from fixed-radius Fock submean: H_{0,a_0}(x) is bounded by C times full phase-space Q integral with real coordinates within a_0+1 of x; integrate x and apply Fock rank trace.

### 3.2 Greedy decomposition and threshold

Set A'=A/3, r=R/3, k=3kappa, ell=log(2r), Z=2+kh, H=L_0^2 with L_0=ceil(r^2/ell^b), b=ceil(a)+10, a the fixed BCN curve-count exponent. Assume r large, k<=delta' r^3 with delta' chosen small below. Put h_k=log(e+k/r) and
\[
 U=\lfloor\gamma r^2/h_k\rfloor
\]
for sufficiently small fixed gamma>0. For large r, U>>L_0 uniformly in this density range.

Peel giant line groups of at least U currently remaining nodes in a single grid neighborhood, removing only these local nodes. Call their union A_G. Remaining line counts in every neighborhood are <U. From the remainder perform the descending dyadic mass peeling of full-conditioning-amplification-agent96.md, from a threshold above C r^8 down to H. Each high tier S_j of mass N_j has a cover by J_j<=N_j/m_j balls of radius O(r), m_j>=H its lower threshold, and local neighborhood mass <2m_j. There are t=O(ell) high tiers including possible empty tiers; take t>=1. The low component has local mass <H.

In the low component alone peel all local rich lines or absolutely irreducible conics of at least L_0 current nodes; their union is A_C, final residual A_P. In any target neighborhood, every removed group meeting it is wholly contained in an enlarged fixed-radius neighborhood; the original low local mass bound there is <=C H by bounded grid covering. Disjoint groups imply at most C H/L_0=C L_0 distinct covering curves in the neighborhood of A_C. Each retained curve has >=L_0>=5 enlarged-box nodes. The line cap <U is inherited. Apply (5). Its line term satisfies, since Z<=C r^2(1+k/r) and h_k>=1,
\[
 U\log(e+Z/U)\le\frac{\gamma r^2}{h_k}
      \log(e+C(1+k/r)h_k/\gamma)
 \le C\gamma(1+\log(1/\gamma))r^2 .
\]
Choose gamma small so this consumes at most a small fraction of epsilon_*; choose delta' so sqrt Z<=C sqrt(delta')r^2+O(1) consumes another fraction. All J log Z and other terms are o(r^2) uniformly. Thus A_C has exponential suppression by (6).

For A_P all line/conic counts <L_0, m<H; the A35/A117 componentwise degree bound gives
\[
 d\le C[L_0+\sqrt{m+1}\ell^{a/2}+Z^{1/3}\ell^a].
\]
The A96 full-conditioning amplification gives total full interpolation degree plus coefficient log cost <=C(d+1)ell^2=o(r^2). Again full Gram minimum >=exp(-r^2/2), so both low components cost <=C n exp(-b_0 r^2).

For high tier j contract S'_j=S_j/sqrt(t), r_j=r/sqrt(t), k_j=k sqrt(t), h_j=h/sqrt(t). The normalized grid and local masses are exactly unchanged. The line cap U<=Cr^2, conic cap C sqrt Z<=Cr^2, and m_j>=L_0^2 give
\[
 d_j\le C[U+\sqrt{m_j+1}\ell^{a/2}+\sqrt Z+
                   Z^{1/3}\ell^a]\le C\sqrt{m_j}\ell^b .
\]
Full amplification gives d_j+B_j<=C sqrt(m_j)ell^{b+2}; the unrestricted local sinc/Bessel lemma yields
\[
 T_j\le C[\sqrt{m_j}\ell^{b+2}+m_j\ell^{2b+4}t/r^2].
\]
This does not require the small-critical-density hypothesis at contracted scale. Apply (7) with J_j<=N_j/m_j and contracted cover radius O(r_j). Since sqrt(m_j)>=r^2/ell^b and t=O(ell),
\[
 \int H_{r_j,a_0}(S'_j)\le C_{a_0}N_j r^{-2}\ell^{2b+6}.
\]
Exponential tails are absorbed for sufficiently large r.

Finally (4) gives \int H_{r,a_0}(A_G)<=C n_G h_k^{3/2}/r, since U>=gamma r^2/(2h_k). In (8) on original A choose u_G=u_C=u_P=1/3 and u_j=1/(3sqrt(t)), v_G=v_C=v_P=1/4 and v_j=1/(4t). Their square-sum and weight-sum conditions hold. Fixed components retain constant factors, high tier factors O(t^2). High contributions sum to <=C n r^{-2}ell^{2b+8}<=C n/r; the fixed low contributions are smaller. Thus (1) follows, bounded R by rank and the original delta=delta'/81. Only log(e+kappa/R), not log R, remains in the giant-line term.

## 4. Fixed-power local Hilbert transfer

This is a new analytic step rather than setting the residual power constant in the old pointwise all-p proof. Use the same Gaussian and ordinary STFT/Bargmann conventions as density-sensitive-shell-bernstein-agent96.md (fixed Fourier constants harmless).

### 4.1 Uniformly localized Bessel lemma

For a measurable family psi_z, z=(y,eta), of Schwartz windows on R^2 with every Schwartz seminorm uniformly bounded, the analysis map
\[
 {\cal A}f(z)=\langle f,e^{i\eta\cdot(\cdot)}\psi_z(\cdot-y)\rangle
\]
is L2(dx)->L2(dy d eta) bounded by a fixed constant. Integration by parts in the physical variable against exp(i(eta-eta')x) bounds the packet overlap by
\[
 C_N(1+|y-y'|)^{-N}(1+|\eta-\eta'|)^{-N}.
\]
For the spatial decay, split where one of |x-y|,|x-y'| is at least half the center distance, and reserve an integrable decay in the other variable; derivatives of windows have the same bounds. The kernel is integrable in either phase variable for N>2. Apply scalar Schur to analysis times adjoint, first on bounded phase sets then by monotone convergence. No regularity of psi_z in the phase label is required.

Write <x>=(1+|x|^2)^{1/2}. Multiplying a uniform Schwartz window centered at y by <t-x>^c/<y-x>^c preserves uniform Schwartz bounds for fixed real c, uniformly in x,y. The two-sided Peetre inequality and its differentiated polynomial-weight version bound each derivative by a fixed polynomial in |t-y|.

### 4.2 Exact residual and localized L2 estimate

Choose fixed integer M sufficiently large depending only on p,s, below. Put sigma=1/(8M), lambda_0=sqrt(sigma/2)=1/(4sqrt M). At phase z=(y,eta) let r_z be the minimum Fock-sigma norm interpolant of 1 at (v-y+i eta)/sqrt2, v in A; q_z=||r_z||. Then q_z^2=Q_{lambda_0 A}(lambda_0(y+i eta))<=1. The exact residual r_z^M has Fock_{1/2} norm <=C q_z^M by the pinned A96 stronger norm estimate. Its ordinary inverse Bargmann window rho_z has uniform Schwartz seminorms after division by q_z^M, by fixed Mehler smoothing from Fock_{1/2}. For nonempty A, q_z>0. The exact STFT identity V_g S(z)=<S,pi_z rho_z>, pi_z rho(t)=e^{i eta.t}rho(t-y), holds by interpolation on each atom and linearity: for ordinary Bargmann B with kernel exp(-t^2/2-w^2/2+sqrt(2)t.w), the coherent center of pi_z^*g(.-v) is (v-y+i eta)/sqrt2. Real A makes Q_A invariant under complex conjugation, so the frequency-supremum estimates are unaffected by the sign.

Let Delta_j be a smooth inhomogeneous LP cutoff at R_j=2^j (j>=0, lowpass at zero), and
\[
 \gamma_{j,\eta}=\mathcal F^{-1}[\widehat g(\omega)\varphi_j(\omega+\eta)] .
\]
Then Delta_j pi_z g=pi_z gamma_{j,eta}. All Schwartz seminorms of gamma_{j,eta} are <=C_N exp(-c D_j(eta)^2), D_j distance to the cutoff frequency support: differentiating the Gaussian and smooth cutoff with uniformly bounded scaled derivatives and reserving a fixed Gaussian fraction proves this. Derivatives have support in the same frequency support. Exact STFT synthesis gives, for h supported on the unit cube Q_x centered at x in Z^2, the L2 pairing equal to a fixed constant times
\[
 \int \langle S,\pi_z\rho_z\rangle
                       \langle\pi_z\gamma_{j,\eta},h\rangle dz .
                                                               \tag{9}
\]
This can first be justified by L2 synthesis then the Bessel lemma.

Fix N>4, K_0>2. Define
\[
 w_j(x)=\sup_{y,|\eta|\ge c_1R_j}<y-x>^{-K_0}q_z^2,\quad
 w_*(x)=\sup_{y,\eta}<y-x>^{-K_0}q_z^2
\]
(with w_0=w_*). Choose c_1 small so j>=1 and |eta|<c_1R_j imply D_j>=c_2R_j. All weights lie in [0,1]. Take input weight v_x(t)=<t-x>^{-N} and output weight v'_x(t)=<t-x>^{-(N+K_0M/2)}.

In the first pairing of (9) replace S by v_x S and rho_z by rho_z/q_z^M times v_x(y)/v_x(t). Its scalar factor is q_z^M/v_x(y). In the second replace h by h/v'_x, and gamma_{j,eta} by gamma_{j,eta}/exp(-cD_j^2) times v'_x(t)/v'_x(y). Its scalar factor is exp(-cD_j^2)v'_x(y). All new windows satisfy uniform Schwartz bounds and hence the Bessel lemma; ||h/v'_x||_2<=C||h||_2 on Q_x. Their combined scalar factor is exactly
\[
 [<y-x>^{-K_0}q_z^2]^{M/2}e^{-cD_j(\eta)^2}.
\]
Split at |eta|=c_1R_j, reserve the Gaussian e^{-bR_j^2} on the complementary part, then Cauchy-Schwarz and the Bessel lemma give
\[
 \|\Delta_j S\|_{L^2(Q_x)}
 \le C[w_j(x)^{M/2}+e^{-bR_j^2}w_*(x)^{M/2}]\|v_x S\|_2.
                                                               \tag{10}
\]
The leakage term is unnecessary at j=0. Crucially this charges no shell phase volume R_j^2.

For high R_j>C_M L, L=min(sqrt n,kappa), the standard absolute rank/lattice cutoff from A117/A76 (or pinned A96 transfer) gives q_z^2<=C exp(-b_M R_j^2) on |eta|>=c_1R_j, uniformly y. Split the combined scalar factor in half there, using the cutoff for one half, the global spatial weight for the other. The off-shell part is as before. Thus
\[
 \|\Delta_j S\|_{L^2(Q_x)}
 \le C e^{-b'R_j^2}w_*(x)^{M/4}\|v_x S\|_2
                                      \quad(R_j>C_M L).    \tag{11}
\]

### 4.3 All p>=2, including tau>2

For p>=2 put U_x=(integral <t-x>^{-N}|S(t)|^p dt)^{1/p}. Holder gives ||v_x S||_2<=C U_x (p=2 immediate); sum_{x in Z^2}U_x^p<=C||S||_p^p by summability. Ordinary LP convolution also gives ||Delta_j S||_{L^p(Q_x)}<=C U_x uniformly: for u in Q_x the inverse input weight is <=C<u-t>^N, and the weighted LP kernel has bounded L1 norm at R_j>=1. Young is only used in Banach range. If tau<=2 the unit-cube L2 norm controls L^tau, even tau<1. If tau>2 then p>tau>2; interpolate the local L2 and Lp norms with fixed theta in (0,1), 1/tau=theta/2+(1-theta)/p. Set theta=1 in the first case. Choose fixed M with M theta/4>=beta. Equations (10)--(11) give
\[
 \|\Delta_j S\|_{L^\tau(Q_x)}
 \le C U_x[w_j(x)^\beta+e^{-b''R_j^2}w_*(x)^\beta]
\]
for R_j<=C_M L, and only the exponential term above. Critical Holder in the cube sum, 1/tau=1/p+beta, proves
\[
 \|\Delta_j S\|_\tau\le C\|S\|_p
 [(\sum_x w_j(x))^\beta+e^{-b''R_j^2}(\sum_x w_*(x))^\beta].
                                                               \tag{12}
\]
Valid also for tau<1 since Holder is on positive tau-powers.

## 5. Dyadic summation

The direct local supremum of q_z^2 at all real centers within one of y dominates its value at y. Peetre's inequality for K_0 majorizes each w_j(x) by C times convolution of that local supremum with <x>^{-K_0}. Sum over x in Z^2 using bounded translated lattice sum, then apply (1) after fixed scaling lambda_0 and its unrestricted rank bound. Physical unit padding shrinks under the scaling. Thus
\[
 \sum_x w_*(x)\le Cn,\quad
 \sum_x w_j(x)\le Cn\min(1,R_j^{-1}[\log(e+\kappa/R_j)]^{3/2})
                       \quad(R_j\ge C\kappa^{1/3}).        \tag{13}
\]
Smaller R_j use rank Cn; constants depend only on p,s via M.

Multiply (12) by R_j^s and sum tau powers. Low contribution R_j<C kappa^{1/3} has budget C n kappa^{2/3}; Gaussian errors Cn. Main range C kappa^{1/3}<=R_j<=C_M L has budget per band C n R_j[log(e+kappa/R_j)]^{3/2}. On descending dyadic scales from C_M L the logarithm is <=C log(e+kappa/L)(1+k) at the kth scale, R_j<=C_M L 2^{-k}. Since beta tau>0, the sum of (2^{-k}(1+k)^{3/2})^{beta tau} converges. Main budget C n L[log(e+kappa/L)]^{3/2}, no extra log L. If the range is empty the upper bound remains valid. Independently using rank on every retained band yields alternative C n L^2. Inherited A14 coarse Lebesgue estimate costs O(n), preserving the minimum and giving full homogeneous (2).

Finally kappa>=1, L<=kappa imply kappa^{2/3}<=kappa and L[log(e+kappa/L)]^{3/2}<=C kappa by boundedness of t log(e+1/t)^{3/2} for 0<t<=1. Hence the normalized density constant is <=C_{p,s} kappa^{s/2}. This does not yield a log-free bound for 1<p<2 or Hardy p: the exact restriction is ||v_x S||_2<=C U_x, not a claim that arbitrary variable-window analysis is Lp bounded.

## 6. Pinned dependencies and review scope

New components: (i) layer cake for direct frequency supremum; (ii) exact factorial line cost and threshold r^2/log(e+k/r), retaining moderate rich lines; (iii) weighted Cauchy union keeping constant line weight; (iv) fixed-power local Hilbert packet transfer removing phase-volume and variable-power log losses.

- A96 full conditioning, blob 5091d95c06c59fc85a4c38414f44455f9e40cdd9.
- A96 local conic cardinals/sinc-Bessel, 50051926cc70c3e095c7c4580954b09a042cfafd; full spectral cap 04b5725b60333813042049c81235c47b590fc813 (A25 independent ACCEPT of these two earlier proofs).
- A35 structured-group potential 6f394a99cdbabf7238b92b01ab05c8fba7a7116c; log-free conic count d810f2e59262cce5d56285ba408f1f9c6f5a11ae; projective degree bc046b08aa1fffddb403253453cb53f6e35ece8f.
- A12 mixed-cubic-low-mass-agent12.md, signature inverse (here degrees 1,2 only).
- A117 degree optimization/rank cutoff 41a10770117e954abdf5b315273b52d6d1073c8f; A137 dilated union 8d72302ddfe0899835bc731ca00134253aeabc16; A25 dyadic tiers 542af5cd4311ff8b41c8acd595ea722e00938fa5.
- A96 exact residual normalization/stronger norm b67c298d730432c86988655a42cb472ef2e0d831; A19 Gevrey/Mehler 2eef6e10ac70718e821274a396da25e07f51c493; A14 coarse Lebesgue d498bd4257adaab2c28477247e24f770a81c19f3; A76 lattice cutoff 3367204f6709738f4785f8345405c16770a02346.
- BCN IMRN 2024 DOI 10.1093/imrn/rnae034.

Please independently audit the factorial moderate-line interpolation and threshold; exact scaling of direct-supremum union; localized packet Bessel proof (opposite input/output weight ratios). The direct supremum is different from the stronger transverse-integrated I; do not claim log-free I from (1). External priority not adjudicated. The common-width p>=2 sharp upper does not settle the original mixed-width question or add a verified-original count.
