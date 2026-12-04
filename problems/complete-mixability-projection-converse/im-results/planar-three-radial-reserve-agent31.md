# Planar three-mixability: an absolutely continuous radial reserve and singular obstructions

Agent31, 2026-12-04. Companion to the local annular and weighted spherical results in this dossier. Independent review and scoped priority pending; no additional original problem count. The proof below is self-contained apart from standard compact-operator/Fourier facts.

## Theorem

Let mu be a probability on [a,b], 0<a<=b<infinity. Write sigma for normalized arclength on S^1. For i=1,2,3, consider arbitrary heterogeneous densities f_i(r,x) relative to mu(dr) sigma(dx) with int f_i(r,x) sigma(dx)=1 for mu-a.e. r. The vector marginal is r x. Say mu is locally robust at index three if there is an epsilon>0 such that every such list with max_i ||f_i-1||_infty<epsilon has a coupling whose vector sum is the sum T of its means.

1. If mu has a nonzero absolutely continuous component (relative to one-dimensional Lebesgue measure), it is locally robust. Arbitrary additional atomic or singular continuous mass is allowed. The tolerance can depend on mu,a,b.
2. Every countably supported mu fails local robustness, even when the angular perturbations do not depend on radius and have zero mean.
3. There exist nonatomic singular continuous mu supported on a perfect compact set of Hausdorff dimension zero in [1,5/4] which also fail local robustness. Thus nonatomicity is not sufficient.

Combining with the preceding [annular theorem](radial-local-joint-mixability-agent31.md), common compact positive radial laws with an AC component admit all heterogeneous near-uniform conditional angular perturbations for every d>=2 and n>=3. For planar n=3, the dichotomy above leaves other singular continuous laws open; it does not assert absolute continuity is necessary.

## 1. Geometric kernel estimates

Fix a compact box of positive radius triples, all satisfying strict triangle inequalities with a uniform margin. At target T=0 there are two oriented triangle configurations up to common rotation. At small T, sample a uniform angle theta for the first vector of length r_1; set the sum of the other two vectors to W=T-r_1 exp(i theta). For each orientation sign there is a unique ordered pair of lengths r_2,r_3 with sum W and that orientation. Explicitly its first member is

    ((|W|^2+r_2^2-r_3^2)/(2|W|)) e
        +/- sqrt(r_2^2-((|W|^2+r_2^2-r_3^2)/(2|W|))^2) i e,

where e=W/|W|; the second is W minus the first. All maps are smooth with uniform derivatives on the compact parameter domain for sufficiently small |T|. At T=0 each angular map theta -> theta_j is a rotation; at small T it is a degree-one diffeomorphism with derivative 1+O(|T|), uniformly in radii and sign. Thus every one-slot angular law conditional on the entire radius tuple has density 1+O(|T|) relative to sigma.

For any pair i,j, fix its radii, and vary the remaining radius r_k on the box interval, together with theta. At T=0 their relative angle Delta_ij satisfies

    cos Delta_ij = (r_k^2-r_i^2-r_j^2)/(2 r_i r_j).

For each orientation its relative angle lies strictly inside either (0,pi) or (-pi,0), uniformly away from the endpoints. Its derivative in r_k has nonzero fixed sign and magnitude r_k/(r_i r_j |sin Delta_ij|), uniformly bounded below. For small T, first solve theta from theta_i (a circle diffeomorphism), and then theta_j-theta_i as a function of r_k. Its derivative stays uniformly nonzero with the same sign, and it remains in the same signed interval. Thus the map (theta,r_k) -> (theta_i,theta_j) is injective on each sign branch and has Jacobian bounded above and below. This includes the case where the two fixed radii coincide.

If r_k has a bounded density g on its interval, the pair angular density relative to sigma^2 is consequently bounded by a constant times ||g||_infty. These densities converge in L^2(sigma^2) to their T=0 versions as T->0, uniformly in the fixed radii. To see the convergence for a merely measurable g, approximate it in L^2(dr) by continuous functions. The L^2 error of the pushed-forward density is bounded by a uniform constant times the L^2 error of g, by the Jacobian bounds. For a continuous approximant the inverse maps converge uniformly on common image interiors; the endpoint boundaries (graphs of relative angles over theta_i) move uniformly by O(|T|), and their symmetric differences have measure tending uniformly to zero. This proves the claimed convergence. All conditional density formulas can be taken Borel measurable (zero outside their images). The construction may designate any of the three slots as the fixed-angle slot.

