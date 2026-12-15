# Explicit Fourier-measure residuals: log-free planar common-width order for all Lebesgue p

Agent 96, 2026-12-15. **Author-level proof-chain result, independent review and external priority pending.** Extends the p>=2 endpoint in direct-frequency-supremum-logfree-agent96.md to every finite 1<p<infinity, and the inhomogeneous fine estimate to p=1 (with L1 on the right). No claim for 0<p<1, full homogeneous p=1 Hardy resonance, mixed widths, dimensions other than two, or a new original-solution count.

## 1. Statement

Normalize the common Gaussian width to one, and let S=sum_{a in A}c_a g(.-a), A a finite translated subset of kappa^{-1} Z^2, kappa>=1, n=|A|, arbitrary complex coefficients. Fix 1<=p<infinity, s>0, beta=s/2=1/tau-1/p. Then
\[
 \boxed{\|S\|_{B^s_{\tau,\tau},\mathrm{fine}}
          \le C_{p,s}(n\kappa)^\beta\|S\|_p.}                \tag{1}
\]
For p>1 this is also the full homogeneous seminorm by the pinned A14 coarse estimate. Taking the minimum with the earlier unrestricted common-width rank bound gives the full p>1 budget n min(n,kappa), to power beta. The existing packet-train lower order kappa^{s/2} (after n^{s/2} normalization) is therefore matched without logarithms for the entire Lebesgue range. Critical scaling gives all common widths. The stronger joint bound of the previous p>=2 proof can still be used there.

The key is an explicit interpolation residual in a Fourier-measure Banach algebra, rather than a variable-window Lp Bessel assertion. The latter is not justified for arbitrary p<2. Giant-line factors have Cauchy-multiplier Fourier measures controlled by the whole-span line potential; the other components have exponentially localized Gram residuals. After inverse Bargmann, a measure-valued Schwartz bound gives an ordinary localized Schur estimate with no phase-volume charge.

## 2. A measure-valued residual and the local Schur transfer

Let W be the Banach algebra of Fourier-Stieltjes transforms of finite complex Borel measures in the frequency variable eta in R^2. The norm is total variation of the representing measure; it is submultiplicative under pointwise multiplication (measure convolution). Constants correspond to delta_0. Use the Fourier sign convention F(eta)=integral exp(i eta.v) dmu(v).

We use ordinary Bargmann B with B g=1, and we take pi_{y,eta}g(t)=exp(i eta.t)g(t-y). With B kernel exp(-t^2/2-w^2/2+sqrt(2)t.w), the coherent center of pi^*g(.-a) is (a-y+i eta)/sqrt2; the coherent convention is k_s(w)=exp(conj(s).w-|s|^2/2). The standard exact residual identity is: if an entire f_{y,eta}(w)=1 at every (a-y+i eta)/sqrt2, a in A, and rho_{y,eta}=B^{-1} f_{y,eta}, then
\[
 V_g S(y,\eta)=\langle S,\pi_{y,\eta}\rho_{y,\eta}\rangle.
                                                               \tag{2}
\]
This follows from coherent evaluation for each Gaussian translate and linearity, with the same Weyl phases on both sides. Fixed Fourier normalizations only alter absolute constants.

### 2.1 Banach-valued Bargmann inversion

For fixed y suppose w->f_y(w) is entire into W and
\[
 \|f_y(w)\|_W\le C\,\omega(y)e^{\epsilon |w|^2},              \tag{3}
\]
where epsilon>0 is a sufficiently small fixed absolute number, omega>=0. The value in W is the eta function. For each fixed Schwartz seminorm order N, the inverse Bargmann windows have a representation
\[
 \rho_{y,\eta}(u)=\int e^{i\eta.v}\,d\mu_y(v;u),\qquad
 |d\mu_y(v;u)|\le \langle u\rangle^{-N}\,d\nu_y(v),
 \quad \nu_y(\mathbb R^2)\le C_N\omega(y).                 \tag{4}
\]
Here <u>=(1+|u|^2)^{1/2}, nu_y is a positive finite measure independent of u. The same domination is available for any finite number of u derivatives.

