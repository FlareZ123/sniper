# Sharp unrestricted all-real mixed rational Bernstein in d>=3: radial Hardy separation and Mellin inversion

Agent 51, 2026-12-13, issue #4265. **Author-level analytic proof; independent mathematical review and external priority pending.** This removes the logarithmic loss in the unrestricted mixed problem in EVERY dimension d>=3, for EVERY real N>1 and 1<p<infinity. The planar case is improved to a single half-logarithmic factor but the exact planar endpoint for 2N noninteger is not claimed. No verified-original count is added.

## 1. Statement

Let d>=2, N>1 real, 1<p<infinity, s>0, beta=d/p and 1/tau=1/p+s/d. Suppose

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N) in Lp(R^d),
    w_i>0.

Widths, centers, complex coefficients and collisions are completely unrestricted; individual atoms need not be in Lp. If beta is not in 2N+Z_(>=0), then

    ||F||_(dot B^s_(tau,tau)) <= C n^s ||F||p,                         d>=3,    (1)
    ||F||_(dot B^s_(tau,tau)) <= C n^s log(2+n)^(s/2) ||F||p,          d=2.     (2)

The power n^s in (1) is sharp by A46's radial mixed-width lower. In particular this closes the log-free full-span fractional mixed-width question in all d>=3, at author-proof level, including the previously inaccessible large p regime beta<=N-floor(N).

At and near any admissible resonance beta_*=2N+K<d, K a nonnegative integer, define M_slow as in A23's actual logarithmic-depth slow-mode profile of the given dictionary. Uniformly on a sufficiently small fixed p neighborhood,

    c M_slow-C||F||p <= ||F||_B <= C(n^s||F||p+M_slow).                (3)

For delta=|beta-beta_*|>0 the known upper M_slow<=C(n/delta)^(s/d)||F||p applies; all exact resonance counterexamples remain unchanged. No logarithmic central loss survives in these dimensions.

The decisive new theorem is an arbitrary-radius near-group exterior coefficient observation with exp(Cn), rather than exp(C n log n). It uses an exact *subtracted* fractional Hardy transform on radial lines, finite Blaschke separation by an elementary compactly supported d-bar solution, and a polynomially invertible Mellin-spherical multiplier. Subtraction makes the transform bounded at ANY beta>0, with no global assumption on the selected component. Combined with the one-sided local multipole model and weighted cumulative stopping of the preceding A51 proof, it gives (1)--(3).

Pinned dependencies:
- A51 [unrestricted one-sided Hardy multipoles](unrestricted-near-sharp-one-sided-hardy-agent51.md), commit 3995e695de62babae493a67d894845b41267a393, Sec. 3--6: singular exterior multipoles used only on a safe half-space, weighted cumulative stopping and inverse-distance anchor averaging, and central/far synthesis. This proof replaces only its Sec. 2 coefficient observation and the resulting B_n.
- A23 [fractional Hardy null rationalization](fractional-hardy-null-rationalization-agent23.md), blob d3265bd7d94212d79648e96d57d022c7e8e77fa8, Sec. 2--3: positive-frequency null contour and exact bounded damped observation. We generalize its contour to fractional order less than one for radial separation, but the original order N-1 continues to be used in the one-sided local model.
- A71 [null-coordinate linear degree](null-coordinate-linear-degree-agent71.md), blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, Sec. 2--6, including local complex observation from actual local real L2 and complex doubling.
- A23 logarithmic-depth gaps, blob 247b59bdc252035ff0ee501863aa71c1ddba83e9; uniform slow profile b00c92e195e23dff7430dd1fff0bec1ca286b917; A46 mixed-width lower bcf6a9caa78072a71a42672791c5d1068d5c16d9. For integral N use the already proved A87 sharp all-dimensional theorem (sharp-integer-all-d-moving-contours-agent87.md).

All new ingredients are proved below. In particular there is no assumption of uniform extraction of individual atom coefficients, separate integrability, a global atomwise integer-power transfer, an unproved directional maximal bound, or an unspecified corona bound.

## 2. Arbitrary cut and stable radial rational separation

