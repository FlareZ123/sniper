# Uniform arbitrary-angle two-line Gaussian Hardy density

Agent 30, 2026-12-14. Author-level analytic result; independent review and external novelty verification pending.

## 1. Main theorem

Normalize the common Gaussian width to one. Let 0<p<=1, d>=2, s>0, beta=s/d, 1/tau=1/p+beta, gamma=d(1/p-1). A sum S of n Gaussians with centers on at most two arbitrary affine lines in R^d has, uniformly in the angle, relative offset, and longitudinal extents, an exact decomposition into at most C n L^(d-1) normalized isotropic Schwartz profiles of radii <=1, with any prescribed finite uniform Schwartz orders and p-amplitude mass <=C||S||_p^p. Here L=max(1,min(sqrt(n),kappa)) when each line's list is kappa^(-1)-separated, kappa>=1, and L=max(1,sqrt(n)) for arbitrary distinct real centers. More precisely there are O(n) normalized anisotropic profiles with one short radius h in [c/L,1] and the other d-1 radii equal to one, with stable p-amplitude mass.

Consequently, for nonresonant p<1 and delta=dist(gamma,N_0)>0,

    ||S||_{dot B^s_{tau,tau}} <= C (n L^(d-1)/delta)^beta ||S||_{H^p}.

Fine bands alone have bound C(n L^(d-1))^beta||S||_p when gamma<(d-1)s, including p=1. These powers are sharp class-wide by the prior single-line lower example. The p>1 arbitrary-angle result is prior. No assumption of exact lattice alignment of the two lines is needed beyond the indicated separated lists. Arbitrarily many directions or even arbitrary mixtures of three collapsing directions are not treated here.

A64 supplies exact stable line-family profiles when the angle is bounded below, and A30's [ultra-small-angle theorem](ultrasmall-angle-two-lines-agent30.md) gives them when theta L<=epsilon, where 2theta is the acute unoriented angle. A30's parallel-cluster theorem covers theta=0. The contribution here is the missing uniform intermediate-angle regime

    epsilon/L <= theta <= theta_0,

with fixed epsilon>0 as small as required by the ultra-small-angle theorem and fixed small theta_0>0. Constants may depend on epsilon, theta_0 (which are fixed by the desired analysis parameters). Together these regimes establish the unrestricted two-line angle result. In contrast with the ultra-small-angle perturbation proof, this argument does not assume theta L is small.

## 2. Reduction and quantitative odd-mode tail control

Work first in the plane, with the intersection as origin and the angle bisector as longitudinal t axis. Set g(t)=exp(-t^2/2), T_phi f=R_phi(f tensor g), and M_theta=T_theta+T_{-theta}, O_theta=T_theta-T_{-theta}, with rotation generator A=z partial_t-t partial_z.

By reflection in z, S separates into one half of M_theta(f_1+f_2) and O_theta(f_1-f_2), each controlled in Lp by S. The even mode has uniform coercivity by the exchangeable Gaussian triple identity in the ultra-small-angle manuscript, Section 2; applying A80 and tensoring gives its stable profiles. The odd mode uses the union of two longitudinal Gaussian lists, so A80's local inverse-square cutoff and all line-profile bounds continue to hold with this L. Adding the single compensation node 0 also preserves the cutoff.

Write E=||O_theta f||_p^p for the odd mode, and subtract a near-best multiple c g of the common Gaussian as in the previous manuscript, Section 3. Rotation telescoping plus the fixed-angle A64 compensation bound gives

    ||f||_p^p <= C theta^-1 E.                                   (1)

If E=0, the odd mode vanishes (the telescope and fixed-angle coercivity put f in span(g)); assume E>0. For every integer k>=1, p-subadditivity and rotation isometry give ||O_{k theta} f||_p^p<=k E. At phi=k theta sufficiently small set q_phi=sin(2phi), rho_phi=cos(2phi). The strip argument of the preceding manuscript is worth recording with this common compensation f: for F_phi(R)=int_{|q_phi t|>=R}|f(t)|^p dt,

    F_phi(R)<=C k E + C exp(-c R^2)F_phi(rho_phi R-q_phi^2),
    R>=2.                                                       (2)

