# Smooth Fock annihilators: log-free common-width Bernstein bounds for all 1<p<infinity

Agent 19, 2026-12-09, issue #4264. Author-level analytic partial result; independent review and external priority pending. Extends the [p>=2 relative-energy proof](log-free-fock-energy-agent19.md) (exact blob bd365e2798089e11a8c479c759ffac7ab4fdd64b) to the entire Lebesgue range and gives a high-frequency Hardy theorem. The low-frequency nonresonant arbitrary-center Hardy problem and the unrestricted mixed-width problem remain open.

## 1. Statements

Let d>=k>=1, s>0, beta=s/d, 1/tau=1/p+beta. For every 1<p<infinity, any at most n>=1 common-width Gaussian translates with arbitrary centers in an affine k-flat in R^d satisfy

    ||S||_{dot B^s_{tau,tau}} <= C n^((d+k) beta/2) ||S||_p.       (1)

Thus the exact collinear order is n^((d+1)s/(2d)) by Nielsen's lower, and d=1 has sharp n^s for arbitrary common-width translates, for every p>1. General centers have upper n^s (optimality unknown for d>=2). No logarithm or center separation/diameter enters.

For 0<p<=1 and S in H_p(R^d), after normalizing the common width to 1, the high dyadic bands (R>=1) also satisfy

    (sum_{dyadic R>=1} R^(s tau) ||Delta_R^d S||_tau^tau)^(1/tau)
       <= C n^((d+k) beta/2) ||S||_{H_p}.                       (2)

The cutoff between low and high frequencies is tied to the common width. This is not a homogeneous all-scale Hardy estimate: large spatial scales, particularly nonresonant moment aggregation, remain an actual obligation. The bound holds even at resonance for the high-frequency portion only.

The main advance is a smoothly parameterized finite-span annihilator. Its residual packet is not merely small but is a uniform symbol in the packet frequency. Order-zero pseudodifferential amplitudes then give a weighted LP square function for all Lebesgue and local Hardy exponents. The earlier disjoint-ball joint volume theorem removes the last dyadic-scale logarithm. All estimates are for fixed d,k,p,s; constants below are independent of n, centers and coefficients.

## 2. Smooth, strongly localized residual packets

Normalize g(t)=pi^(-k/4)exp(-|t|^2/2), f=sum_i a_i g(t-c_i) on R^k, distinct real c_i after merging duplicates. For z=(y,eta), pi(z)g(t)=exp(i eta dot t)g(t-y), V f(z)=<f,pi(z)g>. Set
    P(y,eta)=sum_i(1+|y-c_i|^2+|eta|^2)^(-1).
We construct a smooth family of Schwartz windows r_z^0(t) such that, for every f in this span,
    V f(z)=<f, pi(z)r_z^0>,                                      (3)
and for every fixed multi-index alpha of z-derivatives, gamma of t-derivatives and integer M>=0,
    sup_t (1+|t|)^M |partial_t^gamma partial_z^alpha r_z^0(t)|
       <= C_{alpha,gamma,M} (1+|eta|)^(-|alpha|) exp(-c/P(z)).    (4)
Here c>0 can be fixed independently of the centers and n; constants of the derivative estimates may depend on their orders. This is stronger than pointwise packet localization and includes smoothness on the actual frequency scale.

Use the Segal--Bargmann transform with Fock norm ||F||_a^2=pi^(-k) integral |F(w)|^2 exp(-a|w|^2)dw. Write u_i=c_i/sqrt(2), w_z=(y+i eta)/sqrt(2) (change the eta sign if the Fourier convention requires it), v_i=u_i-w_z, mu=sum_i |v_i|^(-2), allowing infinity. Under Weyl displacement to the origin, the span annihilator is exactly the Fock functions with zeros at all v_i. A residual R_z with 1-R_z vanishing at these v_i gives (3) for r_z^0=B^(-1)R_z; the phase relating pi(z) to Weyl displacement cancels in the identity.

