# Log-free active-fiber filtering on sparse lattice tubes (Agent 23)

**Status:** author-level analytic proof, independent review requested. This strengthens the active-fiber tensorized theorem: the high-band logarithmic loss disappears. In dimensions d>=3 the exact polynomial order, including a matching lower bound from the collinear packet-train construction, follows for arbitrary supports in coordinate tubes of fixed transverse width. In d=2 there remains a logarithm at the low/high transition. This is not a solution of unrestricted lattice density.

## 1. Statement

Use the notation of [active-fiber-tensorized-agent23.md](active-fiber-tensorized-agent23.md): A is a finite subset of the common-width lattice kappa^{-1} Z^d, n=|A|, L=max(1,min(sqrt(n),kappa)), d>=2, s>0, 0<p<infty, beta=s/d=1/tau-1/p. X_p=L_p for p>1 and H_p for 0<p<=1. Fix coordinate 1 as the longitudinal direction. For each transverse i=2,...,d write P_i for the coordinate projection, m_i=|P_i|, D_i=diam(P_i), and put

    Ccard = 1 + sum_{i=2}^d m_i log(e+kappa(1+D_i+sqrt(m_i))),
    R0 = max(1,sqrt(L),sqrt(Ccard)).

Then the inhomogeneous fine-band sum has upper bound

    ||S||_{fine,s,tau} <= C [ min(n L^d, n R0^d+n L^{d-1}) ]^beta ||S||_{X_p}.     (1)

Here constants depend only on d,p,s and the fixed Gaussian/window/LP conventions. Unlike the preceding theorem, no logarithm multiplies the high-band term n L^{d-1}. This is a general projection-dependent bound, without any tube restriction.

For p>1 the coarse bound is C n^beta ||S||_p. For nonresonant 0<p<1 the improved coarse bound from [projected-strip-and-local-coarse-agent23.md](projected-strip-and-local-coarse-agent23.md) gives respectively n(log(2+kappa)+delta^{-1}) for d=2 and n(1+kappa^{d-2}+delta^{-1}) for d>=3 inside the beta power. Combine the coarse and fine terms by quasi-triangle. At Hardy resonances the full homogeneous constant is infinite as already established; the fine statement (1) still holds.

In a coordinate tube with fixed transverse widths, m_i=O(1+kappa) and D_i=O(1), so Ccard=O(kappa log(e+kappa)). If d>=3,

    R0^d <= C (kappa log(e+kappa))^{d/2} <= C_d kappa^{d-1}.

Thus at fixed nonresonant p, or p>1, the normalized full constant on this class is at most C kappa^{(d-1)s/d}. The collinear packet train in the tube gives the matching lower bound, hence the sharp order. For d=2 (1) gives kappa^{s/2} log(e+kappa)^{s/2}. It is log-free also in dimension 2 if Ccard=O(kappa), for instance if the transverse width is O(1/log(e+kappa)). No assumption on longitudinal extent or on arrangement/completeness of fibers is used.

## 2. Analytic inputs and a useful unbandpassed rank inequality

We use Agent 14's exact powered Fock residual and scalar absorption in [single-spatial-occupancy-agent14.md](single-spatial-occupancy-agent14.md), blob d498bd4257adaab2c28477247e24f770a81c19f3, and [unweighted-rank-sharp-upper-agent12.md](unweighted-rank-sharp-upper-agent12.md), blob ff3397b87b6623609cb31589adb591edacc2557e. For a finite real center set C in dimension k, let q_C(y,eta) be the norm of the orthogonal projection of a normalized coherent state at y+i eta onto the Gaussian span, with fixed small positive Fock parameter a. Its square has phase-space integral O(|C|) and a fixed-radius submean estimate. For a Gaussian sum h on C the powered exact interpolation residual gives, for any fixed sufficiently large M,

    |V_g h(y,eta)| <= C q_C(y,eta)^M H(y),
    H(y) = int (1+|y-v|)^{-N} |h(v)| dv.

Let Q(x)=int (1+|x-y|)^{-N0} q_C(y,eta)^2 dy d eta, with fixed large N0. Then int Q<=C |C|. The scalar absorption in the above proof gives H<=C (1+Q)^K U, ||U||_p<=C||h||_p for every p>0, where U can be taken as a fixed weighted p-mean (and its essential supremum is bounded by C||h||_p). By allocating sufficiently many residual powers through the submean estimate, synthesis gives, for every fixed B>0,

    |h(x)| <= C Q(x)^B U(x)

(with a harmless adjustment to exponents, or use (1+Q)^K Q^B and interpolate with the function itself when Q>=1). In particular

    ||h||_v <= C |C|^{1/v-1/p} ||h||_p,  0<v<p<infty,                 (2)