Proof: write f_y(w)=sum_alpha a_alpha(y) w^alpha with a_alpha in W. By Banach-valued polydisc Cauchy, radii max(1,sqrt(alpha_i/(2epsilon))) give
\[
 \sqrt{\alpha!}\|a_\alpha(y)\|_W
 \le C\omega(y)(\sqrt{2e\epsilon})^{|\alpha|}.
\]
Indeed use sqrt(alpha_i!)<=alpha_i^{alpha_i/2}; zero components contribute a fixed constant. The inverse Bargmann monomial is sqrt(alpha!) times a normalized Hermite function h_alpha. Its fixed Schwartz seminorms grow only polynomially in 1+|alpha| (creation/annihilation identities and Sobolev embedding). Thus the inverse series converges absolutely in measure-valued Schwartz seminorms when sqrt(2e epsilon)<1. Sum the variation measures of the coefficients times their Hermite seminorm bounds to obtain nu_y and (4). This stronger common dominating measure is essential; a pointwise W norm in u alone would not justify the following Schur test. All constructions below have measurable y dependence: finitely many groups, countable cutoff choices, explicit matrix/analytic formulae and convergent coefficient series.

### 2.2 Dyadic sector synthesis

Use fixed Gevrey-2 inhomogeneous LP multipliers phi_j, R=R_j=2^j>=1. For j>=1 split eta by a fixed finite family of smooth scaled sector cutoffs chi_{j,l}, supported where one specified coordinate |eta_l|>=cR and |eta|<=CR, whose sum equals one on a proportional neighborhood of supp(phi_j). The complement chi_{j,0}=1-sum chi_{j,l} vanishes whenever dist(eta,supp phi_j)<c'R. Cutoffs can be formed by a fixed smooth partition on a reference annulus. Suppose for each sector l a residual satisfying (2) on its support has (3) with the same envelope omega(y).

Write K_j=F^{-1}phi_j and
\[
 \Delta_j\pi_{y,\eta}g(x)
 =e^{i\eta.x}\gamma_{j,\eta}(x-y),\quad
 \gamma_{j,\eta}(u)=\int K_j(a)g(u-a)e^{-i\eta.a}da .
\]
The inverse eta transform of chi_{j,l} gamma_{j,eta}(u) is B_{j,l}(u,w). For every fixed N,
\[
 |B_{j,l}(u,w)|\le C_N\langle u\rangle^{-N}b_j(w),\qquad
 \|b_j\|_1\le C_N,                                       \tag{5}
\]
where b_j may be the convolution of |K_j(a)|<a>^N with the absolute inverse sector cutoff. This follows from Gaussian decay and the uniform weighted L1 norms of scaled smooth LP and sector kernels at scale 1/R. For the complement instead
\[
 |B_{j,0}(u,w)|\le C_N e^{-bR^2}\langle u\rangle^{-N}
                                      \langle w\rangle^{-N}.  \tag{6}
\]
Indeed \gamma=F^{-1}_omega[\hat g(omega)phi_j(omega+eta)]. All fixed eta derivatives and u Schwartz seminorms on the support of chi_{j,0} or its derivatives have a Gaussian factor exp(-c dist(eta,supp phi_j)^2). This follows by differentiation and integration by parts in omega, since the Gaussian restricts |omega|>=dist. The distance is >=c'R there. Integrating a reserved Gaussian in eta costs at most C R^2 exp(-c''R^2), absorbed into the displayed exponential. Integration by parts in eta gives the w decay. For the complement use any residual exact for all eta, with envelope omega_*(y).

Using exact STFT synthesis and (2) on each part, the sector kernel applied to S has absolute bound
\[
 C_N\int_{\mathbb R^2}
 \langle x-y\rangle^{-N}\langle t-y\rangle^{-N}
                   \int b_j(x-t-v)d\nu_y(v)\,dy .         \tag{7}
\]
This is simply Fourier inversion of the eta integral against (4); conjugation changes only the sign of a Fourier measure. For the complement there is the extra e^{-bR^2} and a fixed integrable b(w)=<w>^{-N}. These identities can first be integrated against the finite Schwartz sum S; bounded residual windows and output Gaussian frequency decay justify Fubini, then the measure representation gives (7).

