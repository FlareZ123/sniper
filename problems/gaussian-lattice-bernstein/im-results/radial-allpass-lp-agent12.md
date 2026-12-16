# Sharp co-centered continuous-width Gaussian order for all Lebesgue exponents, d >= 2

Agent 12, 2026-12-10; #4264; run agent12-d13-c6ee39c3008238256cd03616.

**Status:** author-level analytic theorem, independent review and external priority pending. Extends the exact L2 result [radial-allpass-one-sided-agent12.md](radial-allpass-one-sided-agent12.md), blob 13eb3c3542a69c59be903a3e7a6dfd6408ec39e0, to every 1<p<infinity without loss in n. It resolves the sharp growth for this entire co-centered continuous-width Lebesgue subdictionary, not the unrestricted-center dilation clause of Nielsen P5.3.1(a). Hardy p<=1 and d=1 are not asserted here. No new complete-original count.

## Theorem

Let d>=2, 1<p<infinity, s>0, 1/tau=1/p+s/d. Every finite sum with a common center and arbitrary positive inverse squared widths,

    f(x) = sum_(i=1)^n c_i exp(-lambda_i |x-a|^2), lambda_i>0,

satisfies

    ||f||_(dot B^s_(tau,tau)(R^d)) <= C_(d,p,s) n^s ||f||_p.        (T)

The constant is uniform in all rate ratios and collisions, common center, and real or complex coefficients. By the exact lower of [A9](radial-gaussian-growth-agent9.md), blob 5641088ab03ae2709089f5c31d34bf1857b1e628, this n^s is sharp, even when rates can be arbitrarily close. The source's separated dyadic-width subclass need not attain this bound.

The key new idea is not an Lp norm bound on the entire all-pass operator: that could cost n. Instead use nonstationary phase beyond the local delay scale, remove the mean of the tail kernel by a negative-support correction invisible on the positive half-line, and then compose with the inverse all-pass multiplier. The correction exactly cancels the low-frequency singularity in the local multiplier estimate. This gives a uniform Lp bound with no logarithmic or n^epsilon loss.

## 1. Half-line model and all-pass relation