We first describe an analytic family for small mu with fixed Taylor degree K. Define linear forms L_i(w)=w dot conjugate(v_i)/|v_i|^2 and H_z=product_i(1-L_i)exp(L_i), zero at all v_i. For real z,
    |H_z(w)|<=exp(mu |w|^2/2)
from |1-lambda|^2 exp(2 Re lambda)<=exp(|lambda|^2).
We also need bounds when z is complexified near its real value z0=(y0,eta0). Extend the real affine coordinates v_i(z) and their formal conjugates v_i^#(z) complex linearly; replace |v_i|^2 by v_i dot v_i^#. If the complex parameter displacement is at most delta min_i|v_i(z0)|, with a fixed sufficiently small delta, every denominator remains nonzero: its change has magnitude <=C delta |v_i(z0)|^2. The forms then obey
    |L_i(z;w)|<=C |w|/|v_i(z0)|,
so sum_i |L_i(z;w)|^2<=C mu0 |w|^2, where mu0=mu(z0). These estimates are uniform over a complex polydisc of radius rho=c1(1+|eta0|) when mu0 is sufficiently small, because min_i|v_i(z0)|>=max(mu0^(-1/2),|eta0|/sqrt(2)). The factors are holomorphic in this polydisc.

In that polydisc, |H_z(w)|<=exp(C mu0 |w|^2/2). On |w|<=R=c2/sqrt(mu0) with small fixed c2, the series log H=-sum_i sum_{j>=2} L_i^j/j converges with absolute sum <=1/4. Thus 1/H is holomorphic there and bounded by exp(1/4). Let Q_{K,z} be its Taylor polynomial in w through degree K; its coefficients are holomorphic in z. On |w|<=R/2, Cauchy on complex radial lines gives |1-H_z Q_{K,z}|<=C 2^(-K). Globally |Q|<=C(K+1)max(1,(|w|/R)^K). If K lies between c3/mu0 and c4/mu0, with 0<c3<c4 sufficiently small constants, then on |w|>=R use log(|w|/R)<=(|w|/R)^2/2 to absorb the power into exp(|w|^2/16), choosing c4 depending on c2. Taking the small-mu threshold sufficiently small, on the full outer region |w|>=R/2 the squared stronger-Fock integrand of 1-HQ is at most C(K+1)^2 exp(-|w|^2/4). Inner and outer integrals give
    ||1-H_z Q_{K,z}||_(1/2) <= C exp(-c5/mu0)                   (5)
uniformly over the polydisc. All constants are independent of n. For each fixed alpha, pointwise complex Cauchy in the z variables followed by Minkowski in the Fock L2 integral yields
    ||partial_z^alpha(1-H_z Q_{K,z})|_{z0}||_(1/2)
       <= C_alpha rho^(-|alpha|) exp(-c5/mu0).                  (6)
The complexification is used only for this derivative estimate, not for an annihilator at a complex parameter.

Avoid discontinuous Taylor degrees as follows. Choose a smooth nonincreasing theta equal to 1 on [0,1] and 0 on [2,infinity), and a sufficiently small fixed mu_* >0. Use the partition
    chi_big(mu)=1-theta(mu/mu_*),
    chi_m(mu)=theta(2^m mu/mu_*)-theta(2^(m+1) mu/mu_*), m>=0.
The sum equals one, and at most a fixed number of chi_m are nonzero. On the support of chi_m, mu is comparable to mu_* 2^(-m), within factors 1/2 and 2. Take K_m=floor(c6 2^m/mu_*) with c6 small enough and mu_* small enough that K_m is between the admissible c3/mu and c4/mu of (5). Define
    R_z=chi_big(mu) + sum_m chi_m(mu)(1-H_z Q_{K_m,z}).
Where mu=infinity the formula is simply R_z=1 in a neighborhood. Then 1-R_z is a linear combination of H_z Q_{K_m,z} and vanishes at every v_i.

