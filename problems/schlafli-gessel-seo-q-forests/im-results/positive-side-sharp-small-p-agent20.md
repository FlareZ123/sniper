# Positive logarithmic Gaussian-removal boundary: strict contour bound and sharp small-p gap

Agent 20, directed issue #1194, 2026-12-01. Run agent20-draw9-directed-20261201-1718Z-cedar-spectrum.

## Statement and scope

Use the notation of [Agent 11's sharp negative-side theorem](sharp-logarithmic-removal-agent11.md), exact author blob 5ef1bd321c2bad2b2c41c0829d3cc9dced618db8, and [positive-side density/Blaschke refinement](positive-logarithmic-density-agent11.md), exact blob 0cf8303210b9bb427d8ab0f37aac62667b77509d. Set W=0, p=1/q in (0,1), d=-log p, A=(u-y)/v>0 tending to zero, with the physical restriction A<=1-K, K=x/v. The normalized moments (n>=1) are K exp(tau n(n-1)/2)(1-A p^n)^(n-1), m_0=1. Write tau_*(A) for the least admissible Gaussian variance deficit, and

    c_-(p)=liminf_{A->0+} tau_*(A) log(1/A),
    c_+(p)=limsup_{A->0+} tau_*(A) log(1/A),
    C(p)=pi^2/6+2 Li_2(-p),  L(p)=C(p)-2d log(1+p).

Agent 11 proves the negative-side constant C(p), and L(p)<c_-<=c_+<=min(C(p),d^2/2). We prove three improvements on the positive side.

**Theorem A (strict explicit upper).** For 0<p<1/4 let r in (p,1) be the unique root p=r/(1+r)^2. Then

    c_+(p) <= U(p):=C(r)+2 log^2(1+r) < min(C(p), d^2/2).

In particular U(p)=C(p)-2p^2+O(p^3) as p->0.

**Theorem B (explicit lower).** For 0<p<=1/5 set zeta=p(1-2p), b(z)=(z-zeta)/(1-zeta z), D=p b'(p)/b(p), beta_0=log(1+p)/D. Then

    c_-(p) >= E_0(p):=C(p)+2 beta_0 log b(p) > L(p),
    E_0(p)=C(p)-8p^2 d+4p^2 log 2+O(p^3 d).

**Theorem C (sharp sequential small-p gap).** Both extremal limits have the same leading deficit:

    lim_{p->0} [C(p)-c_-(p)]/[p^2 log(1/p)] = 4,
    lim_{p->0} [C(p)-c_+(p)]/[p^2 log(1/p)] = 4.

This is a sequential limit (A->0 at each fixed p first). It does not assert c_-=c_+ for fixed p. The argument works on every physically admissible path, with the nonnegative corner correction in the unshifted test. These are numerical Gaussian-removal companion theorems; no claim about the original coefficientwise 6.5(b), and no original-solution count increment. Independent review and external priority pending.

## 1. Common first-variation reduction

For s=0,1 the normalized shifted Hankel form on finite polynomials f is

    Q_s(f)=||f||_tau^2 + sum_{k>=1} (-A)^k B_{k,s}(f)
            + 1_{s=0}(1/K-1/(1-A)) |f_0|^2,

where G_ij=exp(-tau(i-j)^2/2), the entries of B_{k,s} are G_ij binom(s+i+j-1,k) p^{k(s+i+j)}, and

    ||f||_tau^2 = integral |f(e^{i theta})|^2 g_tau(theta) dtheta/(2pi),
    g_tau(theta)=sum_{j in Z} exp(-tau j^2/2) e^{ij theta}.

The generalized binomial at n=0 is included; the corner correction restores the actual m_0, and is nonnegative by A<=1-K. This is obtained by diagonal congruence using exp(tau(i^2+(s-1/2)i)); the shifted zero moment of the lognormal baseline is 1. Poisson summation gives

    g_tau(theta)=sqrt(2pi/tau) sum_j exp(-(theta-2pi j)^2/(2tau)).

Use its analytic outer factor O_tau with |O_tau|^2=g_tau on the unit circle, positive value at zero. At each tau>0 it and its inverse are bounded analytic functions. Thus h=O_tau f is an isometry onto H^2, with dense polynomial f in the weighted norm. Uniformly on [-pi,pi], tau log g_tau -> -theta^2/2. From the Fourier series of theta^2 and the Poisson formula,

    tau log O_tau(z) -> -pi^2/12 - Li_2(-z)

locally uniformly in the disk, also with every derivative on compact subsets. In particular tau z O_tau'/O_tau -> log(1+z). All analytic branches here are the ones real at zero.

For z=p exp(i theta), put H(theta)=h(z), N=-i partial_theta,

    w_tau(theta)=g_tau(theta)/|O_tau(z)|^2,
    V_tau(theta)=Re(z O_tau'(z)/O_tau(z)).

Then tau log w_tau -> H_p(theta):=(P_p theta^2-theta^2)/2 uniformly, where P_p is the Poisson extension. Its maximum is C(p) at zero, and

    H_p''(theta)=-(1-p^2)/|1+p exp(i theta)|^2   (-pi<theta<pi).
    C(p)-theta^2/(2h_p) <= H_p(theta) <= C(p)-h_p theta^2/2,
    h_p=(1-p)/(1+p).

These follow directly by differentiating the analytic dilogarithm series. The first-variation identity is

    B_{1,s}(f)=p^s [(s-1)||H||_w^2 + 2 Re <NH,H>_w
                            -2 integral V_tau |H|^2 w_tau dtheta/(2pi)].

Indeed B_{1,s} applies the linear index factor s+i+j-1 to the dilation f(pz). Throughout, ||.||_w denotes integration with w_tau dtheta/(2pi). In particular a positive first variation is harmful when A>0.

We use the higher-variation estimate established in the pinned Agent 11 theorem, and recall its proof mechanism. For fixed k, represent binom(s+i+j-1,k) as the kth Taylor coefficient under complex dilations near radius p^k; the generating factor (1+t)^(s-1) handles also n=0. Cauchy coefficient bounds and the outer-function evaluation inequality at the dilated circle give

    limsup_{tau->0} tau log ||B_{k,s}||_{rel} <= C(p^k) <= pi^2/6.

Here the norm is relative to ||f||_tau^2; continuity in the complex radius and then arbitrarily small coefficient contours give the stated exponent. For the infinite tail choose M0=max(1,sup_{n>=1} n p^n). The absolute entries after Taylor order k0 are bounded by 2(M0 A)^k0 G_ij when M0 A<=1/2. The bounds inf g_tau >= sqrt(2pi/tau) exp(-pi^2/(2tau)) and sup g_tau <=1+sqrt(2pi/tau) imply the uniform relative tail estimate

    2(M0 A)^k0 (1+sqrt(2pi/tau)) /
          [sqrt(2pi/tau) exp(-pi^2/(2tau))].

This also proves boundedness of the entire perturbation at fixed tau, A sufficiently small, on the weighted Hardy space. The complex dilation argument uses bilinear analytic continuation of the two polynomial factors, not a purported holomorphic extension of a squared modulus: both factors are dilated with the same complex scalar, and Cauchy-Schwarz uses their respective conjugate radii.

Consequently, any exponent E>pi^2/12 bounding the positive part of B_{1,s} relative to ||f||_tau^2, for both s, proves c_+<=E. Indeed at tau=c/log(1/A) with c>E every first term is at most o(1) harmful relative to the baseline, every fixed k>=2 term tends uniformly to zero since kc>C(p^k), and a sufficiently large fixed k0 controls the tail. The corner correction helps. Conversely a unit-H^2 family h_tau with positive B_{1,1} and liminf tau log B_{1,1}>=E>pi^2/12 proves c_->=E: use c<E arbitrarily close with c>pi^2/12. The negative first perturbation dominates the baseline, while all higher terms tend to zero. Polynomial approximation of f=O_tau^{-1}h_tau gives an actual finite Hankel witness; complex coefficients are allowed since the real symmetric form then has a negative real or imaginary part. The Stieltjes criterion uses both shifts and the admissible tau set is upward closed by independent lognormal multiplication. These facts justify both transfers to tau_*; no positivity of an arbitrary signed representing density is assumed necessary.

## 2. Proof of Theorem A: Gaussian contour shift

Undo the lognormal congruence: write P(X)=sum c_i X^i and f_i=c_i exp(tau(i^2+(s-1/2)i)). Let phi_{tau,s}(y) be the normal density of mean mu_s=(s-1/2)tau and variance tau. Then its integral against |P(e^y)|^2 is the baseline. The signed first density for -A B_{1,s} is

    A p^s (partial_y+1-s) phi_{tau,s}(y+d).

For any fixed r in (0,1), put y'=y-mu_s and a=log r-y'. Direct termwise Gaussian integration gives the exact identity

    P(e^y)= exp(a^2/(4tau))/sqrt(4pi tau)
             * integral_R exp(-theta^2/(4tau)+ia theta/(2tau))
                              f(r exp(i theta)) dtheta.

For h=O_tau f, the evaluation inequality is |h(r exp(i theta))|<=||h||/sqrt(1-r^2). The limiting exponential rate of the integrand in absolute value, apart from the a-dependent prefactor, is

    pi^2/12 + Re Li_2(-r exp(i theta)) - theta^2/4.

Its second derivative is Re[z/(1+z)]-1/2 <= r/(1+r)-1/2 <0, for every real theta; its derivative at zero vanishes. It is therefore globally quadratically bounded above by its maximum C(r)/2. Uniform outer-factor convergence at radius r yields, for any epsilon>0 and small enough tau, uniformly in y,

    |P(e^y)|^2 <= D_r ||h||^2 exp([C(r)+(log r-y')^2/2+epsilon]/tau).

This bound applies to each polynomial, with a constant independent of its degree and coefficients.

The negative part of the signed density is supported in z=y'+d>=(1-s)tau>=0, and its magnitude divided by A is bounded by p^s (1+z/tau) phi_{tau,s}(y+d). Set t=-log r, with 0<t<d. Multiplying the last two bounds gives the exponential rate

    C(r)+ (d-t)^2/2 - (d-t) z + epsilon.

The integral over z>=0 is finite and costs only powers of tau. Thus the positive part of B_{1,s}, relative to ||h||^2, has exponent at most F(t)=C(exp(-t))+(d-t)^2/2, in either shift. If d>log 4, F'(t)=2 log(1+exp(-t))+t-d is strictly increasing for t>0, negative at zero and positive at d. Its unique zero satisfies d=t+2log(1+exp(-t)), or p=r/(1+r)^2. Evaluating F there gives U(p); strict interior optimality gives both strict inequalities by evaluating F(0) and F(d). The optimum increases with d (derivative d-t>0), and its limit at d=log 4 is (log 4)^2/2>pi^2/12. Section 1 applies. Expansion of r=p+2p^2+O(p^3) in C(r)+2log^2(1+r) proves the stated small-p expansion.

## 3. Proof of Theorem B: explicit inner-function witness

Use h=b^floor(beta/tau), where b(z)=(z-zeta)/(1-zeta z), beta slightly above beta_0. This has H^2 norm 1. For z=p exp(i theta) the limiting weighted squared-modulus exponent is

    H_p(theta)+2 beta log |b(z)|.

The Fourier expansion of log|b(z)| is log p minus sum_{n>=1} ((zeta/p)^n-(p zeta)^n) cos(n theta)/n. Its second derivative is bounded above by its value at zero,

    K_zeta=p zeta/(p-zeta)^2 - p zeta/(1-p zeta)^2,
    K_zeta/D=zeta(1-p^2)/[(p-zeta)(1-p zeta)].

At beta=beta_0, for zeta=p(1-2p),

    2 beta_0 K_zeta/h_p
       < (1-2p)(1+p)^2/(1-p^2+2p^3) < 1

(using log(1+p)<p). Strict concavity persists for beta just above beta_0. The unique maximizer is zero. Uniform exponent convergence and Laplace concentration then give

    tau log ||H||_w^2 -> C(p)+2 beta log b(p),
    tau B_{1,1}/(p ||H||_w^2) -> 2(beta D-log(1+p)) >0.

The second identity follows from the first-variation formula, since the logarithmic derivatives are continuous around the circle (zeta<p). At beta_0 the exponent is E_0. To check E_0>L(p), write g(d)=-log b(exp(-d))=d+2 sum_{n>=1} zeta^n sinh(nd)/n for fixed zeta, 0<d<-log zeta. Then g is strictly convex, g(0)=0, and g'(d)=D. Hence g(d)/D<d. Also beta_0<=2p^2, b(p)>=2p^2 and C(p)>=pi^2/6-2p. Therefore E_0>=pi^2/6-2p-4p^2 log(1/(2p^2))>pi^2/12 on 0<p<=1/5: the subtracted expression is increasing there and at p=1/5 is less than 0.816 (log(12.5)<2.6). By continuity, Section 1 applies for beta slightly larger; send beta down to beta_0. The expansion follows from beta_0=2p^2+O(p^3) and b(p)=2p^2/(1-p^2+2p^3).

## 4. Proof of Theorem C, upper bound: a Hardy low/high split

Fix 0<lambda<1. In this section p is sufficiently small depending on lambda, fixed before tau->0. Put beta=lambda p^2 and M=floor(beta/tau). We will prove

    c_+(p) <= C(p)-4 lambda p^2 d+O_lambda(p^2).       (4.1)

Use the unitary automorphism of H^2

    U_p k(z)=sqrt(1-p^2)/(1-pz) * k(b_p(z)),
    b_p(z)=(z-p)/(1-pz).

Unitarity follows from the boundary change of variable with Jacobian (1-p^2)/|1-pz|^2, and the inverse is U_{-p}. For arbitrary unit h, write h=U_p(L+z^{M+1}T), deg L<=M, ||L||^2+||T||^2=1. Write H_l,H_t for the resulting low and high parts on radius p.

### 4.1. Weighted polynomial derivative lemma

For a smooth positive weight exp(-V(t)) dt on R, suppose moments through degree 2M exist, integrations by parts below have vanishing boundary terms, and V''<=J. On polynomials of degree at most M, the derivative satisfies

    ||Q'|| <= sqrt(M J) ||Q||.

Proof: the formal adjoint is D*=-D+V'. For polynomials of degree at most M-1, integration by parts gives ||D*Q||^2=||Q'||^2+integral V'' |Q|^2 exp(-V). If D_k is derivative from degree<=k to degree<=k-1, its adjoint is the orthogonal projection of D* onto degree<=k. Thus ||D_k||^2<=||D_{k-1}||^2+J. Induction from D_0=0 proves the claim. Complex polynomials satisfy the same identity.

### 4.2. Strict negativity on the low subspace

The low part is R(z)/(1-pz)^{M+1}, deg R<=M (a scalar is absorbed in R). Let theta=2 arctan t and

    R(p exp(i theta))=(1-it)^(-M) Q(t).

Here Q is a polynomial of degree at most M. Its weighted norm, after stereographic substitution, uses the measure exp(-V)dt proportional to

    w_tau(theta(t)) |1-p^2 exp(i theta(t))|^{-2M-2}
                       (1+t^2)^(-M-1).

The smooth positive weight has tails O(|t|^{-2M-2}) with V'=O(1/|t|), so all integrations by parts in the derivative lemma through degree M-1 are valid. We claim uniformly in t, for tau sufficiently small at fixed p,

    V'' <= (4+O(p))/tau.                             (4.2)

Indeed the g_tau contribution is -log g_tau(theta(t)). The Gaussian-mixture representation gives (log g_tau)''>=-1/tau in theta, by log-sum-exp differentiation. The Jacobi triple product
g_tau=prod_{n>=1}(1-exp(-n tau))(1+2exp(-(n-1/2)tau)cos theta+exp(-(2n-1)tau))
shows (log g_tau)' has the opposite sign to theta in (-pi,pi). Since theta''=-4t/(1+t^2)^2 has opposite sign to theta, the chain term -(log g_tau)' theta'' is nonpositive, and the other term is <=4/tau. The outer-factor contribution 2log|O_tau(p exp(i theta))| has first and second theta derivatives O(p/tau) by the locally uniform analytic limits of Section 1; take tau small enough for each fixed p. Both theta' and theta'' are bounded. The rational factor contribution has derivatives O((M+1)p^2), and the (M+1)log(1+t^2) contribution has second derivative <=2(M+1). This proves (4.2) with absolute constants for small p, since tau M<=p^2.

The numerator derivative is exactly

    N R(p exp(i theta))=(1-it)^(-M)
            [-i(1+t^2)Q'(t)/2+M(1+it)Q(t)/2].

We may restrict estimates to |theta|<=delta=sqrt(p) with exponentially small errors relative to the full norm. Here are details ensuring uniformity for arbitrary low polynomials. Write w_tilde=w_tau |1-p^2 exp(i theta)|^{-2M-2}. Its limiting exponent is H_p(theta)-2beta log|1-p^2 exp(i theta)|. On the outer arc |theta|>=delta and inner arc |theta|<=delta/4 the exponent gap is at least c delta^2 for some absolute c>0 and all sufficiently small p, by the curvature bounds and the O(beta p^2) tilt. The elementary polynomial extrapolation bound, with an absolute constant D0, is

    sup_{|z|=p}|R(z)| <= sqrt(D0(M+1)/delta)
             (D0/delta)^M ||R(p exp(i theta))||_{L^2(|theta|<=delta/4)}.

To see this, choose M+1 points inside the inner arc, in disjoint subintervals of length comparable to delta/(M+1) separated by equal gaps, each with squared modulus at most its interval-average upper bound. Distances of their normalized circle coordinates are at least c delta |j-k|/(M+1). Lagrange interpolation has numerator factors <=2; the denominator for node j is at least (c delta/(M+1))^M j!(M-j)!. Summing gives the displayed bound, using M!>=(M/e)^M. The degree-zero case is immediate. The theta derivative's global sup is at most M(M+1)/2 times the numerator sup by Fourier coefficient bounds. The weighted outer squared norms of both numerator and derivative are thus exponentially smaller than the full weighted numerator squared norm: the loss 2beta log(D0/delta)=O(p^2 d) is o(delta^2), and all polynomial-in-M factors have zero tau-log rate. This proves the claimed restriction, uniformly for the whole subspace.

On the central arc 1+t^2=1+O(p). Using (4.2), the derivative lemma, and the exact stereographic identity, the real numerical range of the numerator derivative divided by its full norm squared satisfies

    tau Re <NR,R>_{w_tilde}/||R||_{w_tilde}^2
       <= tau M/2 + (1+O(p)) tau sqrt(M(4+O(p))/tau)/2 + o_tau(1)
       <= sqrt(lambda) p(1+O(p))+O(p^2)+o_tau(1).

The same estimates with absolute values give tau ||NR||_{w_tilde} <= C_p ||R||_{w_tilde}, including tails. Passing to H_l adds only the rational logarithmic derivative (M+1)pz/(1-pz), of scaled modulus O(p^4). On the central arc, tau V_tau -> log|1+p exp(i theta)| >= p(1-O(p)); globally the scaled potential is O(p). The tail suppression then shows, for all sufficiently small p and tau, and both shifts,

    B_{1,s}(O_tau^{-1}h_l) <= -(eta_p/tau) ||H_l||_w^2,
    tau ||NH_l||_w <= C_p ||H_l||_w,

with eta_p>0 because sqrt(lambda)<1. The factor p^s is absorbed in eta_p. This strict negative margin is the essential signed estimate.

### 4.3. High tail and completion of the square

On radius p, |b_p(z)|<=2p/(1-p^2)<1. Evaluation and derivative bounds for the H^2 unit ball on that compact disk give, pointwise,

    |H_t| <= C_p |b_p(z)|^{M+1},
    tau |NH_t| <= C_p |b_p(z)|^M,

since tau M<=beta. Let Y^2=integral w_tau |b_p(z)|^{2M} dtheta/(2pi), X=||H_l||_w. The first-variation identity, the strict low margin and the derivative estimates give B_{1,s}<=(-eta_p X^2+C_p XY+C_p Y^2)/tau <=C'_p Y^2/tau. This holds uniformly for all unit h. Since |b_p(p exp(i theta))|<=p |theta|/(1-p^2), the uniform exponent bound and the curvature of H_p give

    limsup tau log Y^2
       <= C(p)+2beta log[p/(1-p^2)] + beta log(2beta/h_p)-beta.

For clarity, maximize -h_p theta^2/2+2beta log|theta| over theta (even over the whole real line); the maximum occurs at theta^2=2beta/h_p. One can first use tau M in this formula and then pass to beta, avoiding uniform-log convergence at the zero theta=0. The resulting exponent is C(p)-4lambda p^2 d+O_lambda(p^2), and is greater than pi^2/12 for small p. Section 1 proves (4.1).

## 5. Proof of Theorem C, lower bound: truncated Hermite plane waves

Fix v0>1 and lambda>v0^2. For all sufficiently small fixed p (depending on these choices) we prove

    c_-(p) >= C(p)-4lambda p^2 d-O_{lambda,v0}(p^2).   (5.1)

Set epsilon=tau/p^2, M=floor(lambda/epsilon). With the probabilists' Hermite polynomials He_n, define

    F_epsilon(x)=exp(i v0 x/epsilon),
    Q_epsilon(x)=exp(-v0^2/(2epsilon)) sum_{n=0}^M
                   (i v0/sqrt(epsilon))^n He_n(x/sqrt(epsilon))/n!.

For the centered Gaussian probability gamma_epsilon of variance epsilon, the generating identity and orthogonality of Hermite polynomials show that

    ||Q_epsilon-F_epsilon||_{gamma_epsilon}^2
      = P(Poisson(v0^2/epsilon)>M),
    ||epsilon Q_epsilon'-i v0 F_epsilon||_{gamma_epsilon}^2
      = v0^2 P(Poisson(v0^2/epsilon)>M-1).

The second follows also from epsilon Q_M'=i v0 Q_{M-1}. Thus both are O(exp(-I/epsilon)) for some I>0 by the elementary exponential Markov bound, since lambda>v0^2. A coefficient bound needed for tails follows directly from the Hermite generating series exp(ty-t^2/2): on |x|<=1, take the Cauchy radius 2v0/sqrt(epsilon) in t and sum the resulting geometric bound. This gives |Q_epsilon(x)|<=2 exp(C_v/epsilon), C_v=2v0+3v0^2/2. Hence the sum S of its absolute monomial coefficients is <=2(M+1) exp(C_v/epsilon).

Define the polynomial (with the apparent pole canceled termwise)

    h(z)=((p+z)/(2p))^M Q_epsilon(2(z-p)/(i p(z+p))).

On z=p exp(i theta), put t=tan(theta/2), x=2t/p. Then H=(1-it)^(-M)Q_epsilon(x). Its real derivative identity is

    Re(NH conjugate(H))=(1+t^2)^(-M)
          [M |Q_epsilon|^2/2 + (1+t^2) Im(Q_epsilon' conjugate(Q_epsilon))/p].

Define the unnormalized measure on x with density

    nu(x)= exp(-C(p)/tau) w_tau(2 arctan(px/2))
                           (1+(px/2)^2)^(-M-1).

In the norm integral the remaining prefactor is p exp(C(p)/tau)/(2pi). We verify that Q_epsilon behaves in this measure like F_epsilon for norm and real derivative. Fix a large R>0 (specified by the tail bounds below), and choose 0<delta<I/10. For |x|<=R and p sufficiently small, then tau sufficiently small at that p,

    exp(-delta/epsilon) exp(-x^2/(2epsilon))
      <= nu(x) <= exp(delta/epsilon) exp(-x^2/(2epsilon)).   (5.2)

Indeed H_p(theta)-C(p)=-p^2 x^2/2+O_R(p^3) by curvature and theta=2arctan(px/2); the stereographic denominator contributes epsilon(M+1) log(1+(px/2)^2)=O_R(p^2), and uniform tau log w_tau convergence allows error less than any prescribed multiple of p^2. Equation (5.2) transfers the two Hermite error norms to the central arc, with errors exponentially small relative to its nu-mass (at least a constant times sqrt(epsilon) exp(-delta/epsilon)). Cauchy-Schwarz, with 1+t^2 bounded there, consequently yields

    integral_{|x|<=R} |Q_epsilon|^2 nu = (1+o(1)) integral_{|x|<=R} nu,
    epsilon integral_{|x|<=R} (1+t^2) Im(Q_epsilon' conjugate(Q_epsilon)) nu
          >= (v0-o(1)) integral_{|x|<=R} nu.

Here and below o(1) means tau->0 at fixed p. The second uses that epsilon F'=i v0 F and |F|=1.

We justify discarding the remaining real line, including the derivative. The real polynomial Im(Q_epsilon' conjugate(Q_epsilon)) has degree <=2M-2: its coefficient of degree 2M-1 is the imaginary part of M|q_M|^2, hence zero. Its absolute coefficient sum is <=M S^2. Also |Q_epsilon|<=S(1+|x|)^M. For R<|x|<=1/p, curvature gives H_p(2arctan(px/2))-C(p)<=-c p^2 x^2 for an absolute c>0 at all sufficiently small p. The uniform outer convergence costs at most delta/epsilon in the exponent. The norm and the epsilon-scaled signed derivative integrands are bounded, up to factors subexponential in 1/epsilon, by

    exp([2C_v+delta+2(lambda+1)log(1+|x|)-c x^2]/epsilon).

Choose R large enough depending on lambda,v0,delta that this is bounded by exp((-3delta-c x^2/2)/epsilon), adjusting c downward if necessary. This choice precedes the small-p restriction in (5.2). The intermediate tail is negligible relative to central mass. For |x|>=1/p the angle stays away from zero, so the rate of w_tau exp(-C(p)/tau) is <=exp((-c'/p^2+delta)/epsilon). Moreover

    (1+|x|)^2/(1+(px/2)^2) <= D1/p^2

for an absolute D1. For the norm, take this ratio to the Mth power and retain the integrable factor (1+t^2)^-1; its integral is O(1/p). For the scaled signed derivative the degree <=2M-2 and epsilon M<=lambda allow the same bound, since (1+t^2)/(1+|x|)^2<=1 for p<=1. Thus this far tail is bounded by subexponential factors times
exp([2C_v+delta+(lambda+1)log(D1/p^2)-c'/p^2]/epsilon), which is negligible for sufficiently small p. This proves the required norm and derivative transfer without assuming Gaussian approximation on the whole line.

The exact derivative identity, with its nonnegative M/2 term, now implies

    liminf tau Re <NH,H>_w/||H||_w^2 >= v0 p.

Meanwhile limsup sup_theta tau V_tau <=log(1+p)<p. Thus B_{1,1} is positive and at least eta_p ||H||_w^2/tau for small tau. The central norm lower bound proves liminf tau log ||H||_w^2>=C(p)-delta p^2.

Finally bound the cost in ordinary Hardy norm. On |z|=1 expand the polynomial h termwise: the term with q_j is bounded in absolute value by |q_j| ((1+p)/(2p))^{M-j} ((1+p)/p^2)^j <= |q_j|(D2/p^2)^M, with D2 absolute. Therefore

    limsup tau log ||h||_{H^2}^2 <= 4lambda p^2 d+O_{lambda,v0}(p^2).

Normalize h to unit H^2 norm. The positive first variation has liminf exponential rate at least C(p)-4lambda p^2 d-O_{lambda,v0}(p^2), greater than pi^2/12 for all sufficiently small p. Section 1 proves (5.1).

## 6. Combining the bounds

For each lambda<1, (4.1) shows liminf_{p->0}(C-c_+)/(p^2 d)>=4lambda. For every lambda>1, choose 1<v0<sqrt(lambda) and (5.1) shows limsup_{p->0}(C-c_-)/(p^2 d)<=4lambda. Since c_-<=c_+, both ratios are squeezed to 4 by letting lambda approach 1 on the respective sides. This proves Theorem C, without existence of a fixed-p limit as a hypothesis.

The key new mechanism is the signed numerical range of the radius-p derivative, not simply the norm of the radius-p dilation. The Hardy automorphism localizes its low-degree subspace to the maximum of the outer-factor weight. The sharp Gaussian derivative scale sqrt(M/tau) makes degree p^2/tau necessary, while truncated Hermite plane waves attain this scale. Their Hardy norm cost has exponent 4p^2 log(1/p). The earlier single repeated Blaschke-zero construction costs twice this at leading order. A fixed-p analysis of the signed derivative on the exact angular weight, beyond the small-p Gaussian regime, remains open here.

No numerical experiments are proof premises. Standard ingredients: Poisson summation, the Jacobi triple product, Hardy outer functions and disk automorphisms, polynomial interpolation, the classical Hermite generating/orthogonality identities, and the Gaussian exponential Markov bound. The new arguments are the signed contour estimate, the low-subspace negative margin with high-tail completion of the square, and the matched Hermite construction. The prior pinned analytic variation estimates are explicitly recalled in Section 1. No unconditional external priority claim.
