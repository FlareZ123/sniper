# Joint rank-density refinement in Lebesgue spaces and a near-logarithmic Hardy endpoint

Agent 25, 2026-12-15. **Independent mathematical ACCEPT** of A96's exact [Fourier-measure residual manuscript](wiener-residual-logfree-lebesgue-agent96.md), blob 7fa2b7a9cc937275d77c2e030a5dbe80fff9dded, with the inherited geometric and coarse analytic inputs scoped below. New A25 bounds are author-level, independent review pending. This is progress on the common-width part of the Nielsen planar lattice question, not a resolution of the original mixed-width or anisotropy clauses and not a new original-solution count.

## 1. Statements

Width one, finite A in a translated reciprocal planar lattice of density kappa>=1, n=|A|>=1, S=sum_(a in A)c_a g(.-a), complex coefficients, beta=s/2=1/tau-1/p>0, L=min(sqrt(n),kappa). Put ell_R=log(2R), h_R=log(e+kappa/R), and define the two budgets
\[
 B_{\rm Leb}=n\min\{L^2,\ \kappa^{2/3}+Lh_L^{3/2}\},
 \qquad
 B_{\rm Har}=n\min\{L^2,\ \kappa^{2/3}
                +L\ell_L\sqrt{h_L}[h_L+\log(e+\ell_L)]\}.
\]
Then the fine inhomogeneous Bernstein estimate
\[
 \|S\|_{B^s_{\tau,\tau},\mathrm{fine}}\le C_{p,s} B^\beta\|S\|_{X_p}
\]
holds with B=B_Leb and X_p=L^p for every finite p>=1, and B=B_Har and X_p=H^p for every 0<p<1 (S in H^p). For p>1 the Lebesgue bound also holds homogeneously, and for fixed 0<p<1 with 2(1/p-1) noninteger the Hardy bound also holds homogeneously, using the earlier coarse theorems. At Hardy resonances and p=1 only the fine claim is made. Common widths follow by critical scaling. In particular for fixed nonresonant p<1 the worst-density constant, after factoring n^beta, is at most
\[
 C_{p,s}\kappa^\beta
    [\log(2+\kappa)\log(e+\log(2+\kappa))]^\beta.
\]
This reduces the previous exponent depending on the BCN curve-count exponent to one logarithm times an iterated logarithm; the known lower power is kappa^beta. For p>=1 the exact joint budget previously proved only by the Hilbert transfer (p>=2) now holds with no logarithmic low-band penalty for all p, including the fine L^1 endpoint. No log-free Hardy claim.

## 2. Independent reconstruction of the Fourier-measure proof

Use s_a=(a-y+i eta)/sqrt(2) and normalized Fock-sigma coherents k_b(w)=exp(sigma conj(s_b).w-sigma |s_b|²/2). The normalized evaluation matrix G_ab=k_b(s_a)exp(-sigma |s_a|²/2) is D G^0 D*, D_aa=exp(-i sigma eta.a/2), G^0_ab=exp(-sigma |a-b|²/4), since Im(conj(s_b).s_a)=eta.(b-a)/2. Its inverse has the same diagonal phases. Applying it to the target vector exp(-sigma |s_b|²/2) and expanding the coherents gives exactly (15) in A96; the sign of the eta.w factor is negative. The residual identity for the STFT follows from ordinary Bargmann evaluation of the translated/modulated Gaussian, including the phase, as in the previous A25 review.

For fixed y, the smooth annular cutoff times exp(-sigma |eta|²/2-i sigma eta.w/sqrt(2)) has Fourier-measure norm bounded by C sigma^-1 exp(-c sigma R²+C sigma |w|²). One uses the L1 norms of derivatives up to any fixed integer >2 to bound the inverse Fourier L1 norm (inside the unit ball directly, outside by integration by parts in a largest coordinate). Derivatives of the scaled cutoff cost <=C, and all powers of sqrt(sigma)|eta| and sqrt(sigma)|w| are absorbed by reserving a fixed fraction of the Gaussian after completing squares. The eta Gaussian integral costs sigma^-1. Multiplication by the phase exp(-i sigma eta.(a-b)/2) translates the representing measure and does not increase its norm. Completing squares in a-y and summing the two full reciprocal lattice Gaussian series gives the claimed factor P=C sigma^-1(1+kappa/sqrt(sigma))^4 and the spatial distance gain. These estimates also show holomorphy into the Banach algebra by locally convergent Taylor series; every fixed eta derivative has local uniform Gaussian domination. 