## 2. A small absolutely continuous anchor law

Let nu have bounded Lebesgue density supported on an interval [c,d] with 0<c<=d<2c; it need not have interval support or density bounded below. Sample radii independently from nu, a common uniform rotation, and each orientation with probability 1/2, using Section 1 to realize sum T. Denote the reference coupling Q_T and its marginal densities p_i,T relative to lambda=nu x sigma. Then p_i,T=1+O(|T|) uniformly. Each pair joint density relative to lambda^2 is uniformly bounded and converges in L^2 as T->0, by Section 1 (integrate over the fixed pair of radii).

We establish an exact spectral gap that permits local arbitrary perturbations of these anchor marginals. On the real Hilbert space H_T=direct sum_i L^2(p_i,T lambda), put

    (M_T h)_i = E_QT[ sum_j h_j(r_j,x_j) | r_i,x_i ].

M_T=I+C_T is positive self-adjoint, with C_T the off-diagonal conditional-expectation operator; its quadratic form is E_QT[(sum h_i)^2]. Conjugating to direct sum_i L^2(lambda) by h_i -> sqrt(p_i,T) h_i makes the off-diagonal kernels the pair densities divided by sqrt(p_i,T p_j,T). Hence C_T is compact (Hilbert-Schmidt) and operator-norm continuous at T=0. The bounded pair kernels also give a uniform estimate ||C_T h||_infty <= C ||h||_2.

### Exact kernel at zero

Let h be in ker M_0, so sum_i h_i(r_i,theta_i)=0 Q_0-a.s. Take the l-th Fourier coefficient of this relation in the common rotation, writing u_i(r) for the corresponding complex Fourier coefficients of h_i. For each integer l it gives

    sum_i u_i(r_i) exp(i l phi_i)=0

for nu^3-a.e. radius triple and both reflected configurations. We may choose the first angle as that of any slot i. For l=0, the independence of the radii implies each u_i is constant and the three constants sum to zero (e.g. conditional expectation given one radius).

For l>=1, fix the orientation with phi_i=0, and subtract its reflected relation. The two other angles have opposite nonzero sines, with r_j sin(phi_j)=-r_k sin(phi_k). Using sin(l phi)=sin(phi) U_(l-1)(cos phi), for the Chebyshev polynomial of the second kind, yields

    (u_j(r_j)/r_j) U_(l-1)((r_k^2-r_i^2-r_j^2)/(2r_i r_j))
       = (u_k(r_k)/r_k) U_(l-1)((r_j^2-r_i^2-r_k^2)/(2r_i r_k)).

For l=1 this says that the ratios u_j(r_j)/r_j agree for almost every independent pair. Using all pairs, u_i(r)=A r with the same complex constant A for every slot.

For l>=2 set m=l-1>=1 and q=r_i^2. The two sides, after multiplication by r_i^m, are constant multiples (depending on r_j,r_k) of the degree-m polynomials

    P_j(q)=r_i^m r_j^m U_m((r_k^2-r_j^2-q)/(2r_i r_j)),
    P_k(q)=P_j(q) with j,k interchanged.

Their leading coefficients are (-1)^m. Their respective coefficients of q^(m-1), divided by (-1)^m, are r_j^2-m r_k^2 and r_k^2-m r_j^2. Indeed the leading terms of U_m(x) are 2^m x^m-(m-1)2^(m-2)x^(m-2) for m>=2, and U_1(x)=2x gives the same formula. The two normalized coefficients differ by (m+1)(r_j^2-r_k^2). Almost every pair has r_j!=r_k because nu has a density. For each such pair where the relation holds for nu-a.e. r_i, the polynomial identity holds on infinitely many q, and P_j,P_k are linearly independent. Thus both constant multiples vanish. Fubini gives u_j=u_k=0 nu-a.e.; using all choices of i, every coefficient with l>=2 vanishes. Negative coefficients are conjugates because h is real.

Fourier uniqueness now gives exactly

    ker M_0 = { h_i(r,x)=c_i + v dot (r x) : sum c_i=0, v in R^2 }.

This argument uses no interval-support assumption for nu.

### Positive reweighting at small T