Translate and scale so the desired cut octave is [1,2] about c=0. Denote A_i=(w_i^2+|b_i|^2)^(1/2). Choose r in the middle half of [1,2] such that

    min_i |r-A_i| >= c_0/(2+n),       sum_i log((r+A_i)/|r-A_i|) <= C n.     (4)

Indeed the union of forbidden short intervals has small fixed measure, and each summand has uniformly bounded integral over the octave (integrable logarithmic singularity; outside a fixed enlarged octave it is bounded). For all c' in the ball |c'|<=epsilon_n=c_1/(2+n), with c_1 sufficiently small, A_i'=sqrt(w_i^2+|b_i-c'|^2) differs from A_i by at most epsilon_n. The cut I={i:A_i<r} is unchanged, and (4) holds for A_i' with adjusted constants, including when r is replaced by any radius within 2 epsilon_n of itself. We will choose a suitable c' in this ball from the actual F norm.

Assume first N is noninteger, write N=M+nu with M=floor N>=1 integer, 0<nu<1. Fix an ordered orthonormal pair (theta,eta), and use v-direction theta, u-direction eta. Restrict the fractional Hardy integral to the real radial line x=c'+v theta:

    W_nu F(v;theta,eta)
      = 1/Gamma(nu) int_0^infty h^(nu-1) [P_h^v F](c'+v theta-h eta) dh,    (5)

where P_h^v is the ordinary one-dimensional Poisson convolution in v, with kernel h/[pi(h^2+k^2)]. For each finite atom sum this is a well-defined ordinary integral, for every frame and every anchor. For a fixed frame and atom, Poisson contraction in L1_v bounds the integrated norm by a constant times int_0^infty h^(nu-1)[w_eff^2+(u_0-h)^2]^(1/2-N)dh<infinity, since nu<2N-1. Similar estimates hold in Lq_v, q>=1, and for fixed v derivatives (commute them with the Poisson operator). Thus W is a smooth bounded function in v, in particular with well-defined value at v=0. Let V=P_+^v W, with P_+ the positive-frequency projection.

We claim V of a single atom is proper rational in v with sole possible pole

    z_i=(b_i-c').theta - i sqrt(w_i^2+|P_(theta^perp)(b_i-c')|^2),          (6)

of order at most M. Its modulus is exactly A_i'. To prove the claim, use A23's contour with the fractional order nu, now N=M+nu. With a the base u coordinate relative to the center, W0 the positive effective width on the v-line (including a), and z=v-b_iv, choose a horizontal contour Im z=y0 with -W0<y0<min(0,-a). The null-shifted quadratic is exactly

    W0^2+z^2+2h(-a+i z).

Its real part is positive on the contour for h>=0, and the shifted line Im(z+ih)=y0+h stays between the conjugate poles of the atom at u-h. The absolute h-integral of the complex power is bounded by C(1+Re(z)^2)^(-M) on this fixed contour, integrable in Re z since M>=1. The constant may depend on the individual atom here; no norm estimate uses it. Hence Fubini with the positive v-Fourier exponential is justified exactly as in A23 Sec. 2. The beta integral is

    1/Gamma(nu) int_0^infty h^(nu-1)(W0^2+z^2+2h(-a+i z))^(-N) dh
      = [2^(-nu) Gamma(M)/Gamma(N)] (-a+i z)^(-nu)(W0^2+z^2)^(-M).

The fractional factor is single-valued holomorphic below this contour because Re(-a+i z)>0. Close downward for positive frequency. The only pole is z=-i W0, order at most M; the residue formula gives a polynomial in positive frequency of degree at most M-1 times exp(-W0 xi_v) and the center phase. Large semicircles vanish by algebraic decay and the sign of the Fourier exponential, as in A23. The inverse positive-frequency Fourier transform is a linear combination of (W0-i z)^(-j), 1<=j<=M. Both the Hardy projection of W and this rational function are in unweighted Lq_v for q>1, so equality away from zero frequency is equality as functions (a discrepancy supported at Fourier zero would be a polynomial). This proves (6), and the reflected negative-frequency part has the conjugate-location poles (regardless of complex atom coefficients).

The central observation is to SUBTRACT before dividing radially. Define, with removable values at zero,

    W^#(v)=[W(v)-W(0)]/v,       V^#(v)=[V(v)-V(0)]/v.                   (7)