For the measure-valued Bargmann step, let a_alpha(y) be the coefficients in the unnormalized monomial basis. Cauchy on the polydisc with radii max(1,sqrt(alpha_j/(2 epsilon))) bounds sqrt(alpha!)||a_alpha|| by C omega(y)(2e epsilon)^(|alpha|/2). Hermite functions of each index have fixed Schwartz seminorms growing at most polynomially in |alpha| (oscillator raising and lowering plus Sobolev embedding). Thus the variation measures of a_alpha, multiplied by sqrt(alpha!) and a suitable polynomial bound, sum to a positive measure nu_y of mass <=C_N omega(y), simultaneously dominating every u-dependent measure in the window and its fixed derivatives after extracting <u>^-N. This is not a deduction from pointwise-in-u norm alone. The phase factor from the input conjugation only reflects the measure. For the output sector kernel, inverse eta Fourier transformation gives the convolution of the spatially weighted LP kernel and the inverse sector cutoff, whose L1 norms are uniformly bounded. For the complement, eta is separated from the output support by cR; Gaussian frequency decay and integration by parts give the uniform exp(-cR²)<x-y>^-N<w>^-N bound. 

In the localized Schur estimate the kernel after input weight extraction is bounded by W_omega(x0) times an integral in y of <x-y>^-N'<t-y>^-N' times a translated convolution of the common positive measure of uniformly bounded mass with b_j. For a fixed output x, integrate t first, discarding the t-y factor, then y. For fixed t, integrate x first, discarding the x-y factor, then y. Both integrals are uniformly bounded; dependence of the measure on y is harmless. Peetre ratios absorb the fixed input and output spatial weights because x stays on its unit cube. Hölder on the cube sums is applied to positive tau powers and is valid when tau<1. The comparison of polynomially damped spatial supremum with convolution of the unit-neighborhood supremum follows by averaging on the unit ball of a near-maximizer; translated lattice summation is finite. Thus the argument actually establishes (9)--(10), not an unjustified p<2 variable-window Bessel theorem.

The giant-line factors have an exact one-sided exponential measure for nonzero real offset (total variation 1/|offset|), or a compactly supported smooth scaled multiplier on the selected high coordinate sector (inverse Fourier L1 bound C/R). Each group uses the cheaper of the line and individual-point factors. The simultaneous far-lattice line cover cost C kappa/D is independent of total support. Canonical products are controlled by the square sum of the coefficient norms, using cancellation of the linear term in (1-u)e^u in the convolution algebra. Fixed powers and a small-cost cutoff give the stated residual envelope. The padded potential level estimate is valid for each lambda by choosing D comparable to (R+kappa+1)/lambda; integrating lambda^(M_G alpha-1) times the inverse level and its logarithm is finite exactly when M_G alpha>1. The exact partition at r=lambda_0 R and k=kappa/lambda_0 has giant groups of size >=cR²/h_R, two low components with small Gram cost at fixed sigma_0, and t=O(ell_R) high tiers. For high tier sigma_i=sigma_0/t the normalized grid and counts are unchanged under the common contraction. The stated T_i bound, J_i<=N_i/m_i, and sqrt(m_i)>=c R²/ell_R^b give spatial cap <=C N_i R^-2 ell_R^(2b+6). No small-density assumption is used after the high-tier contraction. Summing the exponents C_1 sigma_i costs <=3 C_1 sigma_0, not t times a fixed parameter. On the branch sum b_i+a_G<1, expand 1-prod(1-f_i) into nonempty products: the sum of coefficients is <=exp(C sum b_i+C a_G)-1 and every exponent is bounded by the sum of the growth exponents. The other branch uses constant 1. This gives a uniform entire envelope with exact interpolation, and the tier-count polynomial affects only the R^-2 polylog budget. The main-band budget (20) follows. The full lattice Poisson Gram lower bound and the variable-power low-band argument also check: the latter charges n M^5 and is sufficient for n kappa, because kappa^(2/3) log^5(2+kappa)<=C kappa. The stronger joint refinement below avoids that avoidable loss. I accept the exact manuscript mathematically on its stated companion scope, including the new W transfer, not external priority or the original compound question. 