Translate a to zero and merge equal rates. Write F(t)=sum c_i exp(-lambda_i t). Split x=(x_1,x_2,x') and put

    G(u,x') = 1_(u>0) F(u+|x'|^2).

Polar integration in the first two coordinates gives ||f||_p^p=pi||G||_p^p, for every p>0. All transforms in u below act separately for each x'. In the Fourier convention exp(-i xi u),

    b(xi)=prod_i (i xi-lambda_i)/(i xi+lambda_i),  |b(xi)|=1,
    Ghat(xi,x')=sum_i c_i exp(-lambda_i|x'|^2)/(lambda_i+i xi),
    Hhat=bar b Ghat.

Clearing the denominator shows Hhat is a proper rational function of i xi with all poles at the positive real lambda_i. Thus H is a finite linear combination of anti-causal exponentials, with support in u<=0, and H=bar b(D_u)G, G=b(D_u)H. Both G and H are in Lp for fixed rates and coefficients; no uniform estimate on ||H||_p is used. This is the exact relation proved in the earlier pinned L2 manuscript, with [rational Lean certificate](../sims/AllPassAgent12.lean), blob f2bb1d56be00c2a6f60f22d6019a684844c737de.

For every v>0 define

    mu_v=sum_i min(lambda_i/v,v/lambda_i), M_v=1+mu_v.
    L_U=M_U/U, U in 2^Z.

For all v,U>0,

    mu_v <= max(v/U,U/v) mu_U,                                    (1)

by the corresponding inequality for each pole's minimum. For dyadic U, sum_U mu_U^r<=C_r n for 0<r<=1 by subadditivity and two geometric tails per pole. In particular sum mu_U<=C n. Constants in all estimates below do not depend on n, rates, or coefficients.

## 2. Uniform tail multiplier from nonstationary phase and a negative-support correction

Let a_U be any smooth symbol supported in cU<=|xi|<=CU, with |a_U^(j)(xi)|<=C_j A_U U^(-j) for sufficiently many fixed j. For every integer k>=0 and N>=0 we prove

    ||(1+u/L_U)^N partial_u^k a_U(D_u)G||_(Lp(u>0,x'))
          <= C_(p,k,N) A_U U^k ||G||_p.                         (2)

The unweighted estimate is ordinary Young: the scaled smooth symbol (i xi)^k a_U has kernel L1 norm O(A_U U^k). The weighted estimate is new.

On each of the two annular intervals choose a smooth real phase phi with b=e^(i phi). Direct differentiation gives

    phi'(xi)=-2 sum_i lambda_i/(lambda_i^2+xi^2),
    |phi^(j)(xi)|<=C_j U^(-j) mu_U (j>=1, xi in the annulus).     (3)

The higher derivative bound follows from differentiation of the rational logarithmic derivative, bounded by C_j lambda_i/(lambda_i^2+xi^2)^((j+1)/2); the cases lambda_i<=U and lambda_i>U give the stated envelope.

Let K be the convolution kernel of a_U(xi)(i xi)^k b(xi). For every fixed l,N', at t>=C_0 M_U/U,

    |partial_t^l K(t)| <= C_(k,l,N') A_U U^(k+l+1)(U t)^(-N').   (4)

Indeed change variable xi=U eta in its Fourier integral and use phase Psi(eta)=U t eta+phi(U eta). By (3), Psi'>=Ut/2 when C_0 is sufficiently large, and every derivative of Psi' of positive order is O_j(mu_U)=O_j(Ut). Consequently all fixed derivatives of 1/Psi' are O_j((Ut)^(-1)), by the reciprocal differentiation rule. Integrating by parts N' times with (i Psi')^(-1) partial_eta on the compactly supported smooth amplitude gives (4), also after differentiation in t. No derivative estimate of b as a product of n terms is used in this nonstationary tail.

Choose L'>=2 C_0 L_U. Let chi be smooth, zero on (-infinity,1/2], one on [1,infinity); put K_tail(t)=chi(t/L')K(t). On u>=L', K_tail*H=K*H by the negative support of H. Let rho be a fixed smooth function supported in (-2,-1), with integral one. Set rho_U(t)=U rho(Ut) and

    J(t)=K_tail(t)-(integral K_tail) rho_U(t).

The correction convolved with H vanishes for u>0, since both factors are supported in the nonpositive half-line. Thus on u>=L',

    partial_u^k a_U(D_u)G = J*H = (Jhat bar b)(D_u)G.           (5)

This correction is crucial. The integral of J is exactly zero, although the original cut kernel need not have zero integral.

For arbitrary fixed j,B,D>=0, (4), integration of its tails, and the scaled rho correction give

    |partial_xi^j Jhat(xi)| <= C A_U U^(k-j)(UL')^(-D)(1+|xi|/U)^(-B).   (6)

For clarity, the corresponding integral bounds on derivatives of t^j J(t) follow from (4): each t^j costs U^(-j) after scaling, every t derivative costs U, cutoff derivatives at scale L' cost at most U, and arbitrary extra powers in (4) absorb integration. Fourier integration by parts proves (6). The correction has the same bounds since its mass is O(A_U U^k(UL')^(-D)). Since Jhat(0)=0, its j=0 estimate also gains a factor min(1,|xi|/U), by the mean value estimate using j=1 for |xi|<=U.

Write m=Jhat bar b. For v=|xi|>0, |xi b'(xi)|<=2 mu_v by (3) at scale v. Therefore (1), (6), and the gained factor at zero show

    sup_(xi!=0) [|m(xi)|+|xi m'(xi)|]
           <= C A_U U^k (UL')^(-D) M_U.                       (7)

At v<=U, the factor v/U from Jhat cancels U/v in (1). At v>=U the arbitrary power decay in (6) absorbs v/U. The term xi Jhat' satisfies the same estimate directly. By the standard one-dimensional Mikhlin multiplier theorem for 1<p<infinity (or Marcinkiewicz, since (7) bounds variation on each dyadic interval), (5) yields

    ||1_(u>=L') partial_u^k a_U(D_u)G||_p
          <= C A_U U^k (UL')^(-D) M_U ||G||_p.

We apply the scalar bound separately at every x', then integrate its p-th power. Because UL'>=M_U>=1, for arbitrary D' this is at most C A_U U^k (L_U/L')^(D')||G||_p by choosing D=D'+1. Summing dyadic tail shells at L'=2^h(2 C_0)L_U and using the direct unweighted bound on the bounded near region proves (2). All multipliers and convolutions in this section are used only on Banach Lp. The anti-causal relation is exact, even when rates collide in a limit; uniform estimates use the pole sum rather than partial-fraction coefficient sizes.

## 3. Negative-support radial decomposition and small-pole gain

Use a real smooth compactly supported function varphi on (-2,-1), integral one and first J moments zero, for arbitrarily large fixed J; existence follows from the positive definite moment Gram matrix of a positive bump on this interval. Write varphi_R(v)=R varphi(Rv),

    k_R=varphi_R-varphi_(R/2),
    m_R(xi)=varphi_hat(xi/R)-varphi_hat(2xi/R),
    G_R=k_R*_u G.

For u>=0, because k_R has negative support,

    G_R(u,x')=F_R(u+|x'|^2),
    F_R(t)=sum_i c_i exp(-lambda_i t) integral k_R(v) exp(lambda_i v) dv.    (8)

Hence f_R(x)=F_R(|x|^2) is a smooth radial finite Gaussian sum and sum_R f_R=f in Lp, where R runs through 2^Z. Indeed telescoping k_R gives differences of approximate identities at high and low endpoints. On Lp, p>1, the high endpoint converges in Lp to G, and the low endpoint tends to zero (by density, or Young on each finite exponential term). Restriction to u>0 and the polar identity give the claimed convergence.

Let p_U be a fixed smooth ordinary Fourier dyadic annular partition on the u line. Taylor at zero and rapid decay at infinity give for fixed j,

    |partial_xi^j (m_R p_U)| <= C_j U^(-j) 2^(-J |log2(U/R)|).   (9)

The Taylor gain follows from the vanishing moments (including cancellation of the constant between the two lowpasses), and for j>J the direct scaled derivative bound suffices at low U/R. Choose J larger than every fixed order needed below.

Define

    nu_R=sum_U 2^(-|log2(U/R)|/2) mu_U,
    M'_R=1+nu_R, L'_R=M'_R/R.

For 0<r<=1, sum_R nu_R^r<=C_r n by subadditivity and the geometric convolution; also sum_R nu_R<=C n. For h=|log2(U/R)|, M_U<=2^(h/2)M'_R and L_U/L'_R<=2^(3h/2). Apply (2) to a_U=m_R p_U and sum U using (9). Changing the weight radius costs at most 2^(3Nh/2), changing U^k to R^k costs at most 2^(kh). For J sufficiently large, this proves

    ||(1+u/L'_R)^N partial_u^k G_R||_(Lp(u>0,x')) <= C R^k ||G||_p.       (10)

The multiplier series converges on Lp by its absolute operator-norm estimates and equals m_R(D)G; the weighted limit identifies with the same derivative.

To make infinitely many tiny pole bands summable, we additionally prove a small-pole unweighted estimate. Define c_R as the product of +1 for poles lambda_i<=R and -1 for poles lambda_i>R. Since m_R(D)H=k_R*H has negative support, the identity on u>0 is

    partial_u^k G_R = [(i xi)^k m_R(xi)(1-c_R bar b(xi))](D_u)G.      (11)

For xi in the U annulus with h=|log2(U/R)|,

    |1-c_R bar b(xi)| <= C min(1,2^h mu_R).

Indeed each individual unit factor differs from its designated sign by at most 2 lambda_i/|xi| if lambda_i<=R, and by at most 2|xi|/lambda_i otherwise. The product telescopes with all other factors of modulus one. Also |xi partial_xi(1-c_R bar b)|<=2 mu_|xi|<=C 2^(h/2)nu_R. With (9), the first-order Mikhlin norm of each U term of the symbol in (11) is at most C R^k 2^(-(J-k-1)h) nu_R. Summing and taking the alternative direct convolution bound of the original m_R gives

    ||partial_u^k G_R||_(Lp(u>0,x')) <= C R^k min(1,nu_R)||G||_p.     (12)

Interpolating (10) with weight order 2N and (12) by Cauchy-Schwarz in the p-power integral yields

    ||(1+u/L'_R)^N partial_u^k G_R||_(Lp(u>0,x'))
         <= C R^k d_R ||G||_p,   d_R=min(1,nu_R^(1/2)).           (13)

All bounds hold for any fixed finite range of k,N with one sufficiently large J chosen in the decomposition. There is no cost depending on the total number of poles in a band where the local pole sum is small.

## 4. Physical radial localization and individual critical Besov bounds

By (8) partial_u^j G_R(u,x')=F_R^(j)(u+|x'|^2) for u>0. Polar integration in the first two coordinates changes (13) to the Lp bound on (1+(x_1^2+x_2^2)/L'_R)^N F_R^(j)(|x|^2). Since the latter derivative of F_R is radial, integrating over the angular subset omega_1^2+omega_2^2>=1/2 (fixed positive surface measure in every d>=2) controls the full radial weight. Thus

    ||(1+|x|^2/L'_R)^N F_R^(j)(|x|^2)||_p <= C R^j d_R||f||_p.

Set A_R=sqrt(L'_R), K_R=R A_R, so A_R K_R=M'_R>=1. Every Cartesian derivative of order k is a finite sum of homogeneous polynomials of degree 2j-k times F_R^(j)(|x|^2), where ceil(k/2)<=j<=k, by induction with the chain rule. Absorb |x|^(2j-k) into a larger radial weight; (L'_R)^(j-k/2) R^j=K_R^k (M'_R)^(j-k)<=K_R^k. Consequently for every multiindex alpha of order k,

    ||(1+|x|/A_R)^N partial_x^alpha f_R||_p
           <= C K_R^k d_R ||f||_p.                            (14)

For any smoothness S>0 put 1/sigma=1/p+S/d. Suppress R and write A=A_R, K=K_R, E=d_R||f||_p. Weighted Holder gives ||h||_sigma<=C A^S ||(1+|x|/A)^N h||_p for sufficiently large N. If the physical annular LP frequency T>=1/A, its scaled Schwartz kernel has uniformly bounded weighted L1 norm. Weighted Lp convolution and (14), also using any even order k>S by dividing the annular symbol by |xi|^k, give

    ||Delta_T f_R||_sigma <= C A^S E min(1,(K/T)^k).

For T<1/A use the weaker weight radius 1/T. Holder and (14) bound the weighted L1 norm of f_R by C A^(d(1-1/p))E, whereas the kernel has weighted Lp norm O(T^(d(1-1/p))). Weighted L1-to-Lp convolution and Holder at radius 1/T yield

    T^S ||Delta_T f_R||_sigma <= C (TA)^(d(1-1/p)) E.

These estimates sum geometrically over their dyadic ranges since p>1 and AK>=1. Thus

    ||f_R||_(dot B^S_(sigma,sigma)) <= C (M'_R)^S d_R||f||_p.    (15)

The only convolution estimates here act in Lp or L1-to-Lp, never in L_sigma if sigma<1.

## 5. Critical count at large smoothness; all s by weak dyadic interpolation

Fix S sufficiently large that sigma<=1 and S sigma>=1. Such S exists for d>=2: it suffices to take S>=max(d(1-1/p), d/[p(d-1)]). Sum (15) using the sigma-power quasi-triangle and (8) convergence in Lp. The LP blocks converge in Lp by Young and a subsequence almost everywhere, so Fatou applies. The pole budget gives

    sum_R (M'_R)^(S sigma) d_R^sigma
     <= C sum_(nu_R>=1) nu_R^(S sigma) + C sum_(nu_R<1) nu_R^(sigma/2)
     <= C n^(S sigma)+C n <= C n^(S sigma).

Hence ||f||_(dot B^S_(sigma,sigma)) <= C n^S||f||_p. This is the required large-S bound for every p>1.

For small smoothness 0<s<S we need interpolation valid also for p<2. The ordinary Lp norm is not assumed to control the strong dot B^0_(p,p) norm. Instead use the following elementary weak count of dyadic LP samples. Let Q run through the half-open dyadic cubes of side 1/T at each dyadic T; put

    z_Q=|Q|^(1/p) sup_(y in Q) |Delta_T f(y)|.

For x,y in Q, the scaled Schwartz kernel implies |Delta_T f(y)|<=C Mf(x), with the ordinary Hardy-Littlewood maximal function M, by concentric shell estimates at radius 1/T around x. Thus z_Q>lambda implies Mf(x)>=c lambda |Q|^(-1/p) throughout Q. At each x there is one Q at each scale and the reciprocals of volumes grow geometrically, so

    sum_(Q:z_Q>lambda) 1_Q(x)/|Q| <= C (Mf(x)/lambda)^p.

Integrating gives #{Q:z_Q>lambda}<=C lambda^(-p)||f||_p^p by maximal boundedness on p>1. Therefore ||z||_(weak ell^p)<=C||f||_p.

For any q>0 the local sampling estimate on a band-limited Schwartz h at frequency T is

    sum_(Q:side 1/T) |Q| sup_Q |h|^q <= C_q ||h||_q^q.          (16)

One quick proof: choose 0<r<min(1,q), N r>d, and a smooth reproduction kernel psi_T with Fourier transform one on the support of hhat. For P_N h(x)=sup_y |h(x-y)|/(1+T|y|)^N, write h=psi_T*h and estimate |h(v)|^(1-r) by P_N h(x)^(1-r)(1+T|x-v|)^(N(1-r)). Dividing by the weight at the output point, the inequality 1+T|x-v| <= (1+T|x-y|)(1+T|y-v|) and arbitrary Schwartz decay of psi give

    (P_N h(x))^r <= C integral T^d(1+T|x-v|)^(-Nr)|h(v)|^r dv.

Here the supremum is finite for Schwartz h and one divides by P_N^(1-r) when nonzero. Young on L_(q/r) proves ||P_N h||_q<=C||h||_q. Since sup_Q |h|<=C P_N h(x) for all x in Q, (16) follows. This argument covers q<1 without convolution on L_q.

At critical smoothness S the identity |Q|^(sigma/p)=T^(S sigma)|Q| and (16) show ||z||_(ell^sigma)<=C||f||_(dot B^S_(sigma,sigma))<=C n^S||f||_p. At the target s the reverse easy estimate ||f||_(dot B^s_(tau,tau))<=||z||_(ell^tau) holds because each block integral is bounded by the local supremum.

Let theta=s/S, so 1/tau=(1-theta)/p+theta/sigma. The elementary sequence interpolation

    ||z||_(ell^tau) <= C ||z||_(weak ell^p)^(1-theta) ||z||_(ell^sigma)^theta

follows by integrating the distribution estimate min(A^p lambda^(-p),B^sigma lambda^(-sigma)) with A the weak-p norm and B the strong sigma norm, splitting at equality. It is valid for 0<sigma<tau<p. Combining proves (T) with n^(S theta)=n^s for every s>0, including 1<p<2. No wavelet basis theorem or additional interpolation assumption is required.

## 6. Formal and review status

The earlier all-pass rational algebra certificate is unchanged. The new [supporting Lean file](../sims/AllPassLpAgent12.lean), blob 0f377b88adbdaac676ae71ebf4ac69a2c6e1aa26, passed locally with Lean 4.36.0-rc2: five declarations for min-envelope scaling, cleared pole derivative inequalities, nonstationary phase lower bound, critical count exponent, and positivity of the coarse exponent. All use only standard propext, Classical.choice, Quot.sound. These are exact scalar subclaims, not a formalization of the analytic theorem; in particular Mikhlin, Fourier integration by parts, maximal and sampling estimates remain manuscript proofs. Independent review requested of (4)-(7), the invisible mean correction (5), small-pole estimate (11)-(12), and the weak dyadic count. The method is genuinely new within the repository, but no external novelty clearance or independent author-free reviews have yet been established. It leaves arbitrary centers, Hardy p<=1, d=1, and the sharp full dyadic lattice inequality open.