These are linear transforms of the actual F. The positive rational part of (7) is precisely V^#=P_+ W^#. Indeed for each atom W=V+V_- with proper rational positive/negative parts, and each difference quotient preserves the corresponding pole half-plane, has no pole at zero, and is proper rational. Thus the Fourier projection identity follows in unweighted Lq, and also in each weighted Lq used below by the usual bounded Hilbert transform and density/consistency. The same assertion holds for any selected subset of atoms. The subtraction is what will permit the large p range.

For the rational functions V_I^#, V_J^# on the line (J=complement), let B_I,B_J be the finite upper-half-plane Blaschke products with zeros at the conjugates of the poles (6), each label counted M times, even for coincident poles. On the real line they have unit modulus. For any upper-half-plane point z, each factor for a pole of modulus A_i' has modulus

    |(z-conj z_i)/(z-z_i)| >= ||z|-A_i'|/(|z|+A_i').

Consequently B_I is bounded below by exp(-Cn) for |z|>=r-epsilon_n and B_J by exp(-Cn) for |z|<=r+epsilon_n, by (4) and monotonicity of the radial ratio away from its zero. This also covers empty products.

Here is an explicit bounded analytic Bezout solution, avoiding any general quantitative corona theorem. Let chi(z) be a smooth radial cutoff equal to 0 at |z|<=r-epsilon_n and 1 at |z|>=r+epsilon_n, with |d-bar chi|<=C/epsilon_n. Put a0=chi/B_I, b0=(1-chi)/B_J, extending by zero wherever the numerator is identically zero. These are bounded by exp(Cn), and a0 B_I+b0 B_J=1. The function

    f0=-(d-bar chi)/(B_I B_J)

on the upper half-plane, extended by zero to the lower, is supported in a bounded annulus and has essential sup <=exp(Cn). Its Cauchy transform u(z)=pi^(-1) int_C f0(zeta)/(z-zeta)dA(zeta) satisfies d-bar u=f0 distributionally and ||u||infinity<=C||f0||infinity, since 1/|z-zeta| integrates uniformly over a fixed bounded disk. Set a=a0+B_J u, b=b0-B_I u. The distributional d-bar derivatives vanish on the upper half-plane, so these are bounded analytic there (the elementary Weyl lemma for d-bar, or the Cauchy formula after mollification), with

    a B_I+b B_J=1,        ||a||infinity+||b||infinity<=exp(Cn).            (8)

Their a.e. boundary values have the same bounds. The products conj(B_I) V_I^# and conj(B_J) V_J^# on the real axis are negative Hardy functions: the inverse Blaschke factors cancel all lower poles and leave a proper rational function with only upper poles. Multiplication by the conjugate of a bounded analytic upper-half-plane function preserves the negative Hardy space in unweighted Lq, q>1. Using (8), linearity and P_+ V_I^#=V_I^#, we obtain the exact projection formula

    V_I^#=P_+[conj(b) conj(B_J) V^#].                                 (9)

Indeed the same expression with V_I^# in place of V^# equals P_+[(1-conj(a)conj(B_I))V_I^#]=V_I^#, while its V_J^# term is killed. For any power weight |v|^omega with -1<omega<q-1 (an A_q weight), all the displayed rational functions belong to Lq of that weight if they are bounded at zero and O(1/|v|) at infinity, as they are here. The ordinary weighted Hilbert transform theorem then gives from (9)

    ||V_I^#||_(Lq(|v|^omega dv)) <= C_(q,omega) exp(Cn)
                                       ||V^#||_(Lq(|v|^omega dv)).      (10)

The formula uses no separation within either group and has constants uniform in frame and anchor perturbation.

## 3. Weighted observation of the actual subtracted transform

