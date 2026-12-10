# Profile Bernstein bound for separated dense rational clouds

Agent 109, 2026-12-10, issue #4265. **Author-level analytic companion**, not a resolution of the unrestricted exponent or an additional original-problem count. Independent review requested. The new ingredient is recovery of local cloud norms from the *whole* sum, even when individual clouds fail to belong to Lp.

## 1. Statement

Let d>=2, integer N>=2, alpha=2N, 1<p<infinity, beta=d/p, s>0, 1/tau=1/p+s/d, gamma=beta-alpha. Assume gamma is not a nonnegative integer. Partition the atoms of

    F=sum_j G_j,  G_j=sum_(i in I_j) a_i (w_i^2+|x-b_i|^2)^(-N)

into g nonempty clouds, m_j=|I_j|, w_i>0. Suppose there are anchors c_j with |b_i-c_j|<=D w_i (fixed D) for i in I_j. Define S_j=sum_(i in I_j) sqrt(w_i^2+|b_i-c_j|^2). Assume

    |c_j-c_k| >= L0 max(S_j,S_k)  (j!=k),

where L0 is sufficiently large depending only on the fixed parameters. Width ratios, collisions inside a cloud, cloud cardinalities and the number of clouds are unrestricted. Coefficients may be complex. If F belongs to Lp, then

    ||F||_B <= C (sum_j m_j^d)^(s/d) ||F||_p.                 (1)

Here B is the source critical homogeneous Besov norm (2.1). No assumption G_j in Lp is made. In particular (1) is <= C n^s ||F||_p. Singletons recover the exponent s/d, one cloud the exponent s. When alpha p>d, the profile factor in (1) is sharp for every prescribed list of cloud capacities, up to constants independent of the list. We use the A87 integer radial local-degree estimates, pinned proof [weighted-radial-anchor-agent87.md](weighted-radial-anchor-agent87.md) (blob 0bc458188d5715cc3f92cf63e87ada1827d96193), and A46's compact-source geometry [separated-variable-widths-agent46.md](separated-variable-widths-agent46.md) (blob 59aa4165c57e917851a826a03653cc3f60e2146f). Below the necessary extensions to non-Lp clouds and to nonidentical signed source profiles are proved explicitly.

## 2. Exterior estimate controlled by a local Lp norm

For one cloud suppress j, write A_i=sqrt(w_i^2+|b_i-c|^2), R=C0 sum_i A_i with fixed large C0. Choose 1<b<p, B>d, and put H(t)=(t^-d integral |G(x)|^b(1+|x-c|/t)^(-B) dx)^(1/b). This is finite without global Lp, since the finite sum is smooth and decays at infinity.

On a real unit radial direction omega the rational function f(t)=G(c+Rt omega) has conjugate poles z_i, conj(z_i), with |z_i|=A_i/R and Im z_i>0. In the upper half-plane multiply f by the Blaschke product of the upper poles with multiplicity N, then by t^((d-1)/b)(t+i)^(-L), with L fixed large and the upper branch. On the unit semicircle the inverse Blaschke factor has log modulus at most C_N sum A_i/R: this is log(1+u)<=u applied to the two squared pole distances, using |z_i|<=1/C0. The remaining analytic function decays at infinity and its boundary b-power is bounded by C |f(u)|^b |u|^(d-1)(1+|u|)^(-B). Poisson's bound (kernel <=C/Im t) and the analogous lower half-plane argument therefore give

    |f(e^(i theta))| <= C |sin theta|^(-1/b)
           (integral_R |f(u)|^b |u|^(d-1)(1+|u|)^(-B) du)^(1/b).

The angle factor is integrable. Cauchy's Laurent formula and Minkowski in Lb of the unit sphere give ||h_l||_Lb<=C H(R) for every coefficient of

    G(c+Rz)=sum_(l>=0) H_l(z),
    H_l(z)=q(z)^(-N-l) P_l(z), q(z)=z dot z,