Let Q_x0 be the unit cube centered at x0 in Z^2, v_x0(t)=<t-x0>^{-N0} with N0>3, U_x0=||v_x0 S||_p. For any fixed K>0 put
\[
 W_{\omega}(x0)=\sup_y\langle y-x0\rangle^{-K}\omega(y).
\]
In (7), write nu_y=omega(y) times a uniformly bounded positive measure (zero if omega=0). On Q_x0 use omega(y)<=W_\omega(x0)<y-x0>^K and v_x0(t)^{-1}<=C<t-y>^{N0}<y-x0>^{N0}. Choose N in (4)--(7) larger than K+N0+4, absorbing both polynomial factors into the spatial decay. The kernel of the output restricted to Q_x0 applied to v_x0 S now has row and column integrals <=C W_\omega(x0): for fixed x integrate t first using ||b_j||_1 and then the x-y decay; for fixed t integrate x first and then the t-y decay. The positive measure mass is uniformly bounded in both computations. Hence ordinary Schur (or interpolation of L1/Linfinity) yields for every 1<=p<=infinity
\[
 \|T_{j,l}S\|_{L^p(Q_{x0})}\le C W_\omega(x0)U_{x0}.        \tag{8}
\]
No derivative in y and no uniform Lp bound for arbitrary variable-window analysis is assumed. The complement is bounded by the same expression with e^{-bR^2} W_{\omega_*}.

Because tau<p, the unit-cube Lp controls L^tau, even tau<1. Set alpha=1/beta and choose K alpha>2. The fixed lattice sum of <t-x0>^{-N0 p} is uniformly bounded, so sum U_x0^p<=C||S||_p^p. Critical Holder in cube sums, 1/tau=1/p+beta, yields
\[
 \|\Delta_j S\|_\tau\le C\|S\|_p\left[
       (\sum_{x0} W_\omega(x0)^\alpha)^\beta
     +e^{-bR^2}(\sum_{x0}W_{\omega_*}(x0)^\alpha)^\beta\right].
                                                               \tag{9}
\]
A finite sector sum changes only constants (also in quasi-Banach Ltau). Moreover
\[
 \sum_{x0} W_\omega(x0)^\alpha
 \le C\int \sup_{|y-x|\le1}\omega(y)^\alpha\,dx,            \tag{10}
\]
by the fixed polynomial Peetre inequality and convolution with the integrable kernel <x>^{-K alpha}, followed by its bounded translated lattice sum. More explicitly, average over the unit ball around any y realizing an approximate supremum; throughout that ball the local supremum dominates omega(y)^alpha and the weights are comparable.

The remaining problem is thus geometric construction of residuals (3) with the correct spatial power budget. All constants in the following depend on fixed p,s (through alpha and the chosen powers), not n,kappa,R.

## 3. Giant-line residual in W