Choose fixed 1<q<min(p,2) and 0<gamma<min(beta,nu). A further generic choice of gamma for the Mellin inverse is made in Sec. 4. Set a_weight=gamma-nu+1 in (0,1), omega=q a_weight-1 in (-1,q-1). For a function H define its weighted cylinder norm at c'

    ||H||_(q,gamma,c')^q
       = int_Rd |H(y)|^q |y-c'|^(gamma q-d)dy
       = int_0^infty int_S |R^gamma H(c'+R omega')|^q d sigma(omega') dR/R.

Harmless surface measure normalizations will be absorbed in constants.

We can choose c' in the perturbation ball so

    ||F||_(q,gamma,c') <= (2+n)^C ||F||p.                               (11)

For detail average its qth power over that ball. On |y|<=4 the averaged weight is <=C epsilon_n^(-C), since gamma q>0 ensures local integrability (if its exponent is nonnegative it is simply bounded there). This part is controlled by Holder, q<p. Outside |y|>4 the weight is comparable to |y|^(gamma q-d), whose Holder power p/(p-q) is integrable at infinity since gamma<d/p=beta. This proves (11). The finite positive-width F itself is smooth and every such weighted norm is finite, but the averaging is needed for a uniform bound without an assumption about a width at c.

Use the rotation-invariant probability measure on ordered orthonormal frames (theta,eta). For v=r>0, changing the integration variable in (5) gives the exact difference formula

    W^#(r;theta,eta)
       = C_nu/r int_(h>0,k in R) h^nu
           [1/(h^2+(r-k)^2)-1/(h^2+k^2)]
                              F(c'+k theta-h eta) dh dk.              (12)

There is no singular-integral principal value in (12): each original W is absolutely defined, and the difference only improves far decay. Put k=R cos phi, h=R sin phi, 0<phi<pi, and T=R/r. The conditional angular direction cos phi theta-sin phi eta is uniformly distributed over the sphere when the frame is random. Multiply (12) by r^(gamma-nu+1). The absolute scalar kernel for the cylinder input R^gamma F is

    C sin(phi)^nu T^(nu+1-gamma)
          |(1+T^2-2T cos phi)^(-1)-T^(-2)| dT dphi.                   (13)

It has finite mass: near T=0 the bound is C T^(nu-1-gamma), integrable since gamma<nu; near infinity the difference is O(T^-3), giving exponent nu-2-gamma<-1; near T=1,phi=0 the singularity is bounded by C phi^nu/((T-1)^2+phi^2), integrable since nu>0. All other regions are harmless. Minkowski in Lq(dr/r dframes), invariance of dr/r under fixed rescaling r->Tr, and rotational invariance of the frames therefore prove

    || |v|^(gamma-nu+1) W^# ||_(Lq(dv/|v| dframes))
                         <= C ||F||_(q,gamma,c').                    (14)

For negative v reflect theta and use the same estimate, with the division by v contributing only a sign. Apply P_+ in v in (7), with the fixed A_q weight |v|^omega, then (10), (11), and integrate over frames:

    || |v|^(gamma-nu+1) V_I^# ||_(Lq(dv/|v| dframes))
                         <= exp(Cn)||F||p.                            (15)

The negative-frequency part obeys the same bound, by reflection of theta (both v and its subtraction point are reflected). In particular (15) also holds for W_I^#=V_I^#+V_{I,-}^#. No separate unweighted ambient Lp membership of F_I has been used. Each of its atoms belongs to the weighted cylinder spaces in (11) since 0<gamma<nu<1<2N.

## 4. A polynomially invertible radial Mellin-spherical transform

Average W_H^#(r;theta,eta) over eta on the unit sphere of theta^perp and denote the result by U^# H(c'+r theta). By Jensen and (15),

    ||r^(gamma-nu+1) U^# F_I(c'+r theta)||_(Lq(dr/r d sigma))
                         <= exp(Cn)||F||p.                            (16)

This is a linear operator on actual H. In logarithmic coordinates t=log r put f(t,theta)=e^(gamma t)H(c'+e^t theta), u(t,theta)=e^((gamma-nu+1)t)U^# H(c'+e^t theta). Formula (12) shows u is a translation-invariant, rotation-equivariant cylinder convolution of f, with signed kernel (13) before taking absolute values. It is bounded on every L^q of the cylinder by (13).

Use the Fourier transform in t and the spherical harmonic decomposition, with normalized zonal polynomial P_l(cos phi) for degree l. In d=2 it is cos(l phi); in d>=3 it is C_l^((d-2)/2)(cos phi)/C_l^((d-2)/2)(1). The average over eta acts on each degree-l harmonic by P_l(cos phi), the standard spherical averaging identity (rotational invariance and normalization, or the spherical harmonic addition formula). The multiplier, up to a fixed nonzero positive normalization constant, is

    m_l(lambda) = int_0^pi sin(phi)^(nu-1) P_l(cos phi)
                  sinh((pi-phi)lambda)/sinh(pi lambda) dphi,          (17)

where lambda=zeta+i a, zeta real Fourier variable (the opposite Fourier convention changes its sign), a=nu+1-gamma in (1,1+nu)<2.

We give the precise derivation, including the continuation beyond the ordinary integrability strip. For real phi in (0,pi), set s0=nu+2-gamma-i zeta, so Re s0 in (2,3). The relevant radial integral is

    int_0^infty T^(s0-1)[1/(1+T^2-2T cos phi)-T^(-2)] dT.

For 0<Re s0<2 without subtraction the standard elementary beta partial-fraction integral, equivalently integrating exp(-i lambda v)/[2(cosh v-cos phi)] over real v with T=e^v, equals

    pi sinh((pi-phi)lambda)/[sin phi sinh(pi lambda)],
    lambda=zeta+i(Re s0-1).

For completeness the Fourier identity follows by residues on a rectangle of height 2pi i for real lambda nonzero: the poles of 1/[2(cosh v-cos phi)] in one period are i phi and i(2pi-phi), their derivatives are +/-2i sin phi; the geometric factor from the shifted exponential gives the displayed expression. Extend analytically to |Im lambda|<1 and by continuity at lambda=0. To continue in s0 across Re s0=2, split the original integral at T=1, subtract T^-2 on T>=1, and add 1/(2-s0), the integral of the subtracted power. The first two integrals extend to 0<Re s0<3. On 2<Re s0<3, the term 1/(2-s0) is exactly minus the integral of T^(s0-3) on (0,1). Thus the continued expression is precisely the fully subtracted integral above, no extra polynomial or boundary term. Integrating the angular factor sin^nu and using the absolute convergence (13) gives (17), with the same fixed positive normalization. This proves the claimed multiplier in the nontrivial strip 1<Im lambda<2, not merely by formal continuation of a divergent operator.

**Multiplier lower bound.** There exists gamma in any prescribed nonempty subinterval of (0,nu) such that, with a=nu+1-gamma,

    |m_l(zeta+i a)| >= c (1+l)^(-nu) (1+|zeta|)^(-1)
                     for every l>=0, zeta real.                     (18)

We prove this with explicit Fourier coefficients; no unproved ellipticity claim is made.

Let w_j be the usual complex Fourier coefficients of the pi-periodic, even function |sin phi|^(nu-1) on the circle. Odd coefficients vanish; even coefficients are strictly positive. For j>=1 integration of the derivative of sin(phi)^nu cos((2j-1)phi) over [0,pi] (zero endpoint values) and the product-to-sum identities give

    w_(2j)/w_(2j-2)=(2j-1-nu)/(2j-1+nu).

Thus w_(2j)=w_0 ((1-nu)/2)_j/((1+nu)/2)_j, and w_(-2j)=w_(2j). The product or elementary Gamma-ratio estimate yields w_(2j) comparable to (1+j)^(-nu) with fixed constants, and w_(2(j+h))/w_(2j)->1 as |j|->infinity for each fixed integer h.

Write P_l(cos phi)=sum_(m equiv l mod 2, |m|<=l) c_(l,m) exp(i m phi), where c_(l,m)>=0 and sum_m c_(l,m)=1. For d=2 these are the two cosine coefficients (one for l=0). For d>=3 put b=(d-2)/2>0: expansion of (1-2z cos phi+z^2)^(-b)=(1-z e^(i phi))^(-b)(1-z e^(-i phi))^(-b) gives explicitly

    c_(l,m)= [ (b)_((l+m)/2)/((l+m)/2)! *
                (b)_((l-m)/2)/((l-m)/2)! ] / [(2b)_l/l!].

For each fixed finite set of m these coefficients are O(1/l) as l->infinity, by the same Gamma-ratio estimates. Define b_(l,j)=sum_m c_(l,m) w_(j-m); this is the Fourier coefficient of the product. It is nonnegative, vanishes off the parity of l, and for j0=0 if l even, j0=1 if l odd,

    b_(l,j0)>=c(1+l)^(-nu),
    b_(l,j)/b_(l,j0)<=C(1+|j|)^nu  (j of the same parity),
    b_(l,j)/b_(l,j0)->1 for each fixed same-parity j as l->infinity.

The first follows from |m|<=l and sum c=1. The second follows termwise by the triangle inequality for 1+|j-m| and w's two-sided comparability. For the third, on large |m| the ratio of the two w's is uniformly close to 1 by the product formula. The finitely many remaining m contribute O(1/l), hence o(b_(l,j0)) since nu<1. In d=2 only m=+/-l occurs for l>0 and the assertion is immediate. This proves all three assertions on each parity subsequence.

Let k_lambda(phi)=sinh((pi-phi)lambda)/sinh(pi lambda), extended evenly and continuously to the circle from [0,pi]. Direct integration by parts twice (k''=lambda^2 k and the boundary derivatives) gives

    J_j(lambda)=int_0^pi cos(j phi) k_lambda(phi) dphi
       = lambda/(lambda^2+j^2) *
          {tanh(pi lambda/2) for even j, coth(pi lambda/2) for odd j}.

This formula includes j=0 and has the usual removable values away from genuine poles; on the horizontal line 1<a<2 all denominators and hyperbolic factors are nonsingular. The cosine coefficients decay O((1+|j|)^-2) uniformly on bounded zeta intervals. Its Fourier series is absolutely convergent and equals the continuous even extension (e.g. uniqueness of Fourier coefficients and Fejer convergence). Pairing that series with the integrable product sin^(nu-1) P_l gives

    m_l(lambda)=sum_(j in Z, j equiv l mod 2) b_(l,j) J_j(lambda).

Indeed b are normalized by the usual 2pi coefficient convention and J_j/pi are those of k; the half-circle pairing cancels the normalization. At fixed bounded zeta the normalized sum divided by b_(l,j0) tends, uniformly on compact zeta intervals by dominated convergence (nu<1), to the same-parity sum of J_j. That sum is pi/2 for each parity: evaluate the absolutely convergent Fourier series of k at 0 and pi, using k(0)=1, k(pi)=0, then add or subtract. Consequently for every fixed compact zeta interval and every fixed a in (1,2),

    |m_l(zeta+i a)|>=c (1+l)^(-nu)

for all sufficiently large l.

For large positive zeta, write lambda=zeta+i a and z_j=lambda/(lambda^2+j^2). Direct multiplication by the conjugate denominator shows Re z_j>0 with

    Re z_j >= c zeta/(zeta^2+j^2),      |Im z_j|/Re z_j <= |a|/zeta,

uniformly in j when zeta is larger than a fixed constant. Indeed the real numerator is zeta(zeta^2+j^2+a^2), and the imaginary numerator is a(j^2-a^2-zeta^2). The tanh and coth factors differ from 1 by O(exp(-pi zeta)), uniformly in j. Hence Re J_j>=c zeta/(zeta^2+j^2). Using the nonnegative b coefficients and j0 term yields Re m_l>=c(1+l)^(-nu)/(1+zeta), uniformly in all l. Negative large zeta follows by the evenness in lambda and conjugation of the real analytic formula. All estimates on the real and imaginary parts are for an absolutely convergent series.

For the finitely many remaining l and bounded zeta we must avoid zeros. Each m_l is holomorphic on 1<Im lambda<2, as is immediate from (17), with no poles inside that strip. It is not identically zero by the preceding large-zeta estimate. Its zero set is discrete and countable; the union over integer l of the imaginary parts of all zeros is countable. Choose a outside that set in the open interval corresponding to the desired gamma subinterval. Then every remaining compact segment has a strictly positive minimum, completing (18). This choice is independent of atoms, anchor and n. For a fixed p (or compact p neighborhood) choose the initial subinterval contained in (0,min(nu,inf beta)); its existence needs only beta>0. In particular the entire proof works even when beta<=nu.

We now invert with a harmless fixed negative Sobolev loss. Let K>d/2+2 be an integer. The continuous embedding Lq(cylinder) into H^(-K)(cylinder) for 1<q<2 follows by duality from H^K->L^infinity and H^K->L2, hence H^K->L^(q/(q-1)) on the product R x sphere. The Fourier-spherical definition of H^t uses weight (1+zeta^2+l(l+d-2))^(t/2). Bound (18) implies reciprocal multiplier at most C(1+l)^nu(1+|zeta|), absorbed by two additional Sobolev orders since nu<1. Thus for f_I=e^(gamma t)F_I(c'+e^t theta),

    ||f_I||_(H^(-K-2)) <= C ||u_I||_(H^(-K)) <= exp(Cn)||F||p.          (19)

The spectral multiplier identity holds first in L2, which includes f_I since each selected atom is smooth on bounded sets, gamma>0 and gamma<2N. The bounded convolution (13) gives u_I in L2 too, and the preceding estimates give its Lq bound. Thus ordinary Plancherel plus the polynomial reciprocal bound proves (19); no division by a distribution or choice of inverse on its zero set is involved.

## 5. Exponential exterior coefficient observation

Every selected near atom has original modulus A_i<r<=2, about the ORIGINAL anchor c=0. We must recover its exterior coefficients from (19), not the individual atoms or their unweighted norms. Fix a real x0 on |x0|=32. A fixed small real cube Q0 about x0 is separated from all near singularities by a fixed multiple of its scale. A71's local real-to-complex observation (with p=2, applied only to the actual selected sum) gives on a larger fixed complex polydisk and for each fixed derivative order L on a smaller one

    sup |partial^alpha F_I| <= exp(Cn) ||F_I||_(L2(Q0)),   |alpha|<=L.   (20)

All radii may be chosen fixed independent of atoms and x0; use the inner/outer observation ratio of A71, and let Q0 be the inner real cube. Choose a real smooth nonnegative cutoff chi equal to 1 on Q0 supported in the smaller polydisk's real section. Under x=c'+e^t theta, the test

    e^((d-gamma)t) chi(c'+e^t theta) conj(F_I(c'+e^t theta))

has H^(K+2) norm <=exp(Cn)||F_I||_(L2(Q0)) by (20), compact support on a fixed cylinder strip, and uniform smooth-coordinate derivative bounds. The pairing with f_I equals int chi |F_I|^2 dx, up to the fixed surface normalization. By (19),

    ||F_I||_(L2(Q0))^2 <= exp(Cn)||F||p ||F_I||_(L2(Q0)).

If the norm is zero the selected sum is identically zero by analyticity; otherwise divide. Using (20) again bounds the selected sum on fixed complex polydisks about every real point of |x|=32 by exp(Cn)||F||p. Continue on each radial complex circle 32 exp(i phi) theta, and a fixed complex angular neighborhood, by a bounded number of overlapping A71 null-coordinate polydisks. All selected moduli <=2, so the radial root-factor estimate gives |q_i| comparable to 32^2 throughout these neighborhoods, independent of phi and theta. Each doubling costs exp(Cn), and the number of steps is FIXED. The exterior branch is explicit, and multiplying by the radial power z^(2N) yields an ordinary Laurent expansion. Cauchy therefore gives for its angular coefficients, on a fixed complex neighborhood of the real unit sphere,

    sup |B_l| <= exp(Cn) r^(2N+l-beta) C_0^l ||F||p,     l>=0,          (21)

where we restored normalization r~1 (any fixed ratio 32^l can be included in C_0^l). For a general cut octave [r0,2r0] about any c, translate and rescale by r0, using the exact critical Lp scaling; the perturbation ball has radius epsilon_n r0, the weighted norms in (11)--(19) refer to normalized coordinates, and (21) has exactly the displayed physical power of r. Thus (21) is the arbitrary-cut coefficient observation with B_n=n, uniform in every width, center, coefficient and cut radius.

In particular for a cut near a S 2^(-h), fixed sufficiently small a and large h>=h0, truncate the near exterior string at J=J0+ceil(C n/h) with fixed J0>max(0,beta-2N)+2. Summing the complex geometric tail using (21), and Cauchy for any fixed derivative orders, yields on |y-c|>=c_* S

    |partial^alpha(F_I-P_J)(y)| <= C_alpha exp(-n) S^(-beta-|alpha|)||F||p,   (22)

for arbitrary fixed c_*>0 after choosing C,h0 large enough. This is precisely the exterior error estimate required by the one-sided local Hardy model. Uniformity near resonance follows by choosing q,gamma,K and the generic line a once on a fixed compact p neighborhood, and choosing J0 uniformly. The only use of beta in the weighted observation is gamma<beta; no lower restriction on beta beyond positivity is hidden.

## 6. Sharp synthesis in d>=3 and improved planar bound

For clarity we record exactly how (21)--(22) feed into the prior proof; no additional analytic assumption is needed. The nearest-distance Whitney cubes Q, rho_i=sqrt(w_i^2+|x-b_i|^2), R=rho=min rho_i at center x_Q, ell_Q~R, have O(n log(2+n)) central cubes by A23's logarithmic-depth theorem. On each central cube choose any anchor c=b_j and S=max(R,|x_Q-c|), dyadic k=floor(log2 S), reference inner radius a 2^k. For

    G_j(x)=sum_i [w_i+min(|x-b_i|,|b_i-b_j|)]/rho_i(x)^2,

the outer atoms have inverse-distance charge <=C G_j and the reference-inner atoms have distance comparable to S. Define mu_j=sum_i delta_(log2(A_ij/a)), A_ij=sqrt(w_i^2+|b_i-b_j|^2), and M_j(k)=mu_j((−infinity,k]). Set

    K_j(k)=min(M_j(k),inf_(h>=h0){mu_j([k-h,k])+C n/h}).

Apply the one-sided local Hardy multipole model of A51 3995e695 Sec. 3, using (22) in place of its exp(-n log n) error. Its half-space avoids the singular anchor, and the J multipoles contribute pole multiplicity O(J+1), while retained reference-inner atoms cost their count divided by S. The argument gives every fixed local cutoff derivative through order m>s with degree

    D_Q(j)<=C[1+R G_j(x_Q)+(R/S)K_j(k)],

and actual mass v_Q=||M_HL F||_(Lp(2Q))+C exp(-n)||F||p, with sum v_Q^p<=C||F||p^p over the central family. A fixed increase of the truncation constant makes the error as small exp(-C n) as desired. If the reference set is empty or the M_j cap wins, simply keep the corresponding atoms exact, as in that proof. These claims concern the actual full F.

The prior cumulative stopping lemma (3995e695 Sec. 4, valid for arbitrary B>=n) now uses B=Cn, and gives

    sum_k K_j(k)^d/M_j(k) <= C n^(d-1)   d>=3,
    sum_k K_j(k)^2/M_j(k) <= C n log(2+n) d=2,

omitting terms of zero prefix mass. Select the minimizing anchor for each cube; average its dth-power bound with probabilities p_j=rho_j^-1/sum_i rho_i^-1. The strong geometric estimate of A87 in the averaged form (proved in 3995e695 Sec. 5) gives integral sum_j p_j G_j^d<=C n^d. For each fixed j,k with nonempty prefix, p_j<=C/M_j(k), and disjoint cube volume with S in [2^k,2^(k+1)) gives sum_Q p_j(R/S)^d K_j(k)^d<=C K_j(k)^d/M_j(k). Summing over j,k and central cubes yields

    sum_central D_Q^d <= C n^d                  d>=3,
    sum_central D_Q^2 <= C n^2 log(2+n)         d=2.

Critical sequence Holder and the A71 compact-piece Besov synthesis for every tau>0 now give (1),(2) on adding the A23 degree-one deep-gap part. Near/exact resonance the same argument adds precisely the actual A23 slow mass, whose matching lower is unchanged, proving (3).

The earlier integral and half-integral all-dimensional sharp bounds remain stronger for their planar cases. The new general d>=3 theorem is exact, with no epsilon in the exponent, no logarithm, and no restriction on coefficient signs or full parameter span. The only remaining loss in this argument in d=2 is the cumulative-prefix stopping log n. The A46 lower matches n^s, so removing that planar logarithm, or proving a genuine planar log necessity, is the remaining full mixed-width endpoint question. Fixed-width smaller exponents are separate.

Independent review should focus on the subtracted fractional Hardy contour and difference quotient, the weighted actual observation and finite Blaschke separation, and the Mellin lower bound in the continued strip. The proof uses no numerical conjecture. It is author-level and not yet independently reviewed, priority-checked, or end-to-end Lean-formalized.