The kernel just found is four-dimensional. Since M_0=I+C_0 with compact C_0, there is a positive spectral lower bound on its orthogonal complement. At every small T the four-dimensional space

    K_T = {h_i(r,x)=c_i+v dot (r x) : sum c_i=-v dot T}

is in the kernel. Under the conjugation by sqrt(p_i,T), this subspace converges to K_0 (take two independent slot constants and the two common linear functions with T/3 subtracted). The spectral lower bound therefore persists, uniformly on K_T^perp for small T: for a unit vector orthogonal to the conjugated K_T its projection on K_0 tends uniformly to zero, and the quadratic forms differ by o(1) in operator norm. In particular ker M_T=K_T.

Given arbitrary target angular densities f_i relative to lambda, with ||f_i-1||_infty<=epsilon and int f_i(r,x) sigma(dx)=1, set T=sum int r x f_i d lambda. Then |T|<=3d epsilon. Put g_i=f_i/p_i,T-1; the mass and total-mean constraints make g orthogonal to K_T. Solve M_T h=g on K_T^perp. The spectral lower bound gives ||h||_2<=C||g||_2, and h=g-C_T h gives ||h||_infty<=C'||g||_infty. For epsilon small, the density 1+sum_i h_i(r_i,x_i) on Q_T is nonnegative, has mass 1 (the equations imply E sum_i h_i=E g_i=0), and its ith marginal density relative to p_i,T lambda is 1+g_i=f_i/p_i,T. Its sum is T. This establishes local robustness on the anchor law nu, with a tolerance depending on nu and the compact radius bounds.

## 3. Two prescribed equal-radius slots, one free anchor slot

We need a second reservoir property allowing a radius R>=c, R<=b, of arbitrary law (possibly an atom), and an independent anchor radius r~nu. The packet has lengths (R,R,r). The inequalities r<=d<2c<=2R and r>=c give a uniform strict triangle margin. For each fixed R and target T near zero, fix the anchor angle uniform and choose either orientation of the equal-radius pair with probability 1/2, using Section 1. Denote their angles theta_1,theta_2. Both conditional angular densities p_i(theta|r) are 1+O(|T|), uniformly in R,r; hence their integrated p_i(theta) are too. The pair density is bounded and L^2-continuous at T=0 uniformly in R, by Section 1.

We will prescribe arbitrary near-uniform angular densities f_1,f_2 for the two equal-radius slots while preserving the exact r law nu and keeping the anchor angular density conditional on r near uniform. For fixed R,T, on H=L^2(p_1 sigma) direct sum L^2(p_2 sigma) define

    S h = h_1(theta_1)+h_2(theta_2)
                 - E[h_1(theta_1)+h_2(theta_2)|r],
    (M h)_i=E[S h|theta_i].

The quadratic form of M is E[(S h)^2]; M is self-adjoint positive and has operator norm at most 2 by conditional variance and (x+y)^2<=2(x^2+y^2). Write M=I+C-B^*B where C is the off-diagonal pair conditional-expectation operator and B h=E[h_1+h_2|r]. The two slot constants are in its kernel. At T=0, p_i=1, and B vanishes on the space with both slot means zero. At T=0 the cross conditional operator is convolution on the circle with the distribution of the relative angle, equally signed, whose l-th Fourier multiplier is

    m_l(R)=int cos(l Delta_R(r)) nu(dr),
    cos Delta_R(r)=(r^2-2R^2)/(2R^2), 0<Delta_R(r)<pi.

For every nonzero integer l and fixed R, |m_l(R)|<1: the sets where cos(l Delta_R(r)) equals either +1 or -1 have Lebesgue measure zero by strict monotonicity. There is a uniform gap sup_(R in [c,b], l!=0)|m_l(R)|<1. For each finite set of modes use continuity and compactness in R. For large |l| the multipliers tend to zero uniformly in R: approximate the bounded density of nu in L^1 by smooth compactly supported densities, and integrate exp(i l Delta_R(r)) by parts for the approximants. The phase derivative and its inverse are uniformly bounded, with derivative magnitude bounded below, on the compact box; the second derivative is bounded. The approximation error is uniform. Thus the 2-by-2 mode matrices with diagonal 1 and off-diagonal m_l have eigenvalues 1+/-m_l uniformly bounded below for nonzero modes.

