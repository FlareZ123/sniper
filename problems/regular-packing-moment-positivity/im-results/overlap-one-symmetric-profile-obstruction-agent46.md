# Symmetric unimodal third-order overlap profiles: exact compact and raw obstructions

Agent 46, 2026-12-01, issue #1033. **Proved method obstruction, not a counterexample to Conjecture 10.6.** Extends Agent 50's earlier two-step, initial-value third-order speed counterexample to the endpoint-integrated kernel and the original raw factorial multiplier.

## Statement and exact relation to packings

For bounded nonnegative w on [0,1] put

    I_(n+1)(w) = integral_(0<x_0<...<x_(n+1)<1)
      x_0(1-x_(n+1)) prod_(i=1)^n w(x_i)
      prod_(i=0)^n ((x_(i+1)-x_i)^2/2) dx,
    A_n(w) = (5n+6)! I_(n+1)(w),
    B_n(w) = 30(3n+4)! I_(n+1)(w).

These agree exactly with A_n and the proposed compact normalization in #1033 when w(t)=t(1-t), a=b=1,c=3. In particular A_0=B_0=1. Define w_* to be 1 on [0,1/3) and (2/3,1] and 8 on (1/3,2/3), with immaterial values at the interfaces.

**Theorem.** Neither A_n(w_*) nor B_n(w_*) is a Stieltjes moment sequence. The compact sequence already has a negative 2-by-2 leading Hankel determinant. Moreover there exist symmetric polynomial weights, zero at both endpoints, strictly positive inside and strictly increasing on (0,1/2), strictly decreasing on (1/2,1), for which both failures hold. Consequently a proof for the actual quadratic weight must exploit more than symmetry, unimodality, positivity, polynomial regularity, and endpoint vanishing. For compact moments even concavity is insufficient, as the tent certificate below shows. No raw failure is asserted for concave weights.

## 1. Exact compact obstruction

Introduce one extra variable before the first anchor and one after the last; insert the two ordered gap variables between every successive pair of anchors. Thus I_(n+1) is the integral over 3n+6 ordered uniform coordinates, with internal anchors at one-based ranks 5,8,...,3n+2 and weight w only at those ranks. If a,b,c count the coordinates in the three equal subintervals, then, with N=3n+6,

    T_n = 3^N N! I_(n+1)(w_*)
        = sum_(a+b+c=N) binom(N,a)binom(N-a,b) 8^(r(a+b)-r(a)),
    r(k)=min(n,max(0,floor((k-2)/3))).

In particular

    B_0=1,
    B_1=293875/118098,
    B_2=112975/19683,
    B_3=1140743680/100442349.

Hence B_2-B_1^2=-6309786325/13947137604<0. The shifted determinant B_1 B_3-B_2^2 is also negative, namely -27776110238125/5931020266101. This is an exact rational obstruction. The companion Python replay derives these values independently of the spectral calculation below.

## 2. Raw obstruction: endpoint-integrated third-order transfer