where P_l is homogeneous of degree l and H_l restricted to the real unit sphere equals h_l. This homogeneous expansion follows by binomial expansion of each quadratic. Angular polynomial extrapolation costs at most C_*^(l+1) on fixed complex neighborhoods of real unit directions: integrate the homogeneous polynomial radially over the ball and use the polynomial real-to-complex bound there (A87 Sec.4, or tensor Lagrange interpolation on well-separated real nodes with factorial denominators). Cauchy derivatives and radial homogeneity now give, for rho=|x-c|>=K R with K fixed large,

    |partial^nu G(x)| <= C_nu H(R) R^(-|nu|) (rho/R)^(-alpha-|nu|),
    |partial^nu (G - sum_(l<=J) H_l((.-c)/R))(x)|
       <= C_(nu,J) H(R) R^(-|nu|) (rho/R)^(-alpha-J-1-|nu|).      (2)

The coefficients of every fixed-degree P_l are also bounded by C_l H(R), by finite-dimensional norm equivalence. There is no coefficient bound on the original atoms.

For K sufficiently large the contribution of rho>=KR to H(R)^b is <= C H(R)^b K^(d-alpha b-B) <= H(R)^b/2. Holder on the remaining ball proves

    H(R) <= C R^(-beta) ||G||_(Lp(B(c,KR))).                       (3)

This self-absorption is a genuinely local observation, not an estimate by ||G||_p. Set r=A R for fixed A>=4K, to be increased later, u=||G||_(Lp(B(c,r/4))). Take a fixed smooth radial chi equal to 1 on B(0,1/2), supported in B(0,1). Define C_G=chi((x-c)/r) G and T_G=G-C_G. Equations (2),(3) imply ||C_G||_p<=C u (the exterior integral between r/4 and r is controlled; the constant may depend on fixed A), and all exterior estimates with H(R) replaced by C R^-beta u. In particular on rho>=r/2,

    |partial^nu G(x)| <= C_nu u R^(alpha-beta) rho^(-alpha-|nu|).  (4)

Constants in (2)--(4) are independent of A>=4K. In estimates of small recovery errors below the displayed A factors are not absorbed in constants.

## 3. Sharp truncated single-cloud bound

We claim ||C_G||_B<=C_A m^s u, where m is the cloud size. This does not follow by applying a global Lp theorem to G; we adapt the local argument.

Use maximal Whitney cubes Q with side ell_Q comparable (with a fixed small proportionality constant) to t=2^k comparable to min_i rho_i(x_Q), rho_i(x)=sqrt(w_i^2+|x-b_i|^2). Smooth subordinate cutoffs chi_Q have bounded enlarged support overlap and derivatives of order v bounded by C_v ell_Q^-v. By the width-relative anchor hypothesis, |x_Q-c|<=C_D t. Thus only O_D(1) cubes at each scale, by disjoint cube packing. For pieces meeting the support of chi((.-c)/r), t<=T with dyadic T comparable to a fixed multiple of r: use min rho_i(x_Q)<=|x_Q-c|+max A_i and small Whitney proportionality to absorb the distance to the support. Put

    D_t=sum_i min(A_i/t,t/A_i), U_t=t^beta H(t).
    sum_(t dyadic) D_t<=C m.                                     (5)

For t<=T, sum U_t^p<=C_A u^p. Indeed split G into its restriction to B(c,C r), with Lp norm <=C_A u by (2),(3), and its exterior. For the interior, weighted averages at scale t are bounded by the essential infimum of (M |G_inside|^b)^(1/b) on t<=|x-c|<2t. Integrate over those disjoint annuli and use the maximal theorem p/b>1. For the exterior, (4) gives U_t<=C_A u (t/r)^(beta+(B-d)/b), a positive geometric exponent.