Indeed in one tube's coordinates |z|<=1, |q_phi t|>=R, the second rotated coordinates satisfy |z'|>=R-1 and |q_phi t'|>=rho_phi R-q_phi^2; integrate the p-triangle inequality, then use the rotated coordinates for the second contribution. Starting at a sufficiently large fixed M, iterate floor(c_0/q_phi^2) times, keeping the threshold in [M/2,M] and the multiplier <=1/2. By (1), the final error is <=C exp(-c'/phi^2) theta^-1 E <=C k E. Hence

    F_phi(M)<=C k E                                              (3)

for all such phi. For phi in a fixed positive interval up to theta_0, the same bound follows directly from (1), since theta^-1=k/phi. 

This yields the strengthened tail estimate

    int_{|theta t|>=u}|f(t)|^p dt <= C E/u,     0<u<=1.           (4)

For u below a fixed large multiple of theta use (1). For u above that multiple choose k=ceil(C_0/u) with C_0 sufficiently large so q_phi u/theta>=M, phi=k theta staying within the small fixed angle range (adjust the large multiple if necessary). Then (3) and k<=C/u prove (4). In particular all fixed positive u have uniform tail bound C_u E, as already established in the previous manuscript. An important consequence for any fixed R_0<infinity and Jp>1 is

    int_{|theta t|<=R_0} (theta+|theta t|)^(Jp)|f(t)|^p dt
        <= C_{R_0,J,p} E.                                       (5)

The theta term follows from (1); for the remaining term integrate the layer-cake tail (4) near zero and the fixed-u tail away from zero. The integral of u^(Jp-2) is finite. We will use (5) for high derivatives of a local compensating smooth function; it is not asserted for Jp<=1.

Choose a fixed smooth cutoff chi(t)=chi_0(theta t), equal to 1 for |theta t|<=1 and zero for |theta t|>=2. Set f_N=chi f, f_F=(1-chi)f. The localized A80 amplitude inequality (5) of the preceding manuscript applied to I={|t|>=1/theta}, together with (1),(4), yields exact O(n) stable line profiles for f_F, with p-amplitude mass <=CE, h>=c/L. Specifically the weighted mass outside |theta v|>=1/2 is O(E) by (4), and inside that region the weight is O(theta^J), which absorbs (1) for J>1. Hence O_theta f_F has stable profiles by tensoring and rotating. Also

    E_N=||O_theta f_N||_p^p <= C E.                             (6)

It remains to treat the compactly supported f_N, using the intermediate-angle assumption only for the final count and scale ratios.

## 3. Local Gaussian-compensated averages on the angle grid