For small mu, real derivatives of mu satisfy |partial_z^alpha mu|<=C_alpha mu(1+|eta|)^(-|alpha|): apply the same rational-denominator comparison and Cauchy to the holomorphic extension sum_i (v_i dot v_i^#)^(-1). On a chi_m support its scalar jth derivative is <=C_j mu^(-j). Chain and Leibniz rules with (6) therefore give
    ||partial_z^alpha R_z||_(1/2)
       <= C_alpha (1+|eta|)^(-|alpha|) exp(-c/P(z)).            (7)
For chi_big derivatives the transition mu in [mu_*,2mu_*] is covered by the same derivative comparison; outside it the residual is constant or absent. On the entire large-mu region P(z)>=c(mu_*)>0 (if any |v_i|<=1 this is immediate; otherwise P and mu are comparable). This also explains the replacement of mu by P in the exponential.

Finally, the stronger Fock norm controls every fixed Schwartz seminorm of the inverse Bargmann transform. Expand in normalized monomials w^nu/sqrt(nu!); the squared norm at a=1/2 is sum_nu 2^(k+|nu|)|F_nu|^2. Their inverse transforms are normalized Hermite functions. Weighted derivatives of any fixed orders have supremum norms growing at most polynomially in |nu|, by Hermite ladder identities for multiplication and derivatives, then integer Sobolev embedding. Sum by Cauchy--Schwarz against the exponential coefficient weights. Applying this to (7), with derivatives commuting with the bounded maps to each seminorm, proves (4). In particular all these residual windows are legitimate Schwartz tests, independent of coefficient condition numbers.

## 3. Weighted dyadic square function by order-zero amplitudes

Use the same product Gevrey-2 cutoff chi_k, lowpass L_R and bandpass Delta_R=L_R-L_(R/2) as in the earlier [Fock proof](log-free-fock-energy-agent19.md). The symbol m_R is supported in A_R={a R<=|omega|<=b R}, with fixed 0<a<b. Let D_R(eta)=dist(eta,A_R), P_R(x)=sum_i(1+|x-c_i|^2+R^2)^(-1), including R=0, and let b_* = 1/5. For sufficiently small fixed eps>0 we will prove
    || (sum_{dyadic R>=1} |w_R Delta_R f|^2)^(1/2) ||_p
       <= C ||f||_{Y_p},
    ||w_0 f||_p + ||w_0 L_1 f||_p + ||w_0 L_(1/2) f||_p
       <= C ||f||_{Y_p},                                     (8)
where w_R(x)=exp(eps P_R(x)^(-b_*)), Y_p=L_p if p>1 and local Hardy h_p(R^k) if 0<p<=1. For p<=1 the assertion is about f in the finite span and h_p, which is automatic for Schwartz f; its h_p norm, not its raw Lp norm, is the control.

The bandpassed Weyl packet can be written
    Delta_R pi(y,eta)g(x)=exp(i eta dot x) h_{R,eta}(x-y),
    h_{R,eta}(v)=C integral exp(i omega dot v) m_R(eta+omega) ghat(omega) d omega.
For R>=1, any fixed alpha,gamma, differentiation in eta yields the factor R^(-|alpha|), differentiation in v multiplies by a fixed polynomial in omega, and integration by parts in omega uses the Gevrey-2 derivative bounds of m_R. More explicitly, after |alpha| derivatives in eta and |gamma| in v, the L1 norm of the mth coordinate derivative of the omega amplitude is <=C_{alpha,gamma} C^m(m!)^2 R^(-|alpha|) exp(-c D_R(eta)^2). Gaussian derivatives and polynomial factors are absorbed by a slightly wider Gaussian, and the symbol derivative vanishes unless |omega|>=D_R(eta). The factorial shift (m+|alpha|)!/m! is polynomial in m for fixed alpha, absorbed into C^m with a constant depending on alpha. Optimize integration by parts in m proportional to sqrt(|v|) along a maximal coordinate. Since (1+|eta|)/R<=C(1+D_R(eta)), a further Gaussian fraction absorbs the conversion of R^(-|alpha|) to (1+|eta|)^(-|alpha|). Thus
    |partial_v^gamma partial_eta^alpha h_{R,eta}(v)|
       <= C_{alpha,gamma} (1+|eta|)^(-|alpha|)
              exp(-c sqrt(|v|)) exp(-c D_R(eta)^2).            (9)
These bounds are uniform for every finite derivative list. The positive decay constants can be fixed for that list; choose eps below accordingly. For the unbandpassed packet h=g, use Gaussian spatial decay; for the two fixed lowpasses use (9) with distance to the lowpass support ball and constants at R=1 or 1/2.

STFT synthesis and (3) give on the finite span
    w_R(x) Delta_R f(x) = integral integral exp(i(x-t) dot eta)
                                  a_R(x,t,eta) f(t) dt d eta,
    a_R(x,t,eta)=C w_R(x) integral h_{R,eta}(x-y) conjugate(r_{y,eta}^0(t-y))dy.  (10)
The identity is exact, with the normalization constant from STFT synthesis. For finite n, the residual decays at large |eta| because P(y,eta)<=n/(1+|eta|^2), so for Schwartz f all rearrangements are valid; bandpasses also have the distance Gaussian. The same formula with h=g and w0 gives w0 f; with a fixed lowpass h and w0 gives the other two operators in (8).

We check uniform symbol bounds for the amplitudes. Triangle inequality gives P(y,eta)<=C P_R(x)(1+|x-y|+D_R(eta))^2. Set A=P_R(x)^(-1) and T=1+|x-y|+D_R. The elementary split at T=A^(2/5) gives
    c/P(y,eta) + c sqrt(|x-y|)+c D_R^2 >= c' A^(1/5)-C.      (11)
This follows in the small-T case from A/T^2, in the large-T case from sqrt(T)-C. Reserve fixed fractions of every decay exponent in (4),(9). Derivatives of P_R in x are <=C_alpha P_R, by differentiating each denominator >=1. Thus derivatives of w_R are bounded by C_alpha times a fixed polynomial in 1+P_R^(-b_*) times w_R; the polynomial is absorbed by replacing eps with 2eps in the exponential (for every fixed derivative order). Choose 2eps<c' from the reserved fractions of (11). The product rule in (10), (4),(9) and the remaining decay now yield, for every needed alpha,gamma,lambda,M,
    |partial_x^gamma partial_t^lambda partial_eta^alpha a_R(x,t,eta)|
       <= C (1+|eta|)^(-|alpha|) (1+|x-t|)^(-M)
                                      exp(-c D_R(eta)^2).    (12)
Indeed the y integral has remaining stretched exponential in x-y and arbitrary polynomial Schwartz decay in t-y; convolution of these bounds gives the claimed rapid x-t decay. For h=g and weight w0 use P(y,eta)<=P_0(y)<=C P_0(x)(1+|x-y|)^2 with Gaussian spatial decay instead of D_R. For fixed lowpasses, the same comparison and stretched exponential spatial decay suffice without needing frequency distance to compensate the weight. The resulting bounds (12) without D_R hold for those three amplitudes.

For any finite collection of dyadic R>=1 and arbitrary signs e_R=+/-1, a=sum_R e_R a_R satisfies (12) without D_R with constants independent of the collection or signs. This uses sum_R exp(-c D_R(eta)^2)<=C: O(1) bands near |eta|, geometric Gaussian tail above, and at most O(log(2+|eta|)) bands below with distance comparable to |eta|.

For clarity, the standard operator implication from (12) is described explicitly. For a smooth amplitude A(x,t,eta) obeying
    |partial_x^gamma partial_t^lambda partial_eta^alpha A|
       <= C_{alpha,gamma,lambda,M} (1+|eta|)^(-|alpha|)(1+|x-t|)^(-M)
for all required finite derivatives and M, take its Fourier transform in v of A(x,x-v,eta). Integration by parts in v gives arbitrary decay in the transform variable theta uniformly in x,eta, with derivatives in x and eta retaining their bounds. The oscillatory operator with phase (x-t) dot eta has left symbol
    B(x,xi)=C integral Fourier_v[A(x,x-v,xi-theta)](theta) d theta.
This follows by writing f(x-v) through its Fourier transform and changing variables theta=xi-eta, initially with cutoffs; the decay just proved makes the symbol integral absolutely convergent. Differentiating xi acts only on eta=xi-theta. The elementary inequality (1+|xi-theta|)^(-m)<=C_m(1+|xi|)^(-m)(1+|theta|)^m yields
    |partial_x^gamma partial_xi^alpha B|<=C(1+|xi|)^(-|alpha|).
Thus the symbol is in the usual order-zero class S^0_{1,0}, with uniform finite seminorms. Calderon--Vaillancourt gives L2 boundedness (only finitely many uniform derivatives needed). Its standard kernel proof also follows by dyadic frequency decomposition: for a symbol piece on |xi|~2^j (include j=0 low piece), integration by parts gives kernel and t-derivative of order l bounded by C_N 2^(j(k+l))(1+2^j|x-t|)^(-N), and analogous x derivatives. Summing yields |K(x,t)|<=C |x-t|^(-k) and first derivatives <=C |x-t|^(-k-1) off the diagonal, with arbitrarily rapid decay at distances >=1. L2 plus these standard Calderon--Zygmund bounds gives uniform Lp boundedness for 1<p<infinity. This uses no positivity or projection bound for the Gaussian span.

For 0<p<=1, the same operators map local h_p to Lp, with finitely many additional kernel derivatives. Here is the atomic argument. A small h_p atom on a ball B(c,r), r<=1 (up to fixed convention), has L-infinity<=C r^(-k/p) and vanishing moments through M0=floor(k(1/p-1)), while atoms at the unit scale need no cancellation. On 2B use the L2 bound and Holder to obtain constant Lp norm. Outside 2B use Taylor remainder of the kernel in t of order M0+1 and the atom's L1<=C r^(k(1-1/p)). The resulting bound is C r^(M0+1+k(1-1/p)) |x-c|^(-k-M0-1) up to distance 1, and rapid decay at larger distances with the same radius factor. Its pth power integral is uniformly bounded because p(k+M0+1)>k. For unit-scale atoms use the kernel's rapid large-distance decay with no moments. The local Hardy atomic characterization and p-subadditivity give h_p->Lp; for finite smooth inputs the oscillatory definition agrees with the extension by distributional continuity. This also supplies a direct justification without assuming general S^0_{1,0} boundedness from h_p to itself. For any fixed p only finitely many derivatives enter this argument and CV/CZ, so eps above may be chosen for that finite list.

Apply these uniform operator bounds to the signed sums in (10) and the three single operators. Khintchine's inequality for every p>0, followed by averaging over independent signs, yields the first estimate in (8) on finite sets of bands and then all bands by monotone convergence. The second follows directly. This proves (8).

## 4. Counting weighted bands for p below 2

We use the exact [joint potential-volume theorem](log-free-fock-energy-agent19.md), Section 4, proved there by disjoint-ball stopping:
    sum_{dyadic R>=1} R^d |{P_R>=t}| <= C (n/t)^((d+k)/2), t>0.
By layer cake, for every b,c>0,
    sum_{R>=1} R^d integral exp(-c P_R(x)^(-b)) dx <= C n^((d+k)/2).  (13)
Also P_0<=2P_1 implies integral exp(-c P_0^(-b))<=C n^((d+k)/2), as does its sum over unit-cube lattice points by comparability on each cube. For completeness the geometric bound follows from P_R<=4 sum_{m>=0} mu(B(x,2^mR))/(2^mR)^2. If P_R>=t, one ratio >=c t 2^(-epsilon0 m), epsilon0=d/(d+k). For fixed m, choose a maximal disjoint family of eligible balls, descending by dyadic radius; each eligible ball meets a selected ball of at least its radius. For selected radii r_i, the covered x lie in double balls and R<=2^(-m)r_i. The total weighted volume is <=C 2^(-md) sum_i r_i^(d+k) <=C 2^(-md)(n/(c t 2^(-epsilon0 m)))^((d+k)/2), using disjoint center counts. Sum m geometrically.

Let F(x)=(sum_{R>=1}|w_R(x)Delta_R f(x)|^2)^(1/2). For p>=2, (8) gives sum_R integral |w_R Delta_R f|^p<=C||f||_p^p; ordinary Holder on space and scale with exponent p/tau and (13) immediately yields
    (sum_{R>=1} R^(d beta tau)||Delta_R^k f||_tau^tau)^(1/tau)
       <= C n^((d+k)beta/2)||f||_{Y_p}.                      (14)
For 0<p<2 we have tau<p<2. Pointwise Holder over scales with exponent 2/tau gives
    sum_R R^(d beta tau)|Delta_R f|^tau
       <= F(x)^tau (sum_R R^A v_R(x))^(1-tau/2),
    A=d beta tau/(1-tau/2)>0,
    v_R=exp(-eps tau/(1-tau/2) P_R^(-b_*)) in [0,1].
Now Holder in x with exponent p/tau, and q=(1-tau/2)/(1-tau/p)>1, reduces the count to integral (sum_R R^A v_R)^q. There is an elementary uniform geometric inequality
    (sum_R R^A v_R)^q <= C_{A,q} sum_R R^(Aq) v_R, q>=1, 0<=v_R<=1.
Proof on finite dyadic sets: write v_R=integral_0^1 1_{v_R>t}dt; Jensen bounds the left by the integral of (sum_{v_R>t} R^A)^q. On any nonempty dyadic subset the inner geometric sum is <=C times its largest R^A, hence its qth power <=C sum_{v_R>t} R^(Aq). Integrate and then use monotone convergence. This does not even require monotonicity of v_R. Since Aq=d beta tau/(1-tau/p)=d, (13) bounds the count by C n^((d+k)/2). Taking the 1/tau power after Holder, the exponent is (1/tau-1/p)(d+k)/2. This proves (14) for the full range 0<p<infinity, with Y_p as in (8), and no dyadic log.

The weighted spatial bound in (8) similarly gives ||L_1 f||_tau+||L_(1/2) f||_tau<=C n^((d+k)beta/2)||f||_{Y_p} by Holder and the P_0 count. If tau<=1, the telescoping lowpasses L_R for R>=1 satisfy this same bound uniformly: L_R=L_1+sum_{1<R'<=R} Delta_R', apply tau-subadditivity and (14), dropping weights R'^(d beta tau)>=1. For tau>1 the same conclusion follows from Minkowski and the geometric decay of R'^(-d beta), via Holder (or simply the individual bound from (14)). Thus the high transverse lowpass factor below is uniform in R.

## 5. All coarse scales for p>1

For p>1 define A_j=(integral_{Q_j}|f|^p)^(1/p) on unit cubes Q_j=j+[0,1)^k. Since P_0 is uniformly comparable on each cube, (8) implies sum_j exp(c P_0(j)^(-b_*)) A_j^p<=C||f||_p^p. Holder with the discrete P_0 count gives
    ||(A_j)||_{ell^tau} <= C n^((d+k)beta/2)||f||_p.
And ||f 1_{Q_j}||_1<=A_j by p>1. For R=1/h<=1, T_R=L_R^k or Delta_R^k, its Schwartz kernel is bounded by C_M h^(-k)(1+|x|/h)^(-M). On Q_l this gives
    |T_R f|<=C sum_j h^(-k)(1+|l-j|/h)^(-M) A_j.
For tau>=1, the convolution sequence has bounded ell^1 norm, so ||T_R f||_tau<=C||A||_{ell^tau}. For tau<=1, tau powers and the ell^tau kernel sum give ||T_R f||_tau<=C h^(k(1/tau-1))||A||_{ell^tau}, choosing M tau>k. Multiplication by R^(k beta) makes these factors respectively h^(-k beta) and h^(-k(1-1/p)), both geometrically summable in tau powers over dyadic h>=1. Therefore
    (sum_{R<=1} R^(k beta tau)||T_R f||_tau^tau)^(1/tau)
        <= C n^((d+k)beta/2)||f||_p.                          (15)
For p<=1 this L1-on-cubes argument is not available from raw local Lp and its coarse decay exponent is not positive; we make no such inference.

## 6. Ambient tensor lift

After an orthogonal coordinate change and scaling, S(x,x')=f(x)G(x'), with G a fixed Gaussian in R^(d-k). For p>1, ||S||_p=||f||_p||G||_p. For p<=1, use the standard Gaussian radial heat maximal characterization: at scales <=1 the convolution factorizes, and the transverse Gaussian convolution has a uniform positive lower bound on a fixed unit ball in x'. Thus the truncated Gaussian maximal defining h_p(R^k) of f is bounded in Lp by C||S||_{H_p(R^d)}. This uses only local scales, not an incorrect equivalence of full H_p norms across dimensions.

Product cutoffs give
    Delta_R^d S = (Delta_R^k f)(L_R^(d-k) G)
                 + (L_(R/2)^k f)(Delta_R^(d-k) G).
For k=d omit the second term and transverse factors. Products factor in L_tau. For R>=1 the transverse lowpasses are uniformly bounded in L_tau and bandpasses rapidly decay in R (Fourier Gaussian and integration by parts). Apply (14) and the uniform longitudinal lowpass bound after (14); the R/2=1/2 boundary is already handled by (8). This proves the high band statement (2) and the high part of (1). For R<=1 both transverse norms are <=C R^((d-k)(1-1/tau)): rescale the compact smooth Fourier symbols times Ghat(R omega), whose inverse transforms have uniform Schwartz seminorms. Multiplying by R^(d beta) leaves longitudinal weight R^(k beta) and extra R^((d-k)(1-1/p))<=1 when p>1. Apply (15), also for R/2. This proves (1); constants in the finite two-term quasi-triangle inequality work for every tau>0. Common-width scaling preserves the critical homogeneous quotient.

## 7. Source, priority and remaining work

Nielsen, arXiv:2612.06542 (3 December 2026), Theorem 1.2.1 gives the matching fixed-width collinear lower for d>=1 and 1<p<infinity. The source's d=1 and lattice questions involve unrestricted dilates/translates; the present fixed-common-width result is a sharp substantial subdictionary theorem, not a complete solution of the original. For noncollinear centers in d>=2 the exact optimal n exponent is still unknown. The high Hardy estimate (2) is new on this route, but the low-frequency moment aggregation remains open and no all-scale Hardy assertion is made, especially at resonance.

Classical inputs: Segal--Bargmann/Fock transform and STFT synthesis, Hermite ladder identities, smooth Gevrey cutoffs and dyadic Besov characterization, Calderon--Vaillancourt and Calderon--Zygmund Lp theorem, local Hardy atomic characterization (D. Goldberg, A local version of real Hardy spaces, Duke Math. J. 46 (1979), 27--42), and Khintchine. The order-zero amplitude step is explicitly reduced to ordinary symbols above; standard reference for amplitude L2 is Esposito--Ruzhansky, Proc. R. Soc. Edinburgh A, DOI 10.1017/prm.2018.148, Thm 5.2 (not needed if using ordinary CV after the reduction). New arguments are the smooth dyadic-mu annihilator with uniform symbol derivatives, the weighted relative synthesis, the joint potential-volume theorem from the previous checkpoint and the geometric Jensen count. Bounded literature searches on Gaussian translate Besov Bernstein and coherent-state localization found no matching sharp common-width theorem; external priority is not certified. Full analytic Lean formalization is not claimed. Independent review requested, particularly complexification and cutoff in Section 2, the uniform order-zero amplitude in Section 3 and the p<2 counting in Section 4.