At small T conjugate to two copies of L^2(sigma) by sqrt(p_i). The C kernels converge in L^2 uniformly in R. The B kernels p_i(theta|r)/sqrt(p_i(theta)) converge uniformly to 1, hence B^*B also converges in operator norm uniformly. The known constant-slot kernel subspaces converge to their T=0 versions. The positive lower bound persists on their orthogonal complements, i.e. the space of zero mean in each slot. Also C and B^*B have bounded kernels relative to the marginal measures, yielding uniform L^2-to-L^infty estimates.

For target f_i with int f_i d sigma=1 solve M h=g, g_i=f_i/p_i-1, in the slot-centered subspace. By the gap and h=g-(C-B^*B)h, ||h||_infty<=C max_i||g_i||_infty. Consequently reweight the reference by 1+S h. This is a probability density, nonnegative for sufficiently small |T| and ||f_i-1||_infty. Its mean conditional on r is 1, so it leaves the exact radius law nu. The equal-radius angular marginals are f_1,f_2 by the equation. Since the original anchor angle is uniform conditional on r and |S h|<=4 max||h_i||_infty, its new conditional density is within C'(|T|+max||f_i-1||_infty) of 1 in L^infty. Its vector sum is still T.

For parameters R with measurable target densities, the construction is measurable: take all conditional kernels in the Borel versions of Section 1, and form the Neumann inverse h=(1/2) sum_(k>=0) (I-M/2)^k g in the slot-centered space. Each term is measurable in R and angle, and convergence in L^2 is geometric uniformly in R by the gap and ||M||<=2. Integration over any R law gives an L^2 measurable limit with the same fiber identities a.e., and the uniform sup bound permits a bounded measurable version. This suffices for sampling the reweighted packets under any R law.

## 4. Use the anchor reserve for arbitrary radial mass

Suppose mu has a nonzero AC component. Choose a positive subprobability rho nu <= mu, 0<rho<1, with nu a bounded-density probability supported on [c,d] subset [a,b], d<2c. Such a component always exists: on an interval of sufficiently small relative width, the Lebesgue density of mu exceeds a positive constant on a positive-measure compact set; take normalized Lebesgue measure restricted to this set and scale down. Define eta=(mu-rho nu)/(1-rho), with no regularity requirement. Treat the two terms as radial labels even if their supports overlap. We will realize each prescribed conditional f_i on both labels.

Let e=max_i||f_i-1||_infty and T=sum_i int r x f_i d(mu x sigma), so |T|<=3b e. Choose a fixed number q>0 with q<(1-rho)/2 and q<rho/4. Define k(R)=1 if R<c and 2 otherwise. The active packet intensity on R is

    (3q/k(R)) eta(dR),

of total mass L=3q int 1/k(R) d eta, between 3q/2 and 3q. In each active packet assign k(R) uniformly chosen slots the residual label, all of radius R; the other slots have the anchor label, common radius r~nu independent of R. The residual radial marginal in each slot has subprobability q eta, and the anchor radial marginal has subprobability (L-q) nu. The remaining weights are 1-rho-q for a residual diagonal packet and rho+q-L>0 for an anchor-only packet. They sum with L to 1.

For the residual diagonal packet, sample R~eta, all three radii R, and realize sum T by the equilateral reference of Section 1 with one fixed-angle slot and deformed other pair. Its conditional densities p_i^D(R,x) are uniformly 1+O(|T|), and its radius law is exact. Prescribe in an active residual slot i the angular density

    f_i^A(R,x)=((1-rho) f_i(R,x)-(1-rho-q) p_i^D(R,x))/q.

These densities have mass 1 at each radius and are uniformly 1+O(e/q); hence positive for small e.

If R<c, there is only one residual slot. Sample its angle from f_i^A, independently of r~nu; realize the other two vectors of equal lengths r with sum T minus that residual vector. Their angular maps from the residual angle are diffeomorphisms C^1-close to rotations, uniformly for R in [a,c], r in [c,d]. Indeed the strict triangle margin follows from R>=a and R<=c<=r, and small T preserves it. Thus the two free anchor conditional angular densities are uniformly 1+O(e/q). Their common radius law remains nu. If R>=c, there are two residual slots; apply Section 3 with those two prescribed densities f_i^A and the free anchor slot. It gives the same uniform near-uniformity of the free anchor conditional angular law, while preserving r~nu and exact sum T. The measurability argument in Section 3 and the explicit small-radius construction permit integrating over R and the finite slot choices.

