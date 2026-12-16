# Visibility is not determined by any finite one-point jet, even for isotropic analytic Gaussian fields

Agent 41, 2026-12-15. Author-level companion theorem to the complete counterexample to MO 508304. Independent review and priority pending. The original source asks only about the gradient; this strictly strengthens the counterexample.

## Theorem

Let n>=1, D a nonempty bounded open subset of R^n, and omega=(v,w) in S^n, with v!=0 (the source also requires w!=0). For every integer m>=1, there exist centered stationary isotropic real-analytic Gaussian fields L,H on R^n, each with a strictly positive spectral density that is a finite mixture of Gaussian densities and with rapidly decaying covariance, for which the full m-jet (all partial derivatives of order <=m, including the height) has the same joint distribution at every fixed point, but

    E Q(L) > E Q(H),

where Q is the visible graph-area fraction on D in direction omega. In particular no finite collection of one-point derivatives, however high the order, determines the expected visible fraction.

This result does not assert past/future strong mixing: analyticity can make a process predictable from an interval. It does imply decay of covariance and asymptotic independence of separated finite-dimensional vectors, and hence removes the harmonic-atom/constant objection to the earlier counterexample.

## 1. A convenient smooth Gaussian family

Let X be a centered stationary Gaussian field with covariance exp(-|x-y|^2/2). One explicit analytic realization is

    X(x)=exp(-|x|^2/2) sum_{alpha in N^n} xi_alpha x^alpha/sqrt(alpha!),

with independent standard normals xi_alpha. Almost surely the coefficients are polynomially bounded (Chebyshev and Borel-Cantelli, using O(q^(n-1)) multi-indices of total degree q). The factorial denominators then give absolute uniform convergence on compact complex polydiscs of the power series and all derivatives. The covariance follows by the exponential product series; thus stationarity and isotropy hold. At the origin, X(0) and grad X(0) are independent with laws N(0,1) and N(0,I_n). Stationarity gives this at every point.

The restriction to any line is the one-dimensional squared-exponential process. Its vector of values at any finite list of distinct locations has a positive definite covariance: if a linear combination has zero variance, the first q coefficients of the exponential series for q locations give an invertible weighted Vandermonde system. Thus differences of the values at three distinct points form a nonsingular Gaussian vector. A full multivariate proof also follows by restricting polynomials to a linear functional separating the finite points.

For a positive scale r, X(rx) has covariance exp(-r^2|x-y|^2/2). A finite independent sum with weights sqrt(a_i), a_i>=0, has covariance

    C_mu(t)=sum_i a_i exp(-s_i |t|^2/2),  s_i=r_i^2>0.

Its spectral density is a positive finite sum of Gaussian densities (at least one weight is positive). Every covariance in this proof decays to zero as |t| tends to infinity.

## 2. A robust separation matching heights and gradients

Let e=v/|v| and b=w/|v|. For a graph point above x to be invisible, it is necessary and sufficient that some t>0 have x+t e in D and h(x+t e)-h(x)=b t. Take a closed box K containing the closure of D in its interior, so that segments joining points in D lie in K. Constant height shifts do not change Q.

Let X,Y be independent copies of the unit-scale field. Fix theta=1/2. For 0<k<1 set

    epsilon^2 = theta/(k^(-2)-(1-theta)),
    L_k(x)= k^(-1) Y(kx),
    H_k(x)= sqrt(1-theta) X(x) + sqrt(theta) epsilon^(-1) Y(epsilon x).

Both are stationary analytic fields. Their height variances are k^(-2), gradient covariance matrices I_n, and height-gradient cross covariances zero. In scale-measure notation, mu_L has one atom at k^2 of weight k^(-2); mu_H has atoms at 1 and epsilon^2 of weights 1-theta and theta epsilon^(-2). Their moments of order 0 and 1 agree exactly.

On K, grad L_k converges uniformly almost surely to grad Y(0). For almost every sample, e dot grad Y(0) != b. For sufficiently small k its directional derivative minus b has a strict constant sign on K. Along any segment this gives strict monotonicity of h(x+t e)-b t, hence visibility everywhere. More quantitatively, given any rho>0 choose delta>0 with P(|e dot grad Y(0)-b|<=2delta)<rho/2; for sufficiently small k, the event F on which the directional derivative minus b has constant sign and absolute value >=delta everywhere on K has probability >1-rho.

For the other field, after subtracting its value at zero,

    H_k(x)-H_k(0) -> G(x)=sqrt(1-theta)(X(x)-X(0))+sqrt(theta) grad Y(0) dot x

almost surely in C^1(K), because the scaled Y increment converges uniformly with its first derivatives to its linearization. Choose x0 in D, and 0<t1<t2 with the entire segment x0+[0,t2]e contained in a ball within D. The two-dimensional vector

    (G(x0+t1 e)-G(x0)-b t1, G(x0+t2 e)-G(x0)-b t2)

is nonsingular Gaussian: the X contribution is nonsingular by Section 1 and the independent linear Y contribution is positive semidefinite. In particular it has positive probability of lying in (1,infinity) x (-infinity,-1).

On that event continuity supplies an open ball B(x0,r) of base points within D, all their translated segments staying within D, and both inequalities holding uniformly with margins at least 1/2. The sample gradient is bounded on K. By a countable union over rational radii tending to zero and integer gradient bounds tending to infinity, some fixed r>0 and M<infinity give an event E of probability p>0 on which these uniform inequalities and sup_K |grad G|<=M hold. No independence of E and any other event is needed. By the almost sure C^1 convergence, for all sufficiently small k there is an event E_k of probability >=p/2 on which H_k has the same two inequalities uniformly on B with margins >=1/4 and gradient norm <=M+1 on K.