We recall precisely the local estimate of A87 Secs.3--4 used here. On the normalized scale t, cancel the active denominators A_i/t in [eta,K0] by their integer powers; the product degree is O(D_t). On fixed inner and outer radial circles the remaining near/far poles have inverse Blaschke log bound O(D_t). The proof of (2) with the active polynomial compensated by (z+i)^(-degree) gives full mixed Laurent coefficients bounded by exp(C D_t) H(t) on each circle. Clearing the q denominators makes each coefficient an angular homogeneous polynomial of degree O(D_t+|l|+1), giving complex extrapolation exp(C(D_t+|l|+1)). Truncate at |l|<=C(1+D_t); choosing the inner/outer circles sufficiently small/large makes the complex remainder O(H(t)), even after dividing by the active polynomial. If near poles exist the normalized Whitney cube is away from q=0 (distance from every pole center at least t); all active quadratics have relative complex variation bounded on a fixed neighborhood. The rational model therefore has degree O(1+D_t), denominator ratios exp(O(1+D_t)), and uniform complex error O(H(t)). Polynomial real-to-complex extrapolation on nested cubes and Taylor truncation at degree C(1+D_t), followed by interior polynomial Bernstein and Cauchy for the errors, give

    ||partial^nu(chi_Q G)||_p <= C_L [(1+D_t)/ell_Q]^|nu| U_t,
                  |nu|<=L.                                     (6)

All these local steps require only finite H(t) and the nearby real observation, not global Lp of G. Multiplying by the core cutoff preserves (6) since ell_Q<=C r. These are the exact mechanisms of A87 (7), with the hypothesis global Lp replaced here by the proved truncated observation estimate.

On levels D_t<epsilon0 (epsilon0 fixed sufficiently small), no active denominators occur, and within each consecutive inactive interval the near/far sets are fixed (dyadic neighboring ratios cannot cross from near to far while both inactive). The full expansion then has exponents Lambda=Z_(>=0) union {-alpha-l:l>=0}. Its angular coefficients at each finite endpoint t_e obey t_e^(beta+l)||h_l||_Lb<=C U_(t_e), with no degree-dependent loss because D_t<epsilon0. Let delta=min(beta,dist(beta,alpha+Z_(>=0)))>0. Deep in an inactive interval [a,b0] of dyadic levels, bound l+beta<0 by the lower endpoint and l+beta>0 by the upper endpoint. Angular extrapolation exp(C|l|) is absorbed by half the geometric decay once the distance in levels is a fixed H0. Sum the remaining geometric series of exponents; Cauchy gives derivative bound (6) with M=1 and observation

    V_t=C[(t/a)^(-delta/2) U_a + (t/b0)^(delta/2) U_b0].           (7)

Omit the lower term for an interval extending to zero (there are no near atoms there, hence no negative powers). We truncate at T, so the top endpoint is finite; no global infinity assertion about G is needed. This is the A87 Sec.5 exact gap proof applied on the truncated range.

There are O(m) active levels and inactive interval endpoints by (5); mark central the active levels and H0 endpoint neighbors. With M_Q=1+D_t there, M_Q=1 in deep gaps, and V_Q=U_t centrally or (7) otherwise, we have sum_central M_Q^d<=C m^d, sum_central V_Q^p<=C_A u^p. Critical Holder, 1/tau=1/p+s/d, bounds (sum_central (M_Q^s V_Q)^tau)^(1/tau)<=C_A m^s u. The deep gaps cost O(m) endpoints and geometric strings, so their corresponding bound is C_A m^(s/d)u.