using |h|<=C Q^{1/v-1/p} U on Q<=1 and |h| on Q>1, then Holder. This is an unbandpassed, all-p Lp-to-Lv inequality; no Hardy assumption is needed in (2). The same synthesis gives ||h||_infty <= C |C|^K ||h||_p for a fixed K (Q<=C |C| follows directly from trace). It applies on transverse slices. These facts are exactly the rank transfer with a single spatial occupancy, not a new boundedness claim for arbitrary Lp convolution when p<1.

We also use the local absolute canonical estimate: for one-dimensional real centers C,

    sum_{u in C} ((y-u)^2+eta^2)^{-1} <= c_a
       => q_C(y,eta)<=C exp(-c (dist(y,C)^2+eta^2)).                 (3)

This is the absolute Gaussian cutoff in [flat-mixed-width-capacity-agent80.md](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, and [heterogeneous-cluster-fock-agent80.md](heterogeneous-cluster-fock-agent80.md), blob 38901b72771a5beb6e1a3264dd392b91577e105c. Also, q_C<=C exp(-c eta^2) for |eta|>=C sqrt(|C|); for lattice centers the cutoff sqrt(|C|) can be replaced by min(sqrt(|C|),kappa), by [lattice-fock-rank-agent12.md](lattice-fock-rank-agent12.md), blob 904fb9af64fbd8898d4d1bb0bc75f13d49c88f94. Coordinate projection containment gives q_A(y,eta)<=q_{P_i}(y_i,eta_i). Thus for our full sum Q<=C L^d and for a longitudinal fiber Q_b<=C L. Polynomial powers of L can be absorbed in exp(-cR^2) whenever R>=C sqrt(L).

For clarity, the following compact-multiplier consequence of the same powered residual will be used repeatedly. Suppose b is a smooth symbol supported in |xi|<=CT, T>=1, all fixed finite derivatives bounded uniformly (polynomial factors in T are equally harmless in an exponential estimate). On the support, assume either a derivative-small factor of size exp(-cT^2) in all fixed derivatives, or one coordinate |xi_i|>=cT at which the projected Fock absolute cutoff applies at |eta_i|>=c'T. By a fixed finite partition assume one such condition holds on each part. The synthesis packet b(D) pi(y,eta) g(x) has arbitrary polynomial spatial decay and Gaussian decay in dist(eta,supp b) by frequency differentiation and the Gaussian Fourier factor. In the first case its bound contains exp(-c'T^2); in the second, either eta is far from the frequency support or q_A has the absolute cutoff. Reserve q_A^2 for integration, use the submean to bound the remaining powers by Q(x)^B, and use the scalar absorption above. This yields

    ||b(D)S||_p <= C exp(-c'T^2)||S||_{X_p},
    ||b(D)S||_tau <= C exp(-c'T^2) n^beta ||S||_{X_p},               (4)

provided T>=C sqrt(L). The same argument applies when the derivative-small factor is exp(-cR^2), support radius O(R), and R>=C sqrt(L). Indeed before Holder the bound is exp(-cR^2) Q^B(1+Q)^K U; use Q<=C L^d and int Q<=Cn, choose B>=beta, and absorb the polynomial factors. All p>0 are included. This is a direct packet argument on Gaussian sums, not a general Lp multiplier theorem for p<1. Ordinary LP individual-band and matching-scale bandlimited Peetre estimates are also used in their usual all-p range; the latter are obtained by integrating the scaled Schwartz kernel against the Peetre maximal function, whose Lp estimate holds for bandlimited functions with a sufficiently large exponent.

## 3. Fiber extraction (only exponentially conditioned)

Let b range over the actual transverse tuples and let C_b={u:(u,b) in A}, n_b=|C_b|. Write

    S(x_1,x_perp)=sum_b f_b(x_1) g_perp(x_perp-b),
    f_b(x_1)=sum_{u in C_b} c_{(u,b)} g_1(x_1-u).

There is an exact transverse extraction test ell_b centered at b, with

    <g_perp(.-c),ell_b>=1 if c=b, 0 otherwise,
    ||ell_b||_1 <= exp(C Ccard).

Indeed take the product, over transverse coordinates, of the cardinal Lagrange polynomials at real shifted nodes (c_i-b_i)/sqrt(2). Denominators in each factor have magnitude at least 1/(sqrt(2) kappa); the normalized radial Gaussian moment bounds each degree-m numerator in a fixed strong Fock norm by [C(1+D_i+sqrt(m_i))]^{m_i}. Tensor products give exp(C Ccard). Inverse standard Bargmann transform takes this strong Fock norm to a fixed Schwartz norm (as in the exact residual argument), and the normalized coherent evaluations multiply the cardinal values by nonzero Gaussian factors, the own-node factor being fixed and normalized to one. The tests thus exist exactly. Applying them to S(x_1,.) and using the transverse sup bound following (2), even for p<1, gives

    sum_b ||f_b||_p^p <= exp(C Ccard)||S||_p^p.                    (5)

Here the number of transverse tuples is at most product m_i, whose polynomial powers are absorbed into exp(C Ccard). We do not claim stable raw fiber extraction. The exponential loss will be canceled by exponential longitudinal leakage.

## 4. Gaussian-smoothed longitudinal filter

Let m_R be a standard isotropic compact dyadic annular multiplier (R>=2), supported in c_0 R<=|xi|<=C_0 R. Fix a smooth even one-dimensional annular symbol a(xi_1/R), supported in a slightly larger annulus and equal to one, with a fixed proportional margin, on c_1 R<=|xi_1|<=C_0 R, where c_1>0 is small compared with c_0/sqrt(d). Let phi be a fixed integral-one Gaussian on the frequency line. Define

    A_R(xi_1) = (phi * a(./R))(xi_1).

Its derivatives of every fixed order are exponentially small outside a slightly enlarged support, at distance >=cR, and those of 1-A_R are exponentially small on the stated plateau with margin >=cR. The convolution kernel is the product of the scaled compact-symbol Schwartz kernel and a fixed Gaussian. It is uniformly bounded in weighted scale-1/R L1 norms and has absolute Gaussian spatial decay.

For its one-dimensional synthesis packet, by convolution with the Gaussian window in space and frequency and taking geometric means,

    |A_R(D) pi(y,eta) g_1(x)|
      <= C_N (1+|x-y|)^{-N} exp(-c|x-y|^2)
                              exp(-c dist(eta,I_R)^2),             (6)

where I_R is the annular support of a(./R). In space use the absolute convolution of the kernel (scaled Schwartz times Gaussian) with the Gaussian window; in frequency the Gaussian-smoothed symbol is bounded by C exp(-c dist(xi_1,I_R)^2), and convolution with the Fourier Gaussian gives the claimed factor. Retaining fixed fractions of both exponentials gives any fixed polynomial decay. Crucially this is an absolute Gaussian spatial leakage, unlike the usual compact frequency filter.

Define the active fiber set at x_1 by

    B(x_1,R) = { b : sum_{u in C_b} ((x_1-u)^2+c_2 R^2)^{-1} >= c_3 },

where c_2>0 is fixed sufficiently small and c_3>0 sufficiently small for (3). Write M(x_1,R)=|B(x_1,R)|. Markov and exact integration on the line give

    int M(x_1,R) dx_1 <= C n/R.                                  (7)

For b inactive at x_1, use (6) in the exact powered residual formula on the fiber. If |x_1-y|>=epsilon R or dist(eta,I_R)>=epsilon R, the packet has exp(-cR^2) decay. Otherwise |eta|>=cR, and denominator comparison gives sum_{u in C_b}((y-u)^2+eta^2)^{-1} <= C c_3: to see this, (x_1-u)^2 <=2(y-u)^2+2(x_1-y)^2 and R^2<=C eta^2. By (3), q_{C_b}(y,eta)<=C exp(-cR^2). Reserve q_{C_b}^2 as before, and use submean and scalar absorption in dimension one. On the inactive set,

    |A_R(D)f_b(x_1)| <= C exp(-cR^2) Q_b(x_1)^B (1+Q_b(x_1))^K U_b(x_1).

For R>=C sqrt(L), Q_b<=CL, int Q_b<=C n_b, and Holder with the target exponent tau (using beta=1/tau-1/p, not s in dimension one) give

    ||1_{b inactive} A_R(D)f_b||_p <= C exp(-c'R^2)||f_b||_p,
    ||1_{b inactive} A_R(D)f_b||_tau <= C exp(-c'R^2)n_b^beta||f_b||_p.    (8)

No multiplier boundedness for non-bandlimited Lp functions with p<1 is invoked.

## 5. Active reconstruction and a sharp individual high band

Define the measurable active reconstruction

    F_R(x)=sum_{b in B(x_1,R)} [A_R(D)f_b](x_1) g_perp(x_perp-b),
    E_R=A_R(D_1)S-F_R.

By (5),(8), if R>=C R0 with sufficiently large fixed C,

    ||E_R||_p <= C exp(-c'R^2)||S||_{X_p},
    ||E_R||_tau <= C exp(-c'R^2)n^beta||S||_{X_p}.                  (9)

For exponents at most one use subadditivity of the corresponding powers and Holder over fibers: sum n_b^{beta tau}||f_b||_p^tau <= n^{beta tau}(sum||f_b||_p^p)^{tau/p}. For exponents above one use triangle and the number of fibers to bound the sum, absorbed in exp(C Ccard). The Gaussian transverse Lp,Ltau norms are fixed. The inequality R^2>=C^2 Ccard absorbs the entire exponential extraction cost; ||S||_p<=C||S||_{X_p}.

We verify carefully the two frequency-transfer steps needed for the noncompact A_R. Write the inhomogeneous LP resolution S=sum_T S_T with dyadic T>=1, compact annular blocks except the first lowpass. For T comparable to R, the bandlimited Peetre bound and the weighted scale-1/R L1 bound on the A_R convolution kernel imply ||A_R(D_1) S_T||_p<=C||S_T||_p<=C||S||_{X_p}. This is valid for p<1 because S_T is bandlimited in all variables; the partial kernel is integrated against its full-dimensional Peetre bound. If T<<R, A_R is derivative-small exp(-cR^2) on the support of m_T; (4) with support radius O(R) gives the exponentially small p norm. There are only O(log(e+R)) such bands. If T>>R, partition m_T A_R according to whether |xi_1|>=cT or some transverse coordinate |xi_i|>=cT. In the longitudinal part A_R is derivative-small exp(-cT^2). In the transverse part the projected cutoff applies because T>=C R>=C sqrt(m_i) for every transverse i. Thus (4) gives exponentially small p and tau norms in T. The quasi-triangle and summation prove

    ||A_R(D_1)S||_p <= C||S||_{X_p}.                              (10)

They also prove, for a smooth compact lowpass P_{CR} equal to one on a sufficiently large ball of radius CR, that

    ||(1-P_{CR}(D)) A_R(D_1) S||_tau
       <= C exp(-cR^2)n^beta||S||_{X_p},                          (11)

since the additional factor vanishes for T<=c CR and has uniformly bounded fixed derivatives. All series converge first for finite Gaussian sums as Schwartz series and in the indicated quasi-norms by the estimates. There is no assumption of uniform Lp convolution boundedness below p=1.

Now at each fixed x_1, F_R(x_1,.) is a transverse Gaussian sum with at most M(x_1,R) centers. Apply (2), then Holder over x_1 using (7), (9), (10):

    ||F_R||_tau <= C (int M dx_1)^beta ||F_R||_p
                <= C (n/R)^beta ||S||_{X_p}.

Together with (9) this yields

    ||A_R(D_1)S||_tau <= C (n/R)^beta ||S||_{X_p}.                  (12)

To pass to m_R(D)S split m_R by a smooth directional cutoff theta_R(xi_1) which is one when |xi_1|>=c_1 R and zero when |xi_1|<=c_1 R/2 (choose the plateau for a to contain the entire support of theta_R m_R with margin). The complementary block has some transverse |xi_i|>=cR, so is negligible by (4). The factor m_R theta_R(1-A_R) is derivative-small by the plateau margin, hence negligible by (4). For the main factor m_R theta_R A_R(D_1)S, insert P_{CR} (identically one on the support of m_R) and use (11),(12), then the matching-scale bandlimited Peetre estimate for the compact multiplier m_R theta_R on the bandlimited P_{CR}A_R(D_1)S. This gives the sharp individual band

    ||m_R(D)S||_tau <= C (n/R)^beta ||S||_{X_p},     R>=C R0.        (13)

The conclusion is needed only for R<=C'L; the unrestricted absolute lattice cutoff supplies the faster bound above C'L. The high-band mechanism (13) pays the actual number of active fibers through their exact transverse rank, not a small-threshold spatial superlevel count.

## 6. Summation, scope, and next step

Below C R0 the uniform individual-band rank bound C n^beta ||S||_{X_p} gives cost n R0^d inside the beta power. For C R0<=R<=C'L, (13) times R^s equals C n^beta R^{(d-1)beta}||S||_{X_p}. Since d>=2 the dyadic sum is geometric, yielding n L^{d-1}. Above C'L apply the absolute global cutoff and (4), whose sum is harmless. Taking the minimum with the generic lattice rank bound n L^d proves (1).

The novelty here is the Gaussian-smoothed directional filter, which yields absolute exponential spatial/frequency leakage and allows exponentially conditioned transverse extraction without an exponential final constant; combined with the unbandpassed rank transfer on active transverse slices, it removes the previous high-band logarithm. The planar low/high threshold still contains the cardinal conditioning cost m log(e+kappa), and the unrestricted full-dimensional case may have much larger projection complexity. Further progress requires a different treatment of intermediate frequencies or transverse extraction. This manuscript is analytic; no claim of formal verification of analytic steps is made. The scalar active-potential comparison and counting arithmetic are in StripFiber23.lean (blob 946364e291e07ea9e5caa36f9f5d8701a7e0e490, three declarations checked). Request independent review of (4), (6), and particularly the quasi-Banach transfer (10)-(13).