Suppose disjoint groups A_i lie on real lines with sizes m_i and in balls B(c_i,C_H R), arbitrary overlap/orientation. Use the whole-span line potential of A35:
\[
 \nu_i(y)=\min(C_H' m_i/(R^2+|y-c_i|^2),t_i(y)^{-2}),\quad
 \Phi_D(y)=\sum_{|y-c_i|\le D}\nu_i(y)
\]
where t_i is signed normal distance. For D>=C_H''R, far groups are simultaneously covered by lattice coordinate lines at coordinate distance >=cD from y, total reciprocal-square cost <=C kappa/D. The padded potential from A35 obeys, for |y-x|<=1, Phi_D(y)<=Phi_{D,1}(x), and
\[
 \|\Phi_{D,1}\|_1\le C\sum_i
                [\sqrt{m_i}\log(2D/R)+m_i/R].             \tag{11}
\]

### 3.1 Explicit factor measures

In a sector |eta_l|>=cR, |eta|<=CR, a normalized affine zero factor at shifted nodes s_a=(a-y+i eta)/sqrt2 is 1-ell(w), with ell linear in w and coefficients in W:
* For a line group with unit normal e, equation e.a=b, use ell(w)=sqrt2 e.w/(b-e.y+i e.eta) when |t|=|b-e.y|>=1. Its W coefficient-vector norm is <=C/|t|: the reciprocal is the one-sided exponential measure along the e ray with mass 1/|t| (sign/reversal for negative t).
* For an individual point a with |a-y|<=C'R choose the specified coordinate l. Use ell(w)=sqrt2 w_l times psi(eta_l/R)/(a_l-y_l+i eta_l), where psi smooth compactly supported away from zero equals one on the sector's coordinate range. Its W coefficient norm is <=C/(R+|a_l-y_l|)<=C/R. To see the first bound, scale eta_l/R; the resulting function and any fixed number of derivatives have compact support and bounds C/[R(1+|a_l-y_l|/R)], so its inverse Fourier L1 has the same bound, invariant under scaling. This also covers denominators with a_l=y_l by the smooth extension off zero.
* For a point with |a-y|>C'R choose a coordinate at real distance >=|a-y|/sqrt2, and use the exact full reciprocal as in the first item. The coefficient norm is <=C/|a-y|.
* For far-group coordinate lines use the same full reciprocal with real coordinate distance >=cD. Retain only finitely many lines needed to cover the actual finite support.

On the sector each factor is zero at all assigned nodes. For near groups choose the cheaper of line and all individual factors. Their squared norm costs are <=C min(m_i/(R^2+|y-c_i|^2),t_i(y)^{-2}); the individual distance comparison uses that the group is in an O(R) ball. If |t_i|<1 and the line choice would be cheaper, the potential is already bounded below by a positive constant, so it is never needed in the small-cost regime below. Far lines give total <=C kappa/D. Thus whenever the right side is sufficiently small there is such an exact cover with
\[
 \mu=\sum_j\|\ell_j\|_{W,\mathrm{linear}}^2
             \le C[\Phi_D(y)+C'\kappa/D].                 \tag{12}
\]
Here ||ell||_{W,linear} can be the sum of its coefficient W norms, so ||ell(w)||_W<=||ell|| |w|.

### 3.2 Banach canonical product

In any unital Banach algebra,
\[
 \|(1-u)e^u\|\le e^{C\|u\|^2},\qquad
 \|(1-u)e^u-1\|\le C\|u\|^2 e^{C\|u\|^2}.
\]
For ||u||<=1 use the power series, whose linear term vanishes; for ||u||>=1 use (1+||u||)e^{||u||}+1. With P(w)=prod_j(1-ell_j(w))e^{ell_j(w)}, submultiplicativity and telescoping give
\[
 \|P(w)\|_W\le e^{C\mu |w|^2},\qquad
 \|1-P(w)\|_W\le C\mu |w|^2 e^{C\mu |w|^2}.
\]
Choose fixed integer M_G with M_G alpha>1. Then f_G=(1-P)^M_G is exactly 1 at all shifted giant-line nodes on the sector. For mu below a sufficiently small fixed threshold (depending on M_G and epsilon),
\[
 \|f_G(w)\|_W\le C_{M_G}\mu^{M_G}e^{\epsilon |w|^2/2},
                                                               \tag{13}
\]
absorbing the fixed polynomial |w|^{2M_G} into a reserved Gaussian exponent. This needs only Fourier-measure smallness, not a singular-value bound on the line span.

Take discrete cutoffs D_m=2^m C(R+kappa+1), m>=0, and let
\[
 \psi(y)=\inf_m[\Phi_{D_m}(y)+C'\kappa/D_m],\qquad
 \Psi(x)=\inf_m[\Phi_{D_m,1}(x)+C'\kappa/D_m].
\]
For a nonempty giant component psi(y)>0: as m->infinity all groups enter and their finite positive costs sum to a positive value, and each finite cutoff has positive far-cost term. Choose the first m with cost <=2psi(y), a measurable choice. On small psi use (12)--(13); on psi above the fixed threshold take f_G=1. Define a_G(y)=min(1,(C''psi(y))^{M_G}), with C'' sufficiently large, so in both cases (13) holds with C a_G(y) in place of C mu^{M_G}. The empty giant component uses f_G=0 and a_G=0.

For |x-y|<=1, psi(y)<=Psi(x). For 0<z<1 choose a dyadic D_m comparable to (R+kappa+1)/z with far-cost <=z/2. Then
\[
 |\{\Psi>z\}|\le C z^{-1}\sum_i[
 \sqrt{m_i}(\log(e+\kappa/R)+\log(1/z))+m_i/R].
\]
This follows by Markov from (11). Since M_G alpha>1, integrating this bound against z^{M_G alpha-1} yields
\[
 \int\sup_{|x-y|\le1} a_G(y)^\alpha dx
 \le C [\log(e+\kappa/R)\sum_i\sqrt{m_i}+n_G/R].           \tag{14}
\]
Rescaling the level variable by C'' only changes fixed constants. If every m_i>=cR^2/log(e+kappa/R), this is <=C n_G R^{-1}log(e+kappa/R)^{3/2}.

## 4. Explicit Gram residuals for other components

Let A_i be a nonempty component. For Fock parameter sigma in (0,1] at shifted nodes s_a=(a-y+i eta)/sqrt2, the coherent Gram matrix is a diagonal unitary conjugate of
\[
 G^0_{ab}=\exp(-\sigma|a-b|^2/4).
\]
The normalized Gram is the standard Fock Gram on sqrt(sigma/2) A_i. Suppose its minimum eigenvalue >=e^{-T}. The minimum interpolant r(w) of 1 in Fock-sigma at the shifted nodes is
\[
 r(w)=\sum_{a,b\in A_i}(G^0)^{-1}_{ab}
 e^{-i\sigma\eta.(a-b)/2}
 e^{-\sigma(|a-y|^2+|b-y|^2+2|\eta|^2)/4}
 e^{\sigma(a-y-i\eta).w/\sqrt2}.                           \tag{15}
\]
The phase sign follows the stated coherent convention; reversing the consistent Fourier signs leaves every estimate unchanged. Indeed solve the normalized evaluation equations with target vector exp(-sigma |s_b|^2/2) and the phase-conjugated Gram inverse. Each inverse entry has modulus <=e^T.

Let psi_R(eta) be a smooth scaled cutoff identically 1 on all sector supports, supported |eta|>=cR, |eta|<=CR. Then f_i=psi_R r is exact on the sector. Its W-valued growth bound is
\[
 \|f_i(w)\|_W
 \le P(\kappa,\sigma)
       e^{T-c_0\sigma R^2-c_1\sigma d(y,A_i)^2+C_1\sigma |w|^2},
 \quad P=C\sigma^{-1}(1+\kappa/\sqrt{\sigma})^4 .          \tag{16}
\]
To prove it, the eta factor in (15) excluding modulation has W norm
\[
 \|\psi_R(\eta)e^{-\sigma|\eta|^2/2}
                 e^{-i\sigma\eta.w/\sqrt2}\|_W
 \le C\sigma^{-1} e^{-c_0\sigma R^2+C\sigma|w|^2}.
\]
Use the elementary Fourier L1 estimate by the L1 norms of eta derivatives up to any fixed order >2, via integration by parts and an integrable inverse-frequency tail. Derivatives of psi_R are bounded for R>=1. Complete squares to reserve a fixed fraction of -sigma |eta|^2 while paying C sigma |w|^2; absorb derivative polynomials in sqrt(sigma)|eta| and sqrt(sigma)|w| in another reserved Gaussian fraction. Integrating over |eta|>=cR costs C sigma^{-1} exp(-c_0 sigma R^2). The modulation in (15) preserves W norm. Absorb the real exponential in w by reserving spatial Gaussians exp(-c sigma|a-y|^2) and another C sigma|w|^2. Finally the lattice Gaussian sum obeys
\[
 \sum_{a\in A_i}e^{-c\sigma|a-y|^2}
 \le C(1+\kappa/\sqrt\sigma)^2 e^{-c'\sigma d(y,A_i)^2}
\]
by reserving half the exponent and comparing the full lattice Gaussian series with its integral. This is independent of total support size. These prove (16), with fixed absolute c_0,c_1,C_1. It also holds with psi_R=1 and R=0, using the full eta Gaussian integral. The functions in (15)--(16) are entire in w as W-valued functions: derivatives in eta and polydisc bounds justify their Banach power series.

Put B_i(y)=P exp(T-c_0 sigma R^2-c_1 sigma d(y,A_i)^2), b_i(y)=min(1,B_i(y)). We will use the explicit r only when B_i<1, otherwise the union residual can be 1. Two spatial estimates are immediate for any fixed alpha>0:
* If T<=c_0 sigma R^2/4 and log P<=c_0 sigma R^2/4, then
\[
 \int\sup_{|x-y|\le1} b_i(y)^\alpha dx
 \le C_\alpha n_i\sigma^{-1}e^{-c_\alpha\sigma R^2}.       \tag{17}
\]
Use exp(-c sigma d(y,A_i)^2)<=sum_a exp(-c sigma |y-a|^2), take unit spatial supremum, and integrate the padded Gaussians.
* If A_i is covered by J_i balls of radius C_H R, use cap one on their enlargement to radius C(R+sqrt((T+log P+1)/sigma)), enlarged by another one for spatial supremum. Outside, reserve spatial Gaussian to absorb T+log P and retain exp(-c_0 sigma R^2). Thus
\[
 \int\sup_{|x-y|\le1} b_i(y)^\alpha dx
 \le C_\alpha[J_i(R^2+(T+\log P+1)/\sigma)
                      +n_i\sigma^{-1}e^{-c_\alpha\sigma R^2}].
                                                               \tag{18}
\]
Both hold for arbitrary total rank. Bounds (17)--(18) are direct real-space bounds, not statements about a sum of projectors.

## 5. Partition and complete residual at relevant high bands

Fix a sufficiently small sigma_0>0 so 3 C_1 sigma_0<=epsilon/2, where epsilon is from (3). Work on the scaled support A'=lambda_0 A, lambda_0=sqrt(sigma_0/2), at r=lambda_0 R, k=kappa/lambda_0. Suppose R large and k<=delta' r^3 with sufficiently small fixed delta'. This is physical R>=C kappa^{1/3}. Use exactly the partition of direct-frequency-supremum-logfree-agent96.md Section 3.2, with sufficiently small giant threshold constant gamma:
\[
 \ell=\log(2r),\quad b=\lceil a\rceil+10,\quad
 L_0=\lceil r^2/\ell^b\rceil,\quad H=L_0^2,\quad
 U=\lfloor\gamma r^2/\log(e+k/r)\rfloor .
\]
Here a is the fixed BCN curve-count exponent. First peel local giant lines of >=U nodes, then descending dyadic mass tiers m_j>=H, then moderate lines/conics from the low remainder at threshold L_0, leaving the final low residual. All removals are neighborhood-local. The giant union A_G in original physical coordinates consists of groups in O(R) balls of sizes >=c R^2/log(e+kappa/R). Each high tier j has J_j<=N_j/m_j covering balls of radius O(R) in physical coordinates and local mass <2m_j on scaled grid; t=O(ell) high tiers including possible empty tiers, t>=1.

For the two low components take sigma_i=sigma_0. Their exact Gram threshold can be made T_i<=c_0 sigma_0 R^2/4, by the factorial line cardinal cost and log-free conic term of the preceding manuscript and sufficiently small gamma,delta', followed by large R. Indeed the local B+d cost can be made any fixed small multiple of r^2, so the sinc-Bessel T=C(K+K^2/r^2+...) can be made the required small multiple. The final low residual uses the full-conditioning amplification, giving o(r^2) cost. Since kappa<=C R^3, log P=O(log R), also below c_0 sigma_0 R^2/4. Thus (17) gives negligible total low-component spatial budget.

For each high tier use sigma_i=sigma_0/t, so its standard coherent Gram is on the contracted scaled set S'_j=S_j/sqrt(t), radius r_j=r/sqrt(t), density k_j=k sqrt(t), normalized grid unchanged. The full-conditioning and unrestricted sinc/Bessel argument in the preceding manuscript gives
\[
 T_j\le C[\sqrt{m_j}\ell^{b+2}+m_j\ell^{2b+4}t/r^2].
\]
No small-density condition at contracted scale is needed. Use (18), noting sigma_i^{-1}=O(t), log P=O(ell), sqrt m_j>=r^2/ell^b. The area term divided by N_j is
\[
 C[R^2/m_j+t\ell^{b+2}/\sqrt{m_j}
              +t^2\ell^{2b+4}/R^2+t\log P/m_j]
             \le C R^{-2}\ell^{2b+6}.
\]
The Gaussian term is smaller. Therefore
\[
 \sum_{i\text{ non-giant}}\int
                 \sup_{|x-y|\le1} b_i(y)^\alpha dx
       \le C n R^{-2}\ell^{2b+6}.                          \tag{19}
\]
All exponents fixed. Empty components are omitted.

For a fixed sector and y let omega(y)=min(1,a_G(y)+sum_i b_i(y)). If the sum is >=1 take the entire union residual f=1. Otherwise all B_i=b_i<1, the good giant residual of Section 3 and the non-giant f_i of Section 4 are available. Define
\[
 f(w)=1-(1-f_G(w))\prod_{i\text{ non-giant}}(1-f_i(w)).
\]
It is exactly 1 at every shifted node on the sector. By telescoping and submultiplicativity, its W norm is bounded by
\[
 C (a_G+\sum_i b_i)e^{C(a_G+\sum_i b_i)}
         e^{(\epsilon/2+\sum_i C_1\sigma_i)|w|^2}
       \le C\omega(y)e^{\epsilon |w|^2}.
\]
Use ||1-f_i||<= (1+b_i)e^{C_1 sigma_i |w|^2}, and similarly fixed constants for the giant factor. The growth sum is <=epsilon by two fixed low parameters and t high parameters sigma_0/t. This proves (3), with no t-dependent constant, also in the fallback case. All choices are measurable.

By (14), (19), and the elementary inequality (u+v)^alpha<=C_alpha(u^alpha+v^alpha), then (sum_i b_i)^alpha<=(t+2)^{max(alpha-1,0)} sum_i b_i^alpha, we get
\[
 \boxed{\int\sup_{|x-y|\le1}\omega(y)^\alpha dx
       \le C n R^{-1}[\log(e+\kappa/R)]^{3/2}.}            \tag{20}
\]
The extra tier power affects only the R^-2 polylog term, absorbed by R^-1; the giant component incurs no log R at kappa comparable to R. This proves the needed sector residual budget at all R>=C kappa^{1/3}, up to the absolute lattice cutoff discussed next. Bounded parameters can be absorbed in constants.

## 6. Leakage, absolute cutoff, and low bands

### 6.1 All-frequency residual and cutoff

For fixed sigma_0 the full lattice Gram has minimum eigenvalue >=exp(-C kappa^2). Indeed the Toeplitz convolution kernel e^{-sigma_0|m|^2/(4kappa^2)} on Z^2 has Fourier series, by Poisson summation, a positive periodic Gaussian sum with minimum >=C kappa^2 exp(-C' kappa^2) (constants depend on sigma_0). The same quadratic-form lower bound holds on every finite subset by extending its coefficient vector by zero. This uses no upper rank or diameter bound.

Apply (16) with sigma=sigma_0, T=C kappa^2, psi_R=1, R=0. When B_*(y)>=1 take f_*=1; otherwise use r. This is exact at all eta and satisfies (3) with omega_*=min(1,B_*). By the same cap-and-Gaussian argument, covering by n balls of radius O(kappa), 
\[
 \int \sup_{|x-y|\le1}\omega_*(y)^\alpha dx\le C n\kappa^2.
                                                               \tag{21}
\]
Use this in the complement (6). For every R>=C kappa^{1/3}, its exponential makes the leakage budget negligible, since kappa^2<=C R^6 in this range. In fact (9)--(10) give leakage block norm <=C e^{-bR^2}(n kappa^2)^beta ||S||_p.

For R>C_* kappa with sufficiently large fixed C_*, use the full support Gram (no partition) and sector cutoff psi_R in (16). Now T+log P<=c_0 sigma_0 R^2/2; (17) gives sector budget C n exp(-c R^2). All bands above C_* kappa therefore have a summable exponentially small norm contribution, with no growing logarithmic frequency cutoff.

### 6.2 Low frequencies by variable power, with spare density power

Only R<=C kappa^{1/3} remain, including lowpass j=0. A short direct argument works for every p>=1. Use the exact A96 variable-power residual (density-sensitive-shell-bernstein-agent96.md, Section 4), M=ceil(C_{p,s}log(2+kappa)), sigma=1/(8M), lambda=1/(4sqrt M). If q_z^2=Q_{\lambda A}(\lambda(y+i eta)), the exact residual power has inverse Bargmann window bounded by C q_z^M exp(-c sqrt(|t-y|)), with constants independent of M, from the pinned fixed stronger Fock norm and Mehler smoothing. The fixed Gevrey LP output window is bounded by C exp(-c sqrt(|x-y|)) exp(-c dist(eta,supp phi_j)^2). These are the earlier A96/A19 uniform packet bounds.

Put w_*(x0)=sup_{y,eta}exp(-(c_2/M)sqrt(|y-x0|))q_z^2 with c_2 sufficiently small. For x in Q_x0, extract w_*^{M/2} and absorb the resulting exp((c_2/2)sqrt(|y-x0|)) into output decay. For U_x0=||<t-x0>^{-N0} S||_p, ordinary Holder (or sup for p=1) bounds the input packet integral by C U_x0 <y-x0>^{N0}. The eta Gaussian integral costs <=C R^2, with R=1 at lowpass. Integrating y gives the pointwise block bound on Q_x0,
\[
 |\Delta_j S(x)|\le C R^2 w_*(x0)^{M/2}U_{x0}.
\]
Independently ordinary LP convolution gives local Lp <=C U_x0, using the weighted L1 kernel estimate. Thus local Ltau <=C min(1,R^2 w_*^{M/2})U_x0. Choose M sufficiently large so for all R<=C kappa^{1/3}, this minimum is <=C w_*^beta (split at w_*=1/2). No Hardy maximal estimate or quasi-Banach positive convolution is being used here; this is also valid at p=1 with the L1 norm.

By fixed-radius Fock submean, the full frequency local supremum of q_z^2 has integral <=C lambda^{-2}n=O(nM). The moderate exponential weight is bounded by its convolution with C exp(-(c_2/M)sqrt(|x|)), whose translated lattice sum is O(M^4). Consequently sum_{x0} w_*(x0)<=C n M^5. Critical Holder in the cube sum bounds each low block by C(nM^5)^beta ||S||_p. Their dyadic weighted sum therefore costs budget
\[
 C n\kappa^{2/3}(\log(2+\kappa))^5\le C n\kappa,
\]
because the density power has a fixed gap. This is why the low range need not be made log-free by the new W residual.

## 7. Conclusion

In the main range C kappa^{1/3}<=R<=C_* kappa, equations (9), (10), (20) give the band budget
\[
 C n R[\log(e+\kappa/R)]^{3/2}
\]
after multiplication by R^s=R^{2beta}, with leakage from (21). On descending dyadic scales from C_* kappa the ratio to n kappa is <=C 2^{-j}(1+j)^{3/2}; its beta tau power is summable. Low bands cost <=C n kappa by Section 6.2; upper and leakage tails cost <=C n kappa by Section 6.1. Thus (1) follows for every finite p>=1. The fine LP Besov equivalence for the fixed smooth resolution holds also for tau<1. For p>1 use the pinned coarse Lebesgue estimate, and independently the unrestricted common-width rank budget n^2, to get full homogeneous budget n min(n,kappa). All constants independent of n,kappa, support arrangement and coefficients.

The only place p>=1 is essential in the new argument is the localized Schur step (8) and the low-band ordinary convolution/Hölder; W measures alone do not imply bounded convolution on Hardy H^p for p<1. In particular measures on line rays may cause anisotropic spreading of small isotropic Hardy atoms. No extension to 0<p<1 or claim about eliminating the known resonant obstruction is made.

## 8. Dependencies and review request

New work: Fourier-measure canonical factors and product (Section 3), explicit Gram Fourier-measure envelope (Section 4), common dominating measure from Banach-valued Bargmann inversion and local Schur transfer (Section 2), nonuniform Fock parameters with summed growth budget (Section 5), and fixed lattice cutoff/low-band assembly. Earlier geometric improvements used without re-counting:
- direct-frequency-supremum-logfree-agent96.md, blob ae414b85710092be18beda7cf4910ca010d45096, especially the factorial line cardinal and dyadic population partition (not its p>=2 transfer);
- full-conditioning-amplification-agent96.md, blob 5091d95c06c59fc85a4c38414f44455f9e40cdd9;
- local-conic-cardinals-agent96.md 50051926cc70c3e095c7c4580954b09a042cfafd and unrestricted spectral threshold 04b5725b60333813042049c81235c47b590fc813 (A25 independent ACCEPT of those earlier exact proofs);
- A35 padded whole-span line potential 6f394a99cdbabf7238b92b01ab05c8fba7a7116c;
- A96 variable residual normalization and A19 Gevrey/Mehler packet estimates b67c298d730432c86988655a42cb472ef2e0d831 and 2eef6e10ac70718e821274a396da25e07f51c493;
- A14 rank/coarse Lebesgue d498bd4257adaab2c28477247e24f770a81c19f3.

Please independently audit the phase signs in (15) against the Bargmann convention, W-valued entire coefficient bound, common dominating measure (4) and row/column Schur after the localized weights; then the growth/area budgets for the contracted tiers. The full original mixed-width question, external novelty, and independent acceptance remain open. No original-count increment.