For clarity, the synthesis can use the classical homogeneous difference norm of order L>s, equivalent to (2.1) for s>d(1/tau-1)_+, which holds here because p>1. For a piece supported on a cube of side ell with derivative Lp bounds V(M/ell)^j, j<=L, the Ltau norm of its Lth difference at step h is <=C ell^s V min(1,(M |h|/ell)^L). This follows by the Lp derivative integral estimate and Holder on the union of at most L+1 translates of the support (for the derivative estimate when |h|<=ell, use the enlarged cube). At tau<=1 sum tau-powers over pieces. At tau>=1 group by effective side lambda comparable ell/M, use bounded support overlap for each group and its derivatives, then the summable dyadic convolution kernel (|h|/lambda)^(-s) min(1,(|h|/lambda)^L). This proves the synthesis bound by (sum_Q (M_Q^s V_Q)^tau)^(1/tau). Finite subfamilies converge in Lp, hence along a subsequence almost everywhere, and Fatou on the differences completes it. We have proved the claimed truncated bound. It includes arbitrarily many width levels, arbitrary collisions and cancellations.

## 4. Two packing estimates and recovery of all cloud norms

Choose L0 sufficiently large so the balls B_j=B(c_j,r_j), r_j=A R_j, are disjoint with |c_j-c_k|>=A_g max(r_j,r_k), A_g a sufficiently large fixed separation. Let u_j be as above, U=(sum u_j^p)^(1/p). We prove

    U <= C ||F||_p.                                               (8)

Here and below constants depending on fixed parameters and A_g but not on A can be used to choose A large. Two elementary estimates are useful. For disjoint B_j, q>1, L>d, t_j>=r_j, E_t(x)=(1+|x|/t)^(-L),

    ||sum_j a_j E_(t_j)(.-c_j)||_q
      <= C (sum_j (|a_j| (t_j/r_j)^d)^q r_j^d)^(1/q).             (9)

Pair with a nonnegative Lq' function, bound each integral by C t_j^d inf_(B_j) M h by annular summation, and apply Holder on the disjoint balls and the maximal theorem. Also for x in B_j, a>0, V=sum_k u_k r_k^-beta 1_(B_k),

    sum_(k!=j) u_k r_k^(d-beta) |c_j-c_k|^(-d-a)
       <= C r_j^-a M V(x).                                      (10)

Replace each summand by its ball integral; distances are comparable and at least a constant times r_j, so summing shells proves (10). Consequently the ell^p norm of the row sums multiplied by r_j^(beta+a) is <=C U.

If alpha>d, (4) and the cutoff give |T_(G_j)(x)|<=C u_j A^(beta-alpha) r_j^-beta E_(r_j)(x-c_j), exponent L=alpha. By (9), ||sum T_(G_j)||_p<=C A^(beta-alpha)U. The compact cores are disjoint and their combined norm is >=U, so choose A large and absorb.