## 3. Fixed-scale rank estimates and high tails

The following low-band facts remove the variable-power logarithm. Set q_z²=Q_(lambda A)(lambda(y+i eta)) at any fixed sufficiently small Fock parameter, lambda>0 fixed. Standard Fock submean and trace give int q_z² dy deta<=C n and
\[
 Q(x)=\int\langle x-y\rangle^{-K}q_z^2\,dy\,d\eta,
 \quad q_z^2\le C\langle x-y\rangle^K Q(x),\quad \int Q\le Cn
\]
for fixed K>2 (use the unit phase ball at z). The fixed-power exact minimum residual window has all fixed Schwartz seminorms <=C_M q_z^M, by the stronger Fock norm estimate in A96 Section 4. For p>=1, pair with S using U(x)=int <x-t>^-N |S(t)|dt, N>2, and the output packet using arbitrary spatial decay and frequency Gaussian. Choose M>=2+2beta, extract Q(x)^beta from q^(M-2) by submean, retain q² for the phase integral (or use A19 equation (8) with fixed powers). The resulting bound is C Q(x)^(1+beta) U(x). Cap by the true LP output estimate |Delta_R S|<=C M_HL S for p>1; for p=1 use the local unit-cube L1 output bound C||<t-x0>^-N S||_1 and the analogous local packet bound with the same U_x0. Since the cube integral/sum of the moderate Q is <=Cn, cap min(1,Q^(1+beta))<=Q^beta and apply critical Hölder. More explicitly for the Banach case one can use the cube Lp bound for all p>=1, by the weighted LP L1 kernel; in the packet pairing use ordinary Hölder with the same weighted input, retain phase q², and use <x0-y> ratios. Q(x0) is comparable throughout the unit cube. This yields
\[
 \|\Delta_R S\|_\tau\le C n^\beta\|S\|_p,\quad R\ge1.       \tag{R}
\]
For 0<p<=1 the same bound follows directly from A19's band-local self-absorption, exact blob 2eef6e10ac70718e821274a396da25e07f51c493, (7),(11),(12): on Qtilde_r<1 use Qtilde_r^(A/p) with A/p>=beta; on Qtilde_r>=1 cap by sup_u|Delta_u S|. Both controlling functions have H^p-to-L^p bound and int Qtilde_r<=Cn. This is valid for the present full planar span k=d=2 and does not use a positive Lp convolution of |S| below p=1.