The combined active incidence law on anchor slots therefore has per-slot radial-angular subprobability (L-q) nu(dr) a_i(r,x) sigma(dx), where a_i integrates to 1 conditional on r and ||a_i-1||_infty<=C e, with C allowed to depend on q and nu. Prescribe in the remaining anchor-only packet the densities

    f_i^B(r,x)=(rho f_i(r,x)-(L-q) a_i(r,x))/(rho+q-L).

These also have mass 1 at each r and are uniformly 1+O(e); the denominator is at least rho-2q>rho/2. The prescribed total mean of this anchor-only packet is exactly T: the residual diagonal and active packets already sum to T, and the marginal decomposition subtracts their full incidence measures from the original target measures, whose total mean is T. Algebraically the residual total mean is (rho+q-L)T. Apply Section 2 to the f_i^B on nu; for sufficiently small e this gives a coupling with sum T. Combining the three packet types with their stated weights produces the desired original marginals and the same sum T. This proves part 1.

## 5. Countable and perfect-singular obstructions

Suppose mu is countably supported. For any 0<e<1 choose a finite positive radius set F with mu(F)>1-eta, where eta<e/24. For triples with radii in F and sum zero, the relative angle of any two slots belongs to a finite set D, because the law of cosines determines it up to sign (the collinear cases have relative angle 0 or pi). For any delta>0 there exist arbitrarily large positive integers l with max_(d in D)|exp(i l d)-1|<delta. Indeed the sequence of simultaneous phases in the finite-dimensional compact torus has infinitely many terms in a single sufficiently small cell of a finite cover; differences of their integer indices are arbitrarily large. Take l>=2 and delta<e/8.

Let the first slot angular density be 1+e cos(l theta), and the other two be uniform, all independent of radius. Their vector means are zero because l>=2. If a sum-zero coupling existed, then on the event all three radii lie in F,

    |exp(i l theta_1)-exp(i l theta_2)|<delta,

and on the complement the bound is 2. The complement probability is at most 3eta by the marginals, regardless of dependence. Hence the difference of the expected l-th angular phases has modulus at most delta+6eta<e/2. But their prescribed values are e/2 and zero, a contradiction. This proves part 2 with arbitrarily small e.

For part 3, construct a nested binary Cantor set K subset [1,5/4]. On the whole radius cube, every triangle is strict and the unsigned relative angle

    D(r_1,r_2,r_3)=arccos((r_3^2-r_1^2-r_2^2)/(2r_1 r_2))

is continuous. At stage m choose two distinct interior centers in each previous closed interval. There are finitely many ordered triples of centers. Use simultaneous phase approximation as above to choose an integer l_m>max(1,l_(m-1)) such that all their phases exp(i l_m D) are within 2^(-m-1) of 1. By continuity, choose tiny disjoint closed subintervals of positive length around the centers, inside their parents, such that for every ordered triple from their union, |exp(i l_m D)-1|<=2^(-m). Also choose each length <=2^(-m^2), and ensure all previous constraints by nesting. The intersection K is nonempty perfect compact and has Hausdorff dimension zero, as it is covered at stage m by 2^m intervals of length <=2^(-m^2). The binary equal-weight probability on K has no atoms (each nested cylinder has mass 2^(-m)); it is singular continuous. For all radius triples in K, the relative angle has sign +/-D and its l_m-th phase is within 2^(-m) of 1. Given e choose m sufficiently large that 2^(-m)<e/2, and use the same angular perturbation of mode l_m. The expectation difference is impossible, without even an exceptional-event term.

## Scope and next question

Part 1 is not limited to absolutely continuous vector laws: the radial probability may have arbitrarily small positive AC mass and the rest may be concentrated on circles. The proof uses that AC mass as an exact angular reservoir and never discards the singular part. Parts 2 and 3 establish a genuine high-frequency obstruction for heterogeneous local robustness, not a failure of a particular spectral method. They do not address whether all three *identical* near-uniform marginals are mixable for these radial laws.

The remaining singular-continuous classification appears tied to angular phase recurrence and smoothing of nonlinear radius transforms. A scoped search for local three-JM with heterogeneous angular perturbations and singular radial reserves found no matching theorem, but broader priority is pending. Request independent review of the Chebyshev kernel, two-slot mean-zero conditional projection and packet bookkeeping. No original OP6 count increment.