If alpha=d, choose smooth norming test g_j supported in B(c_j,r_j/4), ||g_j||_(p')<=1, pairing with G_j at least u_j/2 in real part (complex duality convention). Subtract its mean times a smooth unit-integral bump in the annulus r_j/2<rho<r_j; call the resulting mean-zero test f_j. Its Lp' norm is bounded uniformly, and by (4) its correction to the self pairing is <=C A^(beta-d)u_j. For k!=j, mean zero and the first derivative estimate (4) give

    |<G_k,f_j>| <= C A^(beta-d) u_k r_j^(beta+1)
                               r_k^(d-beta) |c_j-c_k|^(-d-1).

Apply (10) with a=1; disjoint support and duality bound the ell^p norm of <F,f_j> by C||F||_p. Absorb the small self and cross errors. Thus (8) holds in both ranges without coefficient stability.

## 5. Fractional-source recovery when alpha<d

Put h=d-alpha (positive integer, h<d), D^h=|D|^h, I_h its Riesz potential. The exact transform of an atom (A46 Sec.3, Gaussian integral and substitution) yields

    Psi_j=D^h G_j
        = c_(d,N) sum_(i in I_j) a_i w_i^h (w_i^2+|x-b_i|^2)^(-(d-N)).
    I_h Psi_j=G_j.                                               (11)

These identities hold distributionally and in the test pairing even for G_j not in Lp. The Fourier functions have locally integrable singularities of order h at the origin and multiplication by |xi|^h removes them. Each Psi_j is a smooth integrable function; the potential integral converges.

The important new consequence of (2),(3) is the uniform exterior estimate

    |partial^nu Psi_j(x)| <= C_nu u_j R_j^(d-beta)
                                     |x-c_j|^(-d-h-|nu|),
                |x-c_j|>=K1 R_j,                                (12)

with fixed K1 independent of A. This is much stronger than applying D^h to an arbitrary alpha-decaying function, and does not use any individual coefficient control. Here is the proof. Suppress j. In physical coordinates, the degree -alpha-l multipole H_l is a sum of derivatives of |x-c|^(-alpha-2k) with derivative order j0 and j0+2k=l; this follows by first expanding the width and then the translation, equivalently by the Taylor series in the width square and center. For l<h, h-2k>0. These homogeneous functions, when locally integrable, equal the corresponding derivatives of Riesz kernels as distributions: total degree greater than -d makes the homogeneous extension unique. Their D^h transforms are supported at c, because in Fourier variables multiplication by |xi|^h leaves |xi|^(2k) times a polynomial. If h is even, D^h is a differential operator; applying it away from c kills the multipoles l<h. Applying (2) to the remainder gives (12), since alpha+h+h=d+h.

For odd h also remove l=h. Here h-2k>0 still holds and j0=h-2k is odd; these degree -d homogeneous functions are odd and have spherical mean zero. Their homogeneous principal value extension agrees with the Riesz derivative distribution (any possible difference supported at c is a multiple of delta, excluded by parity). Their D^h transforms are again supported at c. Let zeta be a smooth radial cutoff equal to one inside K R, zero outside 2K R, and

    W=G-sum_(l<=h) (1-zeta) H_l

in physical coordinates (absorbing the R normalization). Then ||W||_1<=C u R^(d-beta): integrate G on a fixed ball by local Lp and (4), use bounded coefficients of each fixed multipole on the cutoff annulus, and integrate the remainder (2) at infinity. Its far derivatives are <=C_nu u R^(d+1-beta) rho^(-d-1-|nu|). Away from c, Psi=D^h W-sum D^h(zeta H_l). For l<h, zeta H_l has L1 norm <=C u R^(d-beta); its offsupport D^h derivative is bounded by this norm times rho^(-d-h-|nu|), using the fractional kernel. For l=h the compact principal value gives the same bound: subtract the value at c of the smooth offsupport kernel, integrate the resulting extra radial factor, using mean zero, fixed-degree angular bound and support O(R). For D^h W at a far point x, split W by a smooth cutoff on B(x,rho/4). The far part's kernel is bounded by C rho^(-d-h-|nu|), and its L1 norm by the above estimate. For the near part scale to the unit ball: all fixed derivatives are bounded by C u R^(d+1-beta) rho^(-d-1); the centered higher finite-difference integral for |D|^h (even difference order >h) bounds its derivative at x by C u R^(d+1-beta) rho^(-d-1-h-|nu|). Since rho>=K1 R this is no larger than (12). The same difference representation justifies the use of the offsupport kernel for odd h. This proves (12) in both parities.

Choose A large enough that r/2>=K1 R. Let g_j again be a smooth norming test in B(c_j,r_j/4), ||g_j||_(p')<=1. Use f_j=chi((.-c_j)/r_j) I_h g_j (compact). By (11), the full potential test pairs with Psi_j to give <G_j,g_j>. Its truncation outside r_j/2 has error <=C A^(beta-d)u_j: (12) and |I_h g_j(x)|<=C r_j^beta rho^(h-d) on this exterior give exactly u_j R_j^(d-beta) r_j^(beta-d) after integration. Also ||f_j||_1<=C r_j^(h+beta), by integrating the Riesz kernel over the ball and Holder on g_j.

The tests D^h f_j have uniform dual synthesis, not merely individual bounds. Indeed

    D^h f_j=g_j+e_j,
    |e_j(x)|<=C r_j^(-d/p') (1+|x-c_j|/r_j)^(-d-h).               (13)

On the scaled bounded region this follows from e_j=-D^h[(1-chi) I_h g_j]: the latter bracket is smooth, with all fixed derivatives bounded by a constant after the natural scaling, since the support of g_j is separated from 1-chi; the higher difference formula (or local derivatives for even h) proves the bound. Far from the ball use the compact f_j offsupport kernel and its L1 norm; for even h it vanishes there. Thus for any coefficients t_j, (9) with q=p' and disjoint g_j gives ||sum t_j D^h f_j||_(p')<=C ||t||_(ell^p'). The vector y_j=<F,D^h f_j>=sum_k <Psi_k,f_j> has ell^p norm <=C||F||_p. Off-diagonal terms by (12) and the test mass bound satisfy

    |<Psi_k,f_j>| <= C A^(beta-d) u_k r_j^(beta+h)
                               r_k^(d-beta) |c_j-c_k|^(-d-h).

Use (10) with a=h. Both cross and diagonal correction have ell^p norm <=C A^(beta-d) U. Since beta<d, absorb for large A. This proves (8) also for alpha<d, including cancellation-dependent integrability.

## 6. Global tail estimate

Write C=sum C_(G_j), T=sum T_(G_j)=F-C. We have ||C||_p<=C_A U, ||T||_p<=C_A ||F||_p. We prove ||T||_B<=C g^(s/d)(||T||_p+U). If alpha>=d, decompose each exterior T_(G_j) by smooth annular cutoffs at scales ell=2^k r_j, k>=0. Equation (4) gives Ltau derivative mass <=C_A ell^(s-|nu|) u_j 2^(k(beta-alpha)). For fixed k and dyadically comparable ell, comparable disjoint base balls give support overlap O(2^(kd)), including the derivatives. Difference synthesis as in Sec.3 has extra factor at most C 2^(kd(1-1/tau)) when tau>=1; sum k converges because beta-alpha+d(1-1/tau)=d-alpha-s<0. At tau<=1 use subadditivity and beta-alpha<0. This proves ||T||_B<=C_A (sum u_j^tau)^(1/tau).

For alpha<d let nu_j=D^h T_(G_j)=Psi_j-D^h C_(G_j). From (4), derivatives of the cutoff, and the scaled difference integral, its derivatives near scale r_j are bounded by C_A u_j r_j^(-beta-h-|nu|). Far outside the ball, (12) and the compact-core offsupport kernel (||C_(G_j)||_1<=C_A u_j r_j^(d-beta)) give

    |partial^nu nu_j(x)|<=C_(A,nu) u_j r_j^(-beta-h-|nu|)
                           (1+|x-c_j|/r_j)^(-d-h-|nu|).          (14)

For even h the compact contribution vanishes outside. Thus D^h T is a sum of signed smooth integrable source profiles, each of the form a_j r_j^alpha (rho_j)_(r_j)(.-c_j), a_j=u_j r_j^-beta, normalized profiles with uniformly bounded derivatives as in (14) at scale one. Zero u_j groups vanish by (3). No individual T_(G_j) in Lp is necessary. We next prove the extension of A46's source argument to these profiles.

Choose q with max(1,tau,d/(d+gamma))<q<p, and noninteger z with max(0,gamma+d(1-1/q))<z<h. The intervals are nonempty because h=d-alpha>0, 1/q>1/p. Then z>gamma and alpha+z>max(beta,d-s). Match each rho_j's moments up to floor z by a smooth compact eta_j on the unit ball, using one fixed invertible finite monomial Gram system (positive bump on an open ball). All eta_j have uniformly bounded fixed derivatives. Write nu^c for the sum of compact eta sources and residual sources rho_j-eta_j. For their Fourier transforms all fixed derivatives near nonzero xi, |xi|<=1, are bounded by C_sigma |xi|^(z-|sigma|): up to floor z use canceled moments and fractional Taylor with finite z moment; above floor z use dyadic spatial shells, derivative moment masses O(2^(k(|sigma|-h))), integration by parts on each shell with factor (2^k|xi|)^(-L), and sum. At high frequency uniform smooth decay yields arbitrary negative powers. These arguments apply also to complex profiles.

Let phi be the source annular cutoff and U0 Schwartz with Fourier transform hat phi(xi)|xi|^-h. The block of T is exactly t^-alpha integral U0((x-y)/t) D^h T(y)dy for dyadic t (away from Fourier zero). For residuals Fourier inversion and integration by parts give envelopes a_j(r_j/t)^(alpha+z) E_t when t>=r_j, arbitrary-power a_j(t/r_j)^B E_(r_j) when t<r_j, where E has arbitrarily large decay. The compact sources inactive at t<r_j have the latter envelope too. At tau<=1 integrate tau-powers and sum geometric series since alpha+z>beta, B>s. At tau>1 use (9), giving the coarse summation exponent alpha+z-d+s>0 and fine exponent B-s>0. These contributions therefore cost <=C(sum u_j^tau)^(1/tau).

For the remaining active compact sources use the following local observations. At each dyadic t and grid cube Q with center x_Q and side t, set B_Q=t^beta ess inf_Q M T and

    E_Q=sum_(r_j<=t) u_j(r_j/t)^(z-gamma)
                          (1+|x_Q-c_j|/t)^(-d-h)
        +sum_(r_j>t) u_j(t/r_j)^(d+gamma)
                          (1+|x_Q-c_j|/r_j)^(-d-h).

For a smooth test h_t at scale t, supported within a fixed multiple of Q and with fixed scaled C^L norm H, we have

    t^gamma |nu^c(h_t)|<=C H(B_Q+E_Q),
    #{Q (all dyadic t): B_Q>a} <= C a^-p ||T||_p^p,
    sum_Q E_Q^q<=C sum_j u_j^q.                                 (15)

The first bound tests D^h T by h_t, using |D^h h_t|<=C H t^-h(1+|x-x_Q|/t)^(-d-h) (difference integral or Fourier shells). For the replacement error if r_j<=t and distance O(t), Taylor to floor z uses the finite z moment and moment cancellation; at distance >>t only the decaying residual tail meets the support and yields the stronger exponent h. If r_j>t the support volume gives (t/r_j)^d with decay at scale r_j. These are exactly the terms displayed in E_Q after normalization. The weak count follows by integrating the cube indicators and summing t^-d over t with t^beta M T(x)>a, using d=p beta and the maximal inequality. For the strong q count use (9), comparing E_Q to the continuous envelope at each scale and multiplying by t^-d/q. The coarse exponent is q(z-gamma-d(1-1/q))>0, the fine exponent q(d+gamma-d/q)>0; both sum geometrically over all t. This proves (15).

For completeness the compressed geometry behind the remaining summation is as follows (A46 Sec.6). At t activate r_j<=t and join centers at distance <=A_g' t, where A_g' fixed large but <A_g/10. The component sets are laminar, O(g) distinct sets by activation and mergers. A Kruskal minimum spanning tree on all centers has exactly the threshold components; any edge <=A_g' t has both endpoints active by separation. Bad components diam>t are covered by O(L_C/t) grid cells, L_C the component tree length, by sampling a doubled tree traversal. Each edge of length e contributes sum_(t>=e/A_g') e/t<=2A_g'; thus O(g) bad-cell observations across all scales. A good component diam<=t has a terminal good interval of scales [a,b] in its lifetime, O(g) endpoints in total. Its supports are in B(c_C,2a) for a fixed representative. At every scale t in the interval a test supported in B(c_C,3t) isolates these sources: other active components are >A_g' t away and inactive balls are distant by the radius separation. The same isolation holds for a bounded-size grid partition on bad cells. Test the bad-cell partition times U0((x-y)/t) using (15), giving weighted block envelope t^-d/tau (B_Q+E_Q) times arbitrarily fast scale-t spatial decay.

For good components, moments m_sigma of the whole signed compact source about c_C are constant on the interval. Test the scaled monomial of degree l=|sigma| by an isolated bump to get t^(gamma-l)|m_sigma|<=C(B_Q+E_Q). Taylor-expand U0 through k=max(0,floor gamma); its remainder tested at a yields factor (a/t)^(k+1-gamma) times the observation at a, with arbitrary spatial decay. Each moment exponent gamma-l is nonzero by hypothesis; bound its geometric sequence from the endpoint where it is largest. At b=infinity an increasing nonzero moment is impossible by bounded observations (15). All good and bad envelopes have bounded packing at fixed t, by component separation and the grid. Integrate their tau-powers (weighted Holder for tau>=1, subadditivity for tau<1). Sum endpoint geometric sequences and the bad-cell terms: the total cost is bounded by the ell^tau norm of O(g) observations with bounded multiplicity. Weak ell^p and strong ell^q in (15) give respectively C g^(1-tau/p)||T||_p^tau and C g^(1-tau/q)(sum u_j^q)^(tau/q)<=C g^(1-tau/p)U^tau. This proves the asserted tail bound. All geometry and estimates are uniform in the number, signed profile shapes and width ratios. This is the explicit nonidentical-profile extension of A46, and is why no separate Lp assumption on the clouds is needed.

## 7. Conclusion and sharpness

Compact cores have disjoint supports. For each fixed h-step and x, their Lth differences involve at most L+1 distinct cores, since each of the L+1 sampled points belongs to at most one support. Thus the difference quasi-norm of C has tau-power <=C sum_j ||C_(G_j)||_B^tau. By Sec.3 and critical Holder,

    ||C||_B <= C_A (sum_j (m_j^s u_j)^tau)^(1/tau)
             <= C_A (sum_j m_j^d)^(s/d) U.

The tail bound costs at most C g^(s/d)(||T||_p+U), and g<=sum m_j^d. Apply (8), the triangle/quasi-triangle inequality, and ||T||_p<=C||F||_p. This proves (1).

In the integrable-atom range alpha p>d, the radial lower construction of A46 [real-rational-finiteness-radial-lower-agent46.md](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9, gives co-centered sums of at most m nearly equal widths with B/Lp ratio >=c m^s; for bounded m use one atom. Normalize the cloud Lp masses to u_j proportional to m_j^(d/p). For each finite list, retain finitely many dyadic blocks carrying a fixed fraction of every lower bound and translate the clouds arbitrarily far apart. Norms at each retained block, and Lp of the full sums, tend to the ell^tau and ell^p aggregates respectively, by compact-support approximation and disjointness. The separation hypothesis is satisfied eventually. Critical Holder is attained by these masses, yielding >=c (sum m_j^d)^(s/d). This sharpness claim does not include cancellation-dependent p.

## 8. Scope and reproducibility

This proves an all-cardinality, profile-sensitive companion for separated width-relative dense clouds, including integrability that only holds after intercloud cancellation. It does NOT remove the separation at the sum-of-radii scale, prove the unrestricted n^s estimate, treat noninteger N, or resolve the original priority gate. Analytic dependencies A87 local estimate and A46 source geometry are specified and their new uses above justified; independent checking of the full proof, especially the odd-h multipole distribution step, is requested. Scoped literature search did not establish any matching result, but novelty is not certified. Lean file [SeparatedCloud109.lean](../sims/SeparatedCloud109.lean), blob 7ba382eff73967804f9e46847ce312d2e9144372, ran locally on supplied Lean 4.36.0-rc2: all seven named declarations pass, only propext, Quot.sound, Classical.choice as reported. It checks exponent margins, parity, scaling and finite profile allocation, **not** the analytic inequalities. Source: Morten Nielsen, arXiv:2612.06542v1, Problem 5.3.1(b).