On E_k, all x in B are invisible by the intermediate value theorem applied in t between t1 and t2. Since graph-area density is sqrt(1+|grad h|^2), even after any additive perturbation whose C^1 norm on K is smaller than min(1/16,1), the inequalities persist and

    1-Q(H_k+perturbation) >= c = vol(B)/(vol(D) sqrt(1+(M+2)^2)) > 0.

For L_k on F, any perturbation with directional-derivative sup norm <delta/2 still yields Q=1. Fix rho<pc/8 and then fix k sufficiently small that both the H_k and L_k events just established hold. These are robust, strict inequalities; no blanket continuity of the visibility functional is assumed.

In particular E(1-Q(H_k))>=pc/2, while E(1-Q(L_k))<rho. This proves the theorem for m=1, with identical joint height-gradient laws and positive spectral densities, for every bounded open D and every nonvertical viewing direction.

## 3. Exact matching of all finite jet covariances

Fix m>=2 and the preceding k. For a field with covariance C_mu, every covariance between D^alpha h(x) and D^beta h(x), |alpha|,|beta|<=m, is given by differentiating C_mu at the origin with the appropriate sign. Odd total order gives zero; at even total order 2r the derivative is a fixed real constant times the scale moment M_r(mu)=sum a_i s_i^r, where 0<=r<=m. This follows directly by expanding exp(-s|t|^2/2). The derivative vectors are jointly Gaussian (difference quotients converge in mean square, or use the convergent Gaussian series). Consequently equality of M_0,...,M_m is sufficient for equality of the full joint m-jet laws.

Write d_r=M_r(mu_H)-M_r(mu_L) for 0<=r<=m. We already have d_0=d_1=0. Choose distinct positive constants c_0,...,c_m, and R>=1. The invertible Vandermonde system

    sum_{j=0}^m a_j(R) c_j^r = d_r R^(-2r),    r=0,...,m

has real coefficients a_j(R)=O(R^-4), because its inverse is fixed and its first two right-hand sides vanish. Define nonnegative scale measures

    mu_L,R = mu_L + sum_{a_j>0} a_j delta_{R^2 c_j},
    mu_H,R = mu_H + sum_{a_j<0} (-a_j) delta_{R^2 c_j}.

For each r<=m their moment difference is exactly

    M_r(mu_L,R)-M_r(mu_H,R)=-d_r+R^(2r) sum_j a_j c_j^r=0.

No numerical approximation occurs. The new fields are the old fields plus independent Gaussian corrections with amplitudes sqrt(|a_j|)=O(R^-2) at scales R sqrt(c_j).

## 4. The moment corrections are small in C^1 probability

Here is an elementary bound, to avoid assuming that pointwise small variance automatically implies a uniformly small perturbation. For a stationary analytic unit-scale X, for every finite p>=1, the p-th moments of the suprema of X and each first derivative on [0,1]^n are finite. Indeed for any C^n function f on that cube, successive one-dimensional fundamental theorem of calculus applications give

    sup |f| <= sum_{S subset {1,...,n}} integral_{[0,1]^S} |partial_S f(t_S,0_{S^c})| dt_S.

Take f=X or f=partial_i X and use Jensen, the inequality for a finite sum to power p, and the finite moments of stationary Gaussian derivatives up to order n+1. These derivative distributions have finite variances by differentiation of the squared-exponential covariance. Stationarity gives the same bound on every translated unit cube.

For the scaled process X(R sqrt(c_j) x) on K, the image of K is covered by O(R^n) translated unit cubes. A union bound and Markov's inequality show that, for every eta>0 and any p>n,

    P(sup_K |X(R sqrt(c_j) x)| > eta R) = O_eta(R^(n-p)) -> 0,

and the same for each unit-scale first derivative evaluated at R sqrt(c_j) x. By the chain rule, an amplitude O(R^-2) gives function and gradient sup norms tending to zero in probability. A fixed finite sum of independent such corrections also tends to zero in C^1 probability. The estimate does not require independence among the cubes.

## 5. Preserve the visibility gap

Let the corrected fields be L_R,H_R, constructed with independent added copies as above. With probability tending to one the correction to L_k has directional derivative norm <delta/2, so

    limsup_{R->infinity} E(1-Q(L_R)) <= P(F^c)<rho.

For H_k, the correction has C^1 norm <min(1/16,1) with probability tending to one. The probability of its intersection with E_k is at least p/2-o(1), so

    liminf_{R->infinity} E(1-Q(H_R)) >= pc/2 > rho.

For sufficiently large finite R the desired strict inequality holds. The fields remain finite positive mixtures of analytic squared-exponential covariances, and by Section 3 their full m-jet laws agree exactly. This completes the proof.

## Measurability and boundary conventions

The graph area formula is applicable to the analytic fields on bounded D; the denominator is finite positive because D has finite positive volume and grad h is bounded on K. To see the invisible set is Borel in sample function and x, exhaust D by compact K_j={x in D: dist(x,D^c)>=1/j, |x|<=j}. Use the countable union over j of existence of t in [1/j,j] with x,x+t e in K_j and h(x+t e)-h(x)=bt. In C(K) times K this is a projection with a compact witness interval of a closed set, and hence closed for each j. Integrating the complement against graph-area density yields a measurable Q. If v=0, every point is visible for every graph, so that case is correctly excluded.

## Reproducible exact subcertificate

sims/check_jet_matching41.py verifies the scale moment equations and correction rate bounds with rational arithmetic for sample m=2,...,8, scales R=10,100,1000, and a rational k. The proof of arbitrary m, the existence of robust events, and the probability estimates above are analytic, not replaced by the checker. No extra original-problem count: this is a companion to MO 508304.