Here is a separate high-tail argument used also for the new Hardy bound. For fixed K_0>2 put
\[
 w_*(x)=\sup_{y,\eta}\langle x-y\rangle^{-K_0}q_z^2.
\]
It lies in [0,1] and int w_*<=Cn by submean and convolution of the fixed-radius spatial supremum as in the previous direct-supremum review. The established absolute rank/lattice cutoff (A117/A76, used with fixed lambda in A96's direct manuscript section 4.2) gives q_z²<=C exp(-cR²) at |eta|>=c'R when R>C_* L. Retain one half of a fixed high power q^M for this bound, extract w_*^beta from the other half (M/4>=beta). Off the enlarged annulus use the output packet exp(-cR²) and extract w_*^beta directly. In the p>=1 pairing use the weighted cube input as above, and in the Hardy pairing use the fixed-scale grand maximal in Section 4 below, where modulation costs only a polynomial (1+|eta|)^N. All spatial polynomials are absorbed by uniform rapid output decay; frequency integration costs a fixed polynomial in R, absorbed by the Gaussian. Critical Hölder yields
\[
 \|\Delta_R S\|_\tau\le C e^{-cR^2} n^\beta\|S\|_{X_p},\quad R>C_* L.       \tag{T}
\]
The same argument for the complement of any main annulus, without the absolute cutoff, gives its exponentially small contribution for all R>=2. For p>=1 the spatial supremum of w_* on unit cubes is still integrable/summable by the moderation of w_*. These estimates are independent of kappa, n, diameter, and width after normalization.

For p>=1 combine (R),(T) with the accepted A96 main band bound (9),(20), which costs n R h_R^(3/2) after multiplication by R^s, in the range C kappa^(1/3)<=R<=C_* L. Its leakage budget n kappa² exp(-cR²) is <=C n exp(-c'R²) in that range. Below the main range the geometric dyadic sum of n R² is <=C n kappa^(2/3); (R) on all retained bands gives the alternative n L². On descending dyadics from C_* L, R h_R^(3/2)<=C L h_L^(3/2) 2^-j(1+j)^(3/2) with summable positive beta tau power. This proves B_Leb. The earlier homogeneous coarse Lebesgue theorem costs O(n), preserving the minimum. No growing residual power is needed in the low bands.

## 4. Hardy-safe pointwise transfer with scale-aware spatial padding

We next give the new scalar (not W-norm) transfer for p<1. In fact it applies to all Hardy p<=1. Fix sufficiently large integer N depending on p. For S in H^p use the fixed-scale grand maximal
\[
 M_N S(x)=\sup_{\phi:\|\phi\|_N\le1}|\langle S,\phi(\cdot-x)\rangle|,
 \quad \|\phi\|_N=\max_{|\alpha|\le N}\sup_u\langle u\rangle^N|\partial^\alpha\phi(u)|.
\]
This is bounded H^p to L^p by the standard grand maximal characterization (only scale one is needed). Alternatively check atoms: for radius <=1 use Taylor cancellation to order floor(2(1/p-1)) and spatial decay, bounding the pairing by C r^(2-2/p+k+1)<x-center>^-N; for radius r>1, bound inside twice the ball by C r^-2/p and outside by C r^(2-2/p)<x-center>^-N. Both L^p integrals are uniformly bounded with N sufficiently large, and p-subadditivity and atomic decomposition give the result. The translation inequality M_N S(y)<=C <x-y>^N M_N S(x) follows by translating the test seminorm. Measurability follows by taking a countable dense family of tests, or the grand maximal theorem. Also F(x)=sup_(R dyadic>=1)|Delta_R S(x)| satisfies ||F||_p<=C||S||_(H^p) by the usual scaled grand maximal characterization. No arbitrary variable-window H^p Bessel or Lp convolution estimate is used.

Suppose an exact residual on the enlarged annulus J_R={cR<=|eta|<=CR} satisfies the scalar growth estimate |f_(y,eta)(w)|<=C omega_R(y) exp(epsilon |w|²) for fixed sufficiently small epsilon. Inverse ordinary Bargmann has Schwartz seminorms <=C_N omega_R(y) by the same Hermite coefficient argument as Section 2. Its modulated translated pairing with S is bounded by C (1+|eta|)^N omega_R(y) M_N S(y). This loses a fixed polynomial in frequency, which will be absorbed geometrically, not by growing a Fock contraction.

Choose the smooth dyadic resolution in Gevrey class 2, K_R=R² K(R .), |K(v)|<=C exp(-c sqrt(|v|)), as in A96. The synthesis window
\[
 \gamma_{R,\eta}(u)=\int K_R(a)g(u-a)e^{-i\eta.a}\,da
\]
has both a spatial bound C[exp(-c|u|²)+exp(-c sqrt(R|u|))], by splitting at |a|=|u|/2 and using the L1 kernel tail, and a frequency bound C exp(-c dist(eta,supp phi_R)²), by the Fourier Gaussian integral. Their geometric mean, with reserved spatial decay for all polynomial factors, yields a product bound C w_R(u)^2 exp(-c' dist²), where
\[
 w_R(u)=\exp[-a\min\{|u|^2,\sqrt{R|u|}\}],\qquad \int w_R\le C
\]
for sufficiently small fixed a. In particular, {w_R>=exp(-u)} is contained in the ball of radius C(sqrt(u)+u²/R). The scale in the Gevrey tail matters: the padding at polynomially small levels is only O(sqrt(log R)), not log² R.

By exact STFT synthesis on J_R and the translated grand maximal inequality, integration over eta costs <=C R^D, D=N+2. The remaining y integral of w_R(x-y)^2 omega_R(y) is bounded by C V_R(x), V_R=sup_y w_R(x-y)omega_R(y). For eta outside J_R use the exact fixed-power minimum residual and the leakage bound from Section 3 (J_R chosen with proportional margin around supp phi_R). Thus
\[
 |\Delta_R S(x)|\le C M_N S(x)[ R^D V_R(x)+e^{-cR²}w_*(x)^\beta].
\]
The complement bound follows by extracting w_*^beta from q^M, absorbing its polynomial spatial ratio, and integrating the off-annulus Gaussian against (1+|eta|)^N. All integrals are justified first for finite Schwartz sums by the uniform window bounds and Gaussian frequency tails. Cap the true output by F(x) and use min(1,a+b)<=min(1,a)+b. Critical Hölder reduces the nonleakage block budget to
\[
 \int \min(1,C R^D V_R(x))^\alpha\,dx,\qquad \alpha=1/\beta.                 \tag{H}
\]
The leakage costs at most C n exp(-cR²) after adjusting c. This is the only new transfer loss, a polynomial threshold inside a capped spatial supremum.

## 5. Geometry at that polynomial threshold

Work at R>=C kappa^(1/3), large R, with the exact A96 partition reviewed in Section 2. Constants absorb its fixed scale change. Let ell=ell_R, h=h_R. The giant groups have m_i>=cR²/h in O(R) balls. Let psi(y)=C inf_j[Phi_(D_j)(y)+C' kappa/D_j], D_j=2^j C_0(R+kappa+1), the padded whole-span potential of A35/A96 before padding. The affine factors of A96 have scalar coefficient-square cost <=psi(y) (choose the first cutoff within twice the infimum). For small psi use the scalar version of the inverse-Taylor canonical-product lemma of A14, [sector-frozen-measure-algebra-agent14.md](sector-frozen-measure-algebra-agent14.md), Section 3. For completeness, on |w|<=c/sqrt(psi) the product P=prod(1-ell_j)e^(ell_j) and its inverse are uniformly bounded by the log series. Truncate the Taylor series of P^-1 at total degree floor(c_epsilon/psi), using Cauchy on complex lines. The residual 1-P times this polynomial (meaning 1-PQ) is exactly 1 at the zeros of P, exponentially small on half that ball, and bounded outside by C exp(-c_epsilon/psi)exp(epsilon|w|²/2) by the global product estimate and log_+ t<=t². Taking the degree constant and small-cost threshold sufficiently small leaves a reserved Gaussian exponent outside. For large psi use 1. Thus the giant envelope can be chosen
\[
 a_G(y)=\min(1,C e^{-c/\psi(y)}).
\]
There is also a whole-plane exterior bound a_G(y)<=C exp(-c dist(y,A_G)/(R+kappa+1)): for distance much larger than R+kappa+1 take a dyadic D comparable to that distance but smaller than every group-center distance (the group radius is O(R)), so Phi_D=0 and psi<=C kappa/D. For the other distances enlarge C. For empty giant groups take residual and envelope zero. The countable cutoff choice is measurable and psi>0 for nonempty finite support. 

For each non-giant component use the scalar Gram residual of A96 (15)--(16), with b_i(y)=min(1,P_i exp(T_i-c_0 sigma_i R²-c_1 sigma_i dist(y,A_i)²)). The sum of growth exponents is small because the t high tiers have sigma_i=sigma_0/t and two low components have sigma_0. The exact union residual 1-(1-f_G)prod_i(1-f_i) on the branch a_G+sum b_i<1, and 1 otherwise, has uniform growth C omega_R exp(epsilon|w|²), omega_R=min(1,a_G+sum b_i), by expanding products as in Section 2. All constants are uniform. In (H) it suffices to bound the giant contribution and the sum of each other contribution multiplied by (t+2)^{max(alpha-1,0)}, by the finite-sum power inequality, retaining the giant as a separate term. Here each contribution for an envelope a is
\[
 \int v_a^\alpha,\qquad v_a(x)=\min(1,C R^D\sup_y w_R(x-y)a(y)).
\]

**Giant level estimate.** At lambda in (0,1) put u=log(C R^D/lambda) (take C>=e). If v_G(x)>lambda then for some y, w_R(x-y)a_G(y)>exp(-u). Both factors are <=1, hence psi(y)>=c'/u and |x-y|<=P(u)=C(sqrt(u)+u²/R), with constants adjusted to absorb the fixed prefactor in a_G. For lambda>=exp(-sqrt R) we have u<=C sqrt R at large R and P(u)<=C sqrt(u)<=R. Choose a dyadic D_j comparable to (R+kappa+1)u, with its constant sufficiently large that the exterior cost in psi is <=c'/(2u). By the infimum definition Phi_(D_j)(y)>=c''/u. Therefore the x level set lies in {Phi_(D_j,P(u))>=c''/u}. The capped padded potential lemma (A) of [A25's square/profile note](square-profile-and-integrated-shell-agent25.md) gives
\[
 |\{v_G>\lambda\}|
 \le C\sum_i\sqrt{m_i}\,[P(u)\sqrt u+u\log(2D_j/R)]
 \le C\sum_i\sqrt{m_i}\,u[h+\log(e+u)] .
\]
This uses the exact normal-coordinate integral 2 P(u) B+4 sqrt(B), B=min(c''/u,C m_i/(R²+s²)); no untruncated m_i P(u)/R padding loss. Integrating with alpha lambda^(alpha-1)d lambda is <=C_alpha sum_i sqrt(m_i) ell[h+log(e+ell)], since u<=C ell+log(1/lambda) and all exponential moments of the needed polynomial-log integrand are finite after lambda=e^-v. For lambda<exp(-sqrt R) use the exterior bound on a_G: the level set lies in the union of n_G disks around actual nodes of radius C[(R+kappa+1)u+P(u)]. Their area is bounded by C n_G[R^6 u²+u+u^4/R²] since kappa<=C R³. Its integral against alpha lambda^(alpha-1) over that tail is O_alpha(n_G/R²), exponential decay beating all fixed powers. No diameter bound. Since sum sqrt(m_i)<=C n_G sqrt(h)/R, the giant contribution is
\[
 C_\alpha(n_G/R)\sqrt h\,\ell[h+\log(e+\ell)].
\]

**Other components.** For v_i(x)>lambda the same padding bound applies and b_i(y)>exp(-u), so d(y,A_i)²<=(T_i+log P_i+u-c_0 sigma_i R²)/(c_1 sigma_i). If the numerator is negative the level is empty. For either low component T_i+log P_i<=c_0 sigma_i R²/2 with fixed sigma_i, so nonempty levels require u>=cR². Bound the level area by n_i disks of squared radius O((T_i+log P_i+u)/sigma_i+P(u)²), a fixed polynomial in R,u; integrating the exponential lambda tail gives O(n_i/R²). For a high tier cover A_i by J_i<=N_i/m_i balls of radius C R. The level area is at most
\[
 C J_i[R²+(T_i+\log P_i+u)/\sigma_i+P(u)^2].
\]
Its layer integral costs at most C_alpha J_i[R²+(T_i+log P_i+C ell)/sigma_i+C ell+C ell^4/R²]. With T_i<=C[sqrt(m_i)ell^(b+2)+m_i t ell^(2b+4)/R²], sigma_i^-1=O(t), log P_i=O(ell), and sqrt(m_i)>=c R²/ell^b, this is <=C_alpha N_i R^-2 ell^(2b+6) (enlarge the fixed exponent by a constant if necessary). Summing over the disjoint tiers and multiplying by (t+2)^max(alpha-1,0) costs <=C_alpha n/R; the spare inverse power of R absorbs every fixed logarithmic exponent. Thus (H) is bounded by
\[
 C_{p,s}\frac nR\,\ell_R\sqrt{h_R}[h_R+\log(e+\ell_R)] .                    \tag{H1}
\]
Bounded R follows from (R) with an enlarged constant. The proof uses the same fixed small subcubic density as A96; the arbitrary critical constant is not claimed.

## 6. Dyadic summation and exact scope

On the main dyadic range C kappa^(1/3)<=R<=C_* L, multiplication by R^s gives budget n R ell_R sqrt(h_R)[h_R+log(e+ell_R)]. For R on descending dyadics from C_* L, ell_R<=C ell_L, h_R<=C(h_L+j), and R<=C L 2^-j; consequently the ratio to the last displayed term at L is at most C 2^-j(1+j)^(3/2), with summable beta tau power. The low frequencies cost n kappa^(2/3) by (R), and (T) bounds the tail. Using (R) on the entire retained range gives the independent alternative nL². This proves B_Har. To obtain the uniform density order put t=L/kappa<=1: t log(e+1/t)^(3/2) and t sqrt(log(e+1/t)) are bounded, ell_L<=log(2+kappa), and kappa^(2/3)<=kappa. 

For fixed nonresonant Hardy p<1 the earlier coarse lattice bound (A23, blob 7c2e8cd609cb266164ba944fdd918ab1145a64dc, as used in A96 density-sensitive theorem) costs C_p n[log(2+kappa)+delta_p^-1], delta_p=min(1,dist(2(1/p-1),Z))>0, dominated by C_p n kappa^(2/3). For the alternative nL² use the minimum of the A19 real-center coarse budget C_p n log(2+n) in d=2 and the A23 lattice coarse budget; both available bounds imply <=C_p n L². For p>1 use A14's O(n) coarse theorem. At resonance only the inhomogeneous fine statement survives; the earlier A18 fixed-budget obstruction is not contradicted. The exact mixed-width and anisotropy questions, external priority, and removal of the final logarithms in Hardy remain unresolved.

Pinned inherited inputs: A96 W residual 7fa2b7a9cc937275d77c2e030a5dbe80fff9dded; corrected direct supremum/Hilbert b89173f84fe67a95d3ce520a54cd132d9fe591f5 and full conditioning 5091d95c06c59fc85a4c38414f44455f9e40cdd9; A35 whole-span line potential 6f394a99cdbabf7238b92b01ab05c8fba7a7116c; A117 rank cutoff and A76 lattice cutoff 41a10770117e954abdf5b315273b52d6d1073c8f and 3367204f6709738f4785f8345405c16770a02346; A19 two-band Hardy trace 2eef6e10ac70718e821274a396da25e07f51c493; A14 sector canonical inverse Taylor f5c7cdefa1b6f3e3b079b8274d19c79e6aad9b91, rank/coarse Lebesgue d498bd4257adaab2c28477247e24f770a81c19f3; A25 capped padded potential 26008010d4b661fb15e8e2c057cbafee4f0b5b9e. A19/A14 coarse and rank inputs are inherited at their stated scopes, not newly formalized. Review requests: check the scaled spatial Gevrey padding, polynomial Hardy threshold and all-plane layer estimates, not another repetition of the W sign check. The new inequalities are analytic and not full Lean theorems.