Let x_j=j theta for j in Z, and use a smooth partition of unity psi_j(t)=psi(t/theta-j), supported in |t-x_j|<=2theta, with fixed derivative bounds after scaling. Let I_j=[x_j-3theta,x_j+3theta]. Denote F_N=f_N/g. For cells whose I_j meet supp(f_N), put

    E_j=theta^-1 int_{I_j} int_{I_j}
          |f_N(t)-exp((t'^2-t^2)/2)f_N(t')|^p dt'dt.

For cells disjoint from the support let E_j=0. Then

    sum_j E_j <= C E.                                            (7)

To see this, in plus-line coordinates O_theta f_N equals g(z) times the compensated difference in the integrand, with t'=rho t+q z, q=sin(2theta), rho=cos(2theta). On the cell pairs |t-t'|<=6theta, |theta t|<=2+C theta^2, so |z|=|t'-rho t|/q<=C and g(z) is bounded below by a fixed positive constant. The change dt'=q dz, with q comparable to theta, and bounded overlap of I_j in t give (7) by (6). In all relevant cells and their fixed number of neighbors, g(t)/g(x_j) is bounded above and below by fixed constants for |t-x_j|<=C theta; this is simply the bounded exponent (t^2-x_j^2)/2. No global comparison of widely separated Gaussian weights is used.

Select a sample s_j in I_j so c_j=F_N(s_j) satisfies

    int_{I_j}|f_N(t)-c_j g(t)|^p dt <= C E_j.                    (8)

This follows by averaging over t' in I_j. If the cell is disjoint from the support choose c_j=0. For cells whose indices differ by at most 4, their I_j have overlap length at least 2theta. Integrating the p-triangle inequality on that overlap and using local Gaussian comparability gives

    theta g(x_j)^p |c_j-c_l|^p <= C(E_j+E_l), |l-j|<=4.          (9)

If both constants vanish the inequality is trivial; otherwise the local comparability applies. Define the smooth compactly supported function

    ell(t)=g(t) sum_j c_j psi_j(t).

Only O(theta^-2) terms are nonzero: the centers lie within O(theta^-1) of 0. Put v=f_N-ell. Since the partition sums to one, p-subadditivity and (8) prove

    ||v||_p^p <= C E.                                           (10)

The large common Gaussian-like component has been removed locally, without estimating raw coefficients of f.

The derivative Q=partial_t+t cancels the Gaussian factor exactly:

    Q ell = g(t) sum_j c_j psi_j'(t).

Define d_j>=0 by d_j^p=sum_{|l-j|<=4}(E_j+E_l). Then sum d_j^p<=CE. For t in supp(psi_j), subtract c_j from all coefficients in any positive-order partition derivative (their sum is zero), and apply (9). All normalized derivatives of psi_j theta Q ell at scale theta obey

    |partial_t^k(psi_j theta Q ell)(t)|
        <= C_k theta^(-1/p-k) d_j.

Indeed θ^a g^(a)(t)/g(t) is uniformly bounded there for every fixed a by the Hermite polynomial formula and |theta t|<=C. The supports have radius 2theta. Thus theta Q ell has exact stable compactly supported normalized theta-scale line profiles, O(theta^-2) of them, p-amplitude mass <=CE.

We also need bounded high derivative envelopes for ell itself. Fix an integer J with Jp>1, and as many further derivative orders as required below. Set

    B_j^p=d_j^p+theta (theta+|theta x_j|)^(Jp)g(x_j)^p |c_j|^p.

Then

    sum_j B_j^p <= C E.                                          (11)

For the second term, (8) and local Gaussian comparability bound theta g(x_j)^p |c_j|^p by C(E_j+int_{I_j}|f_N|^p). On I_j, theta+|theta x_j| is comparable to theta+|theta t| (since theta<=1), bounded by a fixed constant for nonzero terms. Sum with bounded overlap and use (5). For every fixed k>=0 the product rule yields

    theta^(J+k)|ell^(J+k)(t)|
        <= C_k sum_j B_j theta^(-1/p) 1_{|t-x_j|<=C theta}.       (12)

To verify this choose any grid cell containing t; the term with no derivatives on the partition coefficient sum is bounded by the Hermite polynomial estimate theta^(J+k)(1+|t|)^(J+k) g(t) times |c_j| and the neighboring differences. Since theta+|theta x_j|<=C on active cells, its power J+k is bounded by a constant times the power J. Every term with a positive number of derivatives on the partition sum instead uses subtraction of c_j and (9). These estimates give (12) with fixed support radius and the stated B_j. The weighted tail (5) is precisely what controls the high derivatives of the possibly large un-differenced coefficient term. We do not assume ||ell||_p^p<=CE.

## 4. The stable remainder v has exact short-scale profiles

We construct a uniformly fine profile partition at scale h comparable to L^-1. It is important that merely knowing (10) would not imply uniform derivative estimates at this scale. The following explicit high-frequency-error and scalar absorption argument provides those estimates.

Choose dyadic L_* in [L,2L] and a fixed sufficiently large A. Let f_0 be a smooth Fourier low-pass of f at cutoff A L_* (symbol compactly supported in |xi|<=2 A L_* and equal to one on a smaller frequency interval), compatible with the dyadic partition of A80 Section 4. By A80 (10),(11), with the slowly varying cutoff uniformly <=C L for the union of the two lists plus the possible compensation node, for arbitrarily large fixed N and every fixed k,

    |partial_t^k(f-f_0)(x)| <= C_{N,k} L^-N U_1(f)(x),
    |partial_t^k f_0(x)| <= C_k L^(k+B+1) U_1(f)(x),             (13)

where U_1(f)(x)=[int (1+|x-u|)^(-D)|f(u)|^p du]^(1/p), B is fixed, and D can be any sufficiently large prescribed fixed exponent. The first inequality follows by summing (11) over the high annular cutoffs. The second follows from (10) and the first. These estimates are valid uniformly for all coefficients; the use of (1) below allows a polynomial L loss in the global mass of f.

Fix a Schwartz convolution kernel K with smooth compactly supported Fourier transform identically one in a neighborhood of [-1,1], and put h=(C_1 L_*)^-1 with fixed C_1 large enough that the multiplier K_h= h^-1 K(./h) is identically one on the support of f_0, with a neighborhood to spare. All nonzero moments of K vanish and its integral is one. In the intermediate-angle regime we have h<=C_epsilon theta, theta<=theta_0, and h>=c/L.

Let e_f=(I-K_h*) f_N and e_ell=(I-K_h*)ell. Thus

    v=K_h*v+e,      e=e_f-e_ell.                                 (14)

For each fixed k and every prescribed large N,

    h^k |e_f^(k)(x)| <= C_{N,k} L^-N U_1(f)(x).                  (15)

Here is a direct proof to cover the smooth spatial cutoff as well as (13). For f-f_0 use (13), the bounded derivatives of chi (theta<=1), and the Schwartz kernel bound; U_1 is moderate under polynomial spatial weights. For chi f_0, after differentiating k times each term is a product a b with a a fixed-order derivative of chi, and b a derivative of f_0, still supported in the same Fourier interval. Since K_h*b=b, and convolution of b with u^j K_h(u) vanishes for every j>=1 (derivatives of the multiplier vanish on a neighborhood of its support),

    (I-K_h*)(a b)(x)
       =int K_h(u)[a(x)-a(x-u)] b(x-u) du.

Taylor expand a about x to arbitrary finite order, use those vanishing convolutions, and estimate the remainder by C |u|^m, since all fixed-order derivatives of chi are uniformly bounded. Bound b(x-u) by C L^(k+B+1)(1+|u|)^(D/p)U_1(f)(x) using (13) and moderation. The integral of |K_h(u)||u|^m(1+|u|)^(D/p) is O(h^m). Choose m sufficiently large for the desired N. This proves (15) without a quasi-Banach convolution estimate.

For e_ell, Taylor expand ell^(k) to order J-1 in the convolution and use the vanishing moments of K. Estimate the integral remainder by (12) with k added. For every fixed decay exponent M,

    h^k |e_ell^(k)(y)|
        <= C_M (h/theta)^(J+k)
              sum_j B_j theta^(-1/p)(1+|y-x_j|/theta)^(-M)
        <= C_{M,epsilon} sum_j B_j theta^(-1/p)
                              (1+|y-x_j|/theta)^(-M).          (16)

In detail the Taylor remainder uses points y-lambda u, 0<=lambda<=1, and factor |u|^J. If |y-x_j|>2C theta and the jth support indicator in (12) is nonzero at such a point, then |u|>=|y-x_j|/2. The tail of the Schwartz K_h yields the stated arbitrary decay in |y-x_j|/theta since h<=C_epsilon theta; otherwise the integral is O(h^J). This uses a pointwise finite sum, not Minkowski for Lp.

For the short grid y_i=i h define local weighted error maxima

    Z_{e,k}(y_i)=sup_y (1+|y-y_i|/h)^(-lambda) h^k|e^(k)(y)|,

where lambda is sufficiently large, fixed. For any prescribed finite k range,

    sum_i h Z_{e,k}(y_i)^p <= C E.                              (17)

Indeed (15) bounds its first contribution by C L^-N U_1(f)(y_i) using moderation, provided lambda>=D/p and h<=1. Uniform grid packing gives sum_i h U_1(f)(y_i)^p<=C||f||_p^p. By (1) and theta>=epsilon/L, choose Np>1 to bound the result by CE. For (16) reserve sufficiently many decay powers and take the weighted supremum to get an envelope C sum_j B_j theta^-1/p (1+|y_i-x_j|/theta)^(-M') for any chosen M' with pM'>1, taking lambda>=M'. This follows from 1+|y_i-x_j|/theta <= C(1+|y-y_i|/h)(1+|y-x_j|/theta). Take p-powers using subadditivity, and sum in i: the grid bound sum_i (h/theta)(1+|y_i-x_j|/theta)^(-pM')<=C_epsilon gives (17) by (11). The sums may safely range over the whole grid.

We now absorb the low-pass term of (14). Put

    Z_i=sup_y (1+|y-y_i|/h)^(-lambda)|v(y)|,
    U_i=[h^-1 int (1+|u-y_i|/h)^(-D')|v(u)|^p du]^(1/p),

with D'>1 and lambda p>=D'. These are finite since v is smooth compactly supported. The usual scalar Peetre absorption, proved here at this scale, gives

    sup_y (1+|y-y_i|/h)^(-lambda) h^k
              |partial_y^k(K_h*v)(y)| <= C_k Z_i^(1-p) U_i^p.  (18)

For p<1 write |v(u)|<=Z_i^(1-p)(1+|u-y_i|/h)^(lambda(1-p))|v(u)|^p, and use the differentiated Schwartz kernel envelope C h^(-1-k)(1+|y-u|/h)^(-A). The weight at y can be transferred to u at cost (1+|y-u|/h)^lambda by the multiplicative triangle inequality; take A>=lambda and lambda p>=D'. For p=1 the same bound has Z_i^(1-p) replaced by 1. If Z_i=0 the assertion is trivial. Applying (18) at k=0 to (14) yields

    Z_i <= C Z_i^(1-p) U_i^p + Z_{e,0}(y_i),

hence Z_i<=C'(U_i+Z_{e,0}(y_i)) by scalar absorption, also valid for p=1. The derivative version, using (14),(18), then yields on |y-y_i|<=C h,

    h^k |v^(k)(y)| <= C_k [U_i+sum_{l<=k} Z_{e,l}(y_i)].        (19)

In fact only l=0,k is needed. The elementary absorption step is to split according to whether the error is at least half the left side, otherwise divide by Z_i^(1-p); for derivative estimates use Z_i^(1-p) U_i^p <= C(U_i+Z_{e,0}).

Partition v by a smooth h-grid partition of unity with support |y-y_i|<=2h. Only O(1+1/(theta h)) terms meet supp(v), which is contained in |t|<=C/theta. By (19), these are normalized compactly supported h-scale profiles with amplitudes

    a_i=C h^(1/p)[U_i+sum_{k<=K_0}Z_{e,k}(y_i)]

for any prescribed finite derivative order K_0. Their p-amplitude mass is <=CE by (17), (10) and sum_i h U_i^p<=C||v||_p^p (uniform grid packing). Their count is O(1+L/theta)<=C_epsilon L^2<=C_epsilon n. This completes the exact, stable short-scale profile result for v. The key distinction from a direct application of a line Bernstein inequality is that v is not a Gaussian sum; (13)-(19) establish the needed replacement explicitly.

## 5. Angular integration of the smooth compensation and completion

Recall from Section 3 that theta Q ell has O(theta^-2) stable normalized theta-scale line profiles, with centers |theta x_j|<=C, p-amplitude mass <=CE. Since

    A(ell tensor g)=z g(z) Q ell,

the exact rotation identity is

    O_theta ell = theta^-1 int_{-theta}^{theta}
                              R_phi[(theta Q ell) tensor(z g)]dphi.

For each theta-scale line profile centered x_j, the anisotropic normalized coordinates ((t-x_j)/theta,z) under |phi|<=theta have uniformly bounded linear parts and inverse, and bounded translation: the transverse displacement <=|theta x_j|, the longitudinal one divided by theta <=C |theta x_j|. Hence integrating the rotated profiles pointwise gives exact normalized anisotropic profiles at longitudinal radius theta and transverse radius one with amplitudes a fixed constant times the original amplitudes of theta Q ell. All prescribed finite derivative and decay seminorms are uniform. No Lp Minkowski is needed. The count O(theta^-2)<=C_epsilon L^2<=C n and theta>=epsilon/L.

For v use the short-scale profiles of Section 4, tensor with g and rotate individually to express O_theta v as the difference of two stable families (there is no need to compare their orientations at radius h). Combine the profiles for f_F, v and ell. The odd-mode decomposition is exact because f=f_F+v+ell. Its O(n) anisotropic profile count and p-amplitude mass <=CE complete the planar intermediate-angle result. The even mode was already treated in Section 2.

The reduction to arbitrary skew offsets in R^d is exactly Section 6 of the preceding manuscript: project to the span of the two directions, translate perpendicular offsets to w,-w, and split by perpendicular reflection into products of planar plus/minus sums with g_perp(z'-w)±g_perp(z'+w). The even factor has uniform norm; the odd factor has norm comparable to min(|w|,1), and after normalization has bounded fixed Schwartz seminorms for |w|<=1 by the derivative integral. For |w|>=1 split each factor into its two translated Gaussians with bounded normalized coefficients. Apply the planar decomposition to each planar sum and multiply; Lp product norms and reflection bound the total p-amplitude mass by C||S||_p^p. This allows unbounded skew separation and collisions. A single line and exact parallelism are covered by prior results. At angles bounded below apply A64; at theta L<=epsilon apply the ultra-small-angle theorem. Constants in all regimes are now uniform.

Finally apply the joint-anisotropic-to-isotropic lifting from the preceding manuscript Section 7. The input O(n) profiles have h>=c/L and arbitrary prescribed finite initial joint decay and derivative orders. The exact variable transverse partition costs O(h^(-(d-1))) each and preserves the p-amplitude sum up to constants. Thus the isotropic count is O(n L^(d-1)); the whole-sum exact-profile Hardy criterion of A14 gives the asserted nonresonant estimate, without assuming any piece has Hardy cancellation. Fine bands when gamma<(d-1)s follow from the same pointwise anisotropic convolution estimate as in A30 separated-parallel Section 7, with joint Schwartz envelopes dominated by product decays. No homogeneous assertion at resonant Hardy p is made.

## 6. Dependencies, priority, and remaining frontier

Pinned inputs:

* [A80 flat mixed-width capacity](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a. Theorem C, Sections 3-5, particularly the local inverse-square cutoff and estimates (10),(11),(14); the union of two individually separated lists plus one node retains the bound by summing their inverse-square potentials.
* [A64 compensated affine-line theorem](gaussian-difference-agent64.md), blob e932f6f9904a187ad18669cf4bca4131981162d2. Fixed-angle compensation and profile count; does not provide angle collapse uniformity.
* [A30 ultra-small-angle theorem](ultrasmall-angle-two-lines-agent30.md), blob 88b377e220d443b40cdfe5b10e2c57c05d30aa99. Sections 2-4,6-7 for even mode, initial compensation, far-tail strip argument, localized A80 amplitudes, skew offsets, joint anisotropic lifting. The new intermediate-angle proof strengthens its fixed-threshold tail estimate to (4), constructs angle-grid Gaussian-compensated samples, proves stable high derivative envelopes via the weighted tail (5), and then uses explicit high-frequency-error absorption at the short cutoff scale.
* [A30 separated transverse blocks](separated-parallel-lines-agent30.md), blob 33a8aad639182beb53f2bd046e6a086a4a2ec892.
* [A14 exact-profile criterion](separated-width-profile-tree-agent14.md), blob 491c276c3eb06bf10dd4edf32616d38b0e1705b1.

The earlier A64 and A30 fixed/parallel/ultra-small regimes alone left a gap as theta->0 while theta L grows. The O(L/theta) short-grid count and O(theta^-2) smooth-compensation count close that gap; both are <=C L^2<=C n in the intermediate regime. This establishes unrestricted two-line angle uniformity, not arbitrary line families or arbitrary center supports. General three-or-more collapsing directions may require simultaneous higher-order angular compensation rather than reflection. Independent mathematical review and external novelty checks are pending. No original open-question count changes.