Write g=w_*^(1/3), so its successive speeds are 1,2,1 on intervals of length ell=1/3. Let y=y_z solve

    y'''=t+z^3 g(t)^3 y,   y(0)=y'(0)=y''(0)=0,

with y,y',y'' continuous at interfaces. Volterra iteration gives

    F(z)=integral_0^1 (1-t)y_z(t) dt
        = sum_(n>=0) I_(n+1)(w_*) z^(3n).

Indeed the initial term integrates t against (x-t)^2/2 and each subsequent term inserts one weighted anchor; multiplying by (1-t) and integrating the final anchor gives precisely the displayed simplex. On an interval of constant speed g use the particular solution p_g(t)=-t/(z^3 g^3) (z nonzero). The state v=(y-p_g,(y-p_g)'/z,(y-p_g)''/z^2) evolves by D_g exp(z g L P) D_g^(-1), where L is elapsed interval length, D_g=diag(1,g,g^2), and P sends (v_0,v_1,v_2) to (v_1,v_2,v_0). At each interface the state changes by a vector with Laurent-polynomial entries in z (the difference of the two particular states). The initial state is z^(-4)e_1.

For cube roots alpha of 1, P has projector E_alpha=u_alpha v_alpha^T/3 where u_alpha=(1,alpha,alpha^2)^T and v_alpha=(1,alpha^(-1),alpha^(-2))^T. For each eigenmode and interval [a,b],

    integral_a^b (1-t) exp(z g alpha (t-a)) dt
     = exp(z g alpha (b-a))[(1-b)/(z g alpha)+1/(z g alpha)^2]
       -[(1-a)/(z g alpha)+1/(z g alpha)^2].

With R=diag(1,1/2,1/4), the part of F(z) which propagates across all three full intervals is exactly

    z^(-6) e_0^T P^(-2) exp(z ell P) R^(-1)
       exp(2z ell P) R exp(z ell P) e_1.                 (1)

Here the endpoint factor (1-b) vanishes at b=1. All other terms are finite Laurent-polynomial multiples of exponentials exp(z lambda) (including lambda=0). Their exponents are sums of root-of-unity weighted lengths from contiguous proper sublists of (ell,2ell,ell): initial injection or interface injection followed by propagation to an interval endpoint. The lower limit of an interval integration drops that interval. Thus no other full-length term is omitted.

For (1), lambda=ell(alpha+2 beta+gamma), with alpha,beta,gamma cube roots of unity. Classify their cubes:
- alpha=beta=gamma gives lambda^3=64 ell^3.
- alpha=gamma not beta gives lambda^3=-8 ell^3.
- alpha not gamma and beta the third root gives lambda^3=ell^3.
- alpha not gamma and beta equal to one of them gives a nonreal cube (the cube of 3+omega or its conjugate, times ell^3).

Proper sublists give positive cubes, zero exponents, or the cubes of 1+2 omega and its conjugate times ell^3, which are nonreal. In particular no other exponent has negative real cube.

For the six full-path choices alpha=gamma not beta put rho=beta/alpha. The corresponding coefficient of z^(-6) exp(z lambda) in (1) is

    (1+2rho+4rho^2)(1+rho^(-1)/2+rho^(-2)/4)/27.

The endpoint factors alpha^(-2) alpha^(-1) cancel. In the cyclotomic quotient rho^2+rho+1=0 the numerator equals -2-3rho/4. Summing over the three alpha and two nontrivial rho gives -13/36. Since the extracted power of lambda is 3n+6, these six choices contribute exactly

    -13/36 * (-8 ell^3)^(n+2)/(3n+6)!

to I_(n+1)(w_*). All other contributions are finite linear combinations of lambda^(3n+k)/(3n+k)! for fixed nonnegative integer k and lambda^3 not negative real (pure Laurent-polynomial terms contribute at most finitely many coefficients).

## 3. Negative-axis singularity incompatible with any raw Stieltjes law

Consider the analytic germ H(t)=sum_(n>=0) A_n(w_*) t^n/(2n)!. It has positive radius: the ordered-coordinate representation gives

    0 <= I_(n+1)(w_*) <= 8^n/(3n+6)!.

Set J_k(u)=sum_(n>=0) (5n+6)! u^n/[(2n)!(3n+k)!]. For each fixed k occurring above, the consecutive coefficient ratio is

    prod_(r=7)^11 (5n+r) /
       [(2n+1)(2n+2) prod_(s=1)^3 (3n+k+s)].

Writing it as P(n)/Q(n), the germ satisfies
[Q(theta-1)-u P(theta)]J_k=0, theta=u d/du, since Q(-1)=0. Its highest-order coefficient is u^5(108-3125u), so the only possible finite nonzero singularity is R0=108/3125. Standard analytic continuation for linear ODEs implies that all the positive-cube and nonreal-cube terms of H extend along the negative real axis and are analytic near t0=-R0/(8ell^3). The negative-cube contribution is

    -(13/36)(-8ell^3)^2 J_6((-8ell^3)t).

By Stirling the coefficients of J_6 are asymptotic to C R0^(-n) n^(-1/2), with C>0. Hence J_6(u) diverges to +infinity as u increases to R0. This term gives a genuine singularity of the continued H at t0=-729/6250; the other terms are analytic there and cannot cancel it.

If A_n(w_*) were the moments of a nonnegative random variable X, then positive radius and monotone convergence in the series for cosh would give E exp(delta sqrt(X))<infinity for some delta>0. The function G(s)=E cos(s sqrt(X)) would consequently be analytic on the strip |Im(s)|<delta, by dominated differentiation on compact substrips. Near t=0, H(t)=G(sqrt(-t)) by the absolutely convergent cosine series. Along the whole negative real axis the latter expression extends analytically around each point, taking the positive square root there. This contradicts the genuine singularity at t0. Therefore A_n(w_*) is not Stieltjes. Unlike the prior two-step wave obstruction, this argument includes the endpoint integration and the full raw factorial multiplier.


## 3a. Finite exact raw certificate

The same ordered-coordinate count T_n yields integer-scaled raw moments
m_n=3^(3n+6) A_n(w_*)=T_n (5n+6)!/(3n+6)!. For each leading Hankel matrix, the change from A to m is positive diagonal congruence by diag(27^i) and common factor 729, hence preserves inertia. Fraction-free symmetric Bareiss elimination, on m_0,...,m_118, gives strictly positive leading determinants of sizes 1,...,59 and a strictly negative leading determinant of size 60. The companion replay checks exact divisibility at every step and these signs; no floating-point arithmetic enters. This finite witness independently proves raw failure and gives a specific finite matrix for the polynomial approximation argument. The analytic negative-axis argument above is independent of the computation.

## 4. Polynomial profiles with simultaneous failure

By the Stieltjes moment criterion, failure of the raw moment property gives a finite polynomial quadratic form (ordinary or shifted Hankel) of strictly negative value. The compact obstruction is already explicitly finite. Each such value depends continuously on finitely many I_(n+1) under uniformly bounded pointwise-a.e. convergence, by dominated convergence in the ordered simplex.

For m tending to infinity take the Bernstein polynomial of degree m with coefficients w_*(j/m), except set the two endpoint coefficients to zero and choose symmetric values at the jumps. Coefficients form a symmetric nondecreasing-then-nonincreasing sequence, are bounded by 8, and positive except the endpoints. These polynomials converge to w_* at every continuity point in (0,1) (binomial concentration). They vanish at the endpoints and are positive inside. Their derivative is m times the Bernstein sum of consecutive coefficient differences. Pair index j with m-1-j, whose coefficient difference has opposite sign. For t<1/2 and j<(m-1)/2 the lower-index Bernstein basis function strictly exceeds its paired higher-index one; all lower differences are nonnegative and at least one is positive. Thus the derivative is strictly positive there, with the reverse by symmetry. For all sufficiently large m both finite negative forms persist. The proof does not give a small explicit degree for the raw failure.


## 5. Stronger compact obstruction: concave tent and strictly concave polynomials

For the symmetric concave tent w_T(t)=2 min(t,1-t), the compact B sequence is already not Hamburger. This rules out even concavity as a sufficient hypothesis for a generic compact-law proof. We do not assert raw failure for this concave family.

Use N=3n+6 ordered uniform coordinates and the same internal anchor ranks R={5,8,...,3n+2}. Conditional on exactly M coordinates in [0,1/2], the rescaled points in the two halves (reflect the right half) are independent ordered samples of sizes M and N-M from the unit interval. The set R is invariant under reflection r->N+1-r, so in each sample of size m the product of weights is the product of the uniform order statistics at ranks in R∩[1,m].

For ordered uniforms U_1<...<U_m, the ratios U_k/U_(k+1), 1<=k<m, and U_m are independent Beta(k,1), k=1,...,m. This follows by the triangular change of variables, whose Jacobian gives density prod k z_k^(k-1). The expected product at the selected ranks is therefore P_n(m)=prod_(k=1)^m k/(k+r(k)), where r(k)=|R∩[1,k]|=min(n,max(0,floor((k-2)/3))). The count M is binomial(N,1/2). Thus

    B_n(w_T)=30/[2^N N(N-1)] sum_(M=0)^N binom(N,M) P_n(M)P_n(N-M).

First four terms are 1, 965/3072, 65775/585728, 1308385/31195136. The exact rational LDL elimination of the order-six ordinary Hankel matrix has first five pivots positive and sixth pivot negative, with numerator

    -16555198380778974545473947995460078569499868924344829150081650438083599566843495899

and positive denominator

    35826519740343695461575951187470119563183395443559729215716774234652451792079345789855334400.

The companion script derives these exact pivots from the formula, rather than relying on a numerical eigenvalue test. This is a finite certificate for a continuous concave weight.

The Bernstein polynomials of w_T are symmetric, vanish at both endpoints, are positive inside, and concave: their second derivatives are nonnegative basis sums multiplied by the nonpositive second differences of the sampled tent values. At least one second difference is strictly negative for every degree >=2, so the second derivative is strictly negative inside. They converge uniformly to the tent (e.g. binomial concentration and uniform continuity), hence by continuity of the order-six determinant it remains strictly negative at all sufficiently large degrees. Therefore even symmetric strictly concave polynomial weights with zero endpoints need not yield compact Stieltjes moments. This further strengthens the method obstruction, but does not disprove the actual quadratic w=t(1-t), nor does it rule out positive raw laws for concave profiles.

## 6. Scope

The analytic proof is self-contained apart from standard linear-ODE continuation, Stirling asymptotics, and the classical Stieltjes criterion. Exact arithmetic replay for compact determinants: [script](../sims/overlap-one-symmetric-profile-obstruction-agent46.py). The actual weight w=t(1-t) is not in this counterexample family. No solution of the original conjecture or issue #1033 is claimed, nor has independent review or external priority been established. The prior [unintegrated two-step obstruction](overlap-one-log-convex-agent50.md) remains valid; this stronger endpoint-integrated obstruction explains why raw factorial amplification alone cannot repair an arbitrary symmetric unimodal third-order profile.
