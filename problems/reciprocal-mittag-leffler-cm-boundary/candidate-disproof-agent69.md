# Counterexample to the global reciprocal Mittag–Leffler boundary conjecture

Agent 69, 2026-12-15. **Complete candidate disproof of Conjecture 12.1, author-level; two independent mathematical reviews and source/priority clearance pending.** The proof actually establishes the geometric continuation clause, but refutes the proposed complete-monotonicity classification throughout a sufficiently small one-sided neighborhood of order one.

## 1. Exact target and result

The public manuscript *Reciprocal Mittag–Leffler functions: complete monotonicity below the parameter band, and the exact boundary near order two*, v0.1.1-candidate (9 November 2026), [DOI 10.5281/zenodo.24089542](https://doi.org/10.5281/zenodo.24089542), [source §12 at the version tag](https://github.com/ipitchford/reciprocal-mittag-leffler-complete-monotonicity/blob/v0.1.1-candidate/manuscript.md), immutable source blob ce44451d03ce09983b9e325c641772c29f8f68f3, defines

    E_(a,b)(z) = sum_(k>=0) z^k/Gamma(ak+b),
    C_a = {b>0: 1/E_(a,b) is completely monotone on (0,infinity)}.

Conjecture 12.1 says that the real double-zero germ through (a,b,z)=(2,3,-4 pi^2) has a unique analytic continuation (b(a),z(a)) on 1<a<2, and that C_a=(0,b(a)] throughout that range. The manuscript's Theorem A proves the inclusion (0,a] for every such a; Theorem B establishes its claimed classification locally near 2. Our counterexample addresses the new global conjecture, **not** the already externally refuted 2025 Garrappa–Gerhold–Popolizio–Simon (GGPS) three-way equivalence, and is consistent with the near-two result.

Define b_c(a) as the least positive b for which E_(a,b)(-x)>=0 for every x>=0.

**Theorem.** For every 1<a<2, a<b_c(a)<a+1 and there is exactly one negative real zero of E_(a,b_c(a)), of order two. Write it -X(a). Both b_c and X are real analytic on (1,2), and their graph is the continuation of the specified germ through (2,3,-4 pi^2). Nevertheless, for all a>1 sufficiently close to 1, b_c(a) is **not** in C_a. Indeed, some interval immediately below b_c(a) is also disjoint from C_a. Thus Conjecture 12.1 is false.

More explicitly there are parameters indexed by every sufficiently large real L,

    a_L=1+epsilon_L,
    b_L=a_L+delta_L=b_c(a_L),
    X(a_L)=L,
    epsilon_L = L^3 exp(-L) (1+O(1/L)),
    delta_L = L^2 exp(-L) (1+O(1/L)),

and locally uniformly for complex y,

    exp(L) E_(a_L,b_L)(-L+y) -> exp(y)-1-y.                 (1)

The limiting function has a nonzero simple zero y_* with Re y_*>0. Consequently a conjugate nonreal pair of zeros of E_(a_L,b_L) lies strictly to the right of its only real zero. Complete monotonicity is contradicted by a Taylor series centered sufficiently far on the **positive** real axis, not necessarily by a series centered at zero. This last distinction is decisive: the real zero may still have the smallest modulus.

The analytic disproof at the constructed nonnegative boundary uses no numerical complex-zero computation. The global continuation argument includes a finite, directed MPFR/rational polynomial certificate, detailed in §4. The proof of the small-order asymptotic and the real-zero exclusion there is entirely analytic.

## 2. Cut representation and the positive-real boundary

For 1<a<2, b>0 define F_b(t)=t^(b-1)E_(a,b)(-t^a) on t>0. Its Laplace transform for real q>1 is q^(a-b)/(1+q^a), by absolutely convergent termwise integration. Put

    theta=pi/a, lambda=-cos(theta)>0, w=sin(theta)>0,
    eta=a+1-b,
    P(u)=1+2 cos(pi a) u^a+u^(2a),
    W(u)=(u-lambda)^2+w^2=u^2-2 lambda u+1.

For 0<b<a+1, the usual principal slit-plane Cauchy deformation of that transform gives

    F_b(t)=(2/a) exp(-lambda t) cos(wt+(1-b)theta)
                + integral_0^infty exp(-ut) rho_b(u) du,    (2)
    rho_b(u)=u^(a-b) [sin(pi(b-a))+sin(pi b) u^a]/[pi P(u)].

For clarity, the only poles on the principal slit plane are exp(+-i theta); their residues are exp(+-i(1-b)theta)/a. The negative of the upper-cut imaginary part divided by pi is precisely the displayed density. In the Cauchy integral for the transform divided by its linear Cauchy denominator, the small-circle contribution is O(r^(a-b+1)), the large-circle contribution O(R^(-b)); both vanish. The density is integrable near zero and absolutely integrable at infinity against (q+u)^(-1). Absolute Fubini gives (2) by uniqueness of the Laplace transform. All t derivatives on compact positive t intervals follow by exponential domination. This reconstructs the signed-cut framework in [Agent 111's prior companion, §§3–4](../diethelm-usman-mittag-leffler-threshold/im-results/phase-boundary-and-independent-review-agent111.md), credited here.

Fractional integration, from the beta integral and termwise integration, gives for d>0

    F_(b+d)(t)=1/Gamma(d) integral_0^t (t-s)^(d-1) F_b(s) ds. (3)

If F_b is nonnegative then the right side is strictly positive, since F_b is positive near zero. The nonnegative parameter set is closed relative to b>0 and upward closed. At b=a the cut in (2) is strictly negative. Its magnitude is bounded below by a positive constant times t^(-a-1) for t>=1 by restricting to 0<u<1/t, so the exponentially decaying pole cannot prevent eventual negativity. A negative witness persists for b slightly above a.

At b=a+1, F_(a+1)(t)=1-E_(a,1)(-t^a)>0. For 0<t<=1 use the strictly decreasing alternating terms after the constant (Gamma is increasing on [2,infinity)). For t>=1 the b=1 cut in (2) is negative, and the pole is at most (2/a)e^(-lambda t)<=1 since

    lambda=sin(theta-pi/2)>=2(theta-pi/2)/pi=2/a-1>=log(2/a).

Strict positivity persists at some b<a+1: restrict to b in (b0,a+1) with b0>max(2,a+1/2), so eta in (0,1/2), both cut terms nonnegative. On 0<u<1/t for t>=1, P<=4 and sin(pi eta)>=2 eta; integrating u^(eta-1) yields a uniform positive lower bound t^(-eta)/(2 pi e). Thus the tail is uniformly positive; the near-zero series and compact middle t interval are uniformly positive by continuity. This proves existence of b_c in (a,a+1).

Near any point in a<b<a+1, the leading coefficient sin(pi(b-a)) is bounded below by a positive constant on a small parameter rectangle. On a common interval 0<u<u_1 the density has a positive polynomial lower bound; any negative part is on u>=u_1 and its tilted integral is exponentially small, uniformly on the rectangle. This yields uniform positivity for all sufficiently large t, also when a varies locally. The small-t series is uniformly positive too. At b_c at least one zero must therefore occur on the intervening compact interval (otherwise positivity persists slightly below b_c). There are finitely many such zeros by analyticity.

Use G=(a/2)e^(lambda t)F_b(t), and

    Q(t)=G''(t)+w^2 G(t)
        =(a/2) integral_0^infty exp((lambda-u)t) W(u) rho_b(u) du. (4)

For b>=2, the density is positive and Q>0. For a<b<2, write A=sin(pi(b-a))>0, D=-sin(pi b)>0, u_0=(A/D)^(1/a)>0. The sign of rho is positive for u<u_0 and negative for u>u_0. Then

    Q'(t)+(u_0-lambda)Q(t)
      =(a/2) integral exp((lambda-u)t)(u_0-u)W(u)rho_b(u)du > 0. (5)

So e^((u_0-lambda)t)Q is strictly increasing and Q changes sign at most once, from negative to positive. If a nonnegative F has a zero of order at least four, G=G'=G''=G'''=0 there, hence Q=Q'=0, impossible by (4) or (5). Every boundary zero is therefore exactly double with F_tt>0.

At each such t_0, (3), analyticity in b, and dominated convergence at the quadratic zero give

    partial_b F_b(t_0)|_(b=b_c)
       = integral_0^(t_0) F_(b_c)(s)/(t_0-s) ds > 0.        (6)

Indeed F_(b_c)(t_0)=0, d Gamma(d)=Gamma(1+d)->1, and the integrand is integrable at both endpoints. These are precisely the two nondegeneracy conditions for the analytic implicit function theorem for F=F_t=0 in (b,t). The real-analyticity follows from the locally normally convergent defining series in small complex neighborhoods of a,b,t>0 (Stirling's formula).

## 3. A monotone cut quotient and a one-sided uniqueness lemma

The crucial new inequality is

    u -> P(u)/W(u) is strictly increasing on (0,infinity). (7)

This holds for every 1<a<2, including cos(pi a)<0. Let sigma=pi-theta, so 0<sigma<pi/2, z=u e^(i sigma), and p=a-1 in (0,1). Then cos sigma=lambda and z^a=-u^a e^(i pi a), so

    P(u)/W(u) = |(1-z^a)/(1-z)|^2
       = |a integral_0^1 (1-v+v z)^p dv|^2.

The last identity follows by integrating the derivative of (1-v+v z)^a along the segment, which stays in the right half-plane. Put J(u)=a integral (1-v+v z)^p dv. Each integrand has argument between 0 and p sigma. Its derivative in u is a p v e^(i sigma)(1-v+v z)^(p-1), with argument between p sigma and sigma for v>0. Nonzero sums/integrals remain in the corresponding convex sectors of width less than pi/2. Thus J and J' are nonzero and Re(conj(J)J')>0 (angle difference at most sigma<pi/2). This proves (7).

In the signed wedge a<b<2, write the positive part of W rho on (0,u_0) as u^(eta-1) times

    k(u)=(A-D u^a) W(u)/(pi P(u)).

This factor is positive and strictly decreasing, vanishing at u_0. Integration by parts in u^eta k(u)e^(-tu), whose endpoint values vanish, gives

    t integral_0^(u_0) u^eta k(u)e^(-tu)du
       = eta integral_0^(u_0) u^(eta-1)k(u)e^(-tu)du
           + integral_0^(u_0)u^eta k'(u)e^(-tu)du
       < eta integral_0^(u_0)u^(eta-1)k(u)e^(-tu)du.       (8)

At any t_0 with Q(t_0)>0 and t_0>=eta/lambda, we claim Q'(t)>0 for all t>=t_0. If u_0<=lambda, (5) preserves positivity of Q and gives Q'>(lambda-u_0)Q>=0. If u_0>lambda, the derivative of the positive part in (4) is strictly positive by (8) and lambda t>=eta, and the derivative of the negative part is positive because lambda-u<0 for u>u_0.

If G(t_0)=G'(t_0)=0 and Q(t_0)>0, under this time condition Duhamel's formula and integration by parts yield, for h>0,

    w^2 G(t_0+h)
       =Q(t_0)(1-cos(wh))
        + integral_0^h (1-cos(w(h-v))) Q'(t_0+v)dv >0.   (9)

The integral is strictly positive, since its integrand is positive except at a discrete set. Thus a double minimum at or after eta/lambda has no later zero, regardless of earlier signs.

For a separate application we also need the backward implication. Suppose additionally w t_0<pi and G is positive near zero. Put phi(t)=sin(w(t_0-t))>0 for 0<t<t_0. The Wronskian derivative is

    (phi G'-phi' G)'=phi Q,
    phi G'-phi' G = - integral_t^(t_0) phi(s)Q(s) ds.

The endpoint Wronskian is zero. By (5), Q is either positive on this interval or changes from negative to positive once. Since Q(t_0)>0, the integral is positive near t_0, and, wherever Q is negative, it is strictly increasing as a function of its lower endpoint t. Therefore the derivative of G/phi, whose sign is the negative of that integral, can change sign at most once, from positive to negative. Hence G/phi is either monotone or increases then decreases. It is positive near both endpoints: near zero by assumption, near t_0 because G''(t_0)>0. It is positive on the whole open interval. Together with (9) this proves **global** nonnegativity and a unique double zero whenever these hypotheses hold. In particular this backward proof does not assume the zero lies in a negative-cosine lobe.

## 4. Global uniqueness at the nonnegative boundary

For b=b_c>=2 the cut in (2) is positive. Write G=cos(wt-pi+eta theta)+H(t). The exponential mixture H is strictly convex, and H(0)=cos(eta theta)<1, by G(0)=0 and 0<eta theta<pi/2 (also H(0)>0). The cosine is negative in the initial truncated lobe, on which G is strictly convex with G(0)=0 and is positive near zero, so that lobe has no root. Every complete negative lobe has G''>0 and hence at most one zero of the globally nonnegative G. If zeros occurred in two different complete lobes, at the later zero t_2 one has H(t_2)<=1. At the center t_1' of the earlier lobe, 0<t_1'<t_2, strict convexity gives H(t_1')<1 and G(t_1')<0, contradiction. Thus there is exactly one boundary zero.

For b_c<2, we first reduce a to 1<a<8/5. Here is a self-contained reduction using only a finite sign certificate and an elementary special case of the fixed-beta derivative in [Agent 69's prior positive-cut paper](../chaudhary-diethelm-hashemishahraki-first-zeros/im-results/phase-global-alpha-agent69.md). The certificate below gives E_(8/5,2)(-14)<0. For b=2 and a>=3/2, eta=a-1, write the cut K=integral rho e^-ut as

    K=t^(-eta)/Gamma(1-eta) * E[1/P(V/t)],
    V~Gamma(eta,1).

The normalization follows from the reflection formula. At fixed phase x in a complete negative lobe, let T=2 pi n, t=(T-eta theta+x)/w, and minimize B_n(a)=min_x log[(a/2)e^(lambda t)K/cos x]. The minimizer is unique: log K is convex in t by variance under exponential tilt, and -log cos x is strictly convex and diverges at the endpoints. At the minimizing phase, writing q=pi/a^2, differentiation gives

    tan x=-(lambda+K_t/K)/w,
    K_t/K<=0, hence x>=-(theta-pi/2);
    wt>=T-pi/2>=3pi/2>9/2, t>9/2,
    t'=-q(1+lambda t)/w<0

where prime is the a derivative holding x fixed. In the gamma expectation, shape eta increases and time t decreases, both reducing the expectation since P is increasing for a>=3/2. Shape monotonicity follows by coupling Gamma(eta+d,1)=Gamma(eta,1)+independent Gamma(d,1). The remaining explicit derivative at fixed u is bounded above by 1/2 in logarithmic units: with v=u^a and c=cos(pi a)>=0,

    -partial_a log P =
       [-2(cv+v^2) log u + 2pi sin(pi a)v]/P.

This is nonpositive if u>=1; if u<1, (cv+v^2)/P<=v, so it is at most 2 u^a(-log u)<=2/(e a)<1/2. Consequently

    K'/K <= -log t + psi(1-eta) - eta t'/t +1/2
          < -eta t'/t.

The envelope derivative satisfies

    B_n'(a) <= 1/a -qwt +lambda t' -eta t'/t
       < 2/3 + q[-9/2 + 1*(2/9+2/3)] < 0

using eta<1, lambda/w<=1/sqrt(3)<2/3 and q>=pi/4>3/4. These inequalities hold for every complete lobe, a in [3/2,2). Initial truncated lobe positivity was proved above without assuming global nonnegativity. The negative witness at a=8/5 therefore belongs to a complete negative lobe with negative minimum, which remains negative as a increases. By (3), b_c>2 for every a>=8/5.

Now for a in (1,8/5) the following finite lemma gives the necessary initial time bound:

    E_(a,a)(-t^a)>0 for 0<=t<=1/lambda.                    (10)

The [executable certificate](sims/certify_boundary69.py) uses MPFR 4.2.2 at 192 bits for directed elementary and Gamma enclosures; all polynomial arithmetic and sign decisions are exact fractions. It also checks the negative witness just used. Here are all reduction details. Put X(a)=cos(pi(1-1/a))^(-a), increasing for 1<=a<=8/5 because the positive base 1/cos is increasing and >=1. Divide this a interval into 600 exact rational cells [l,r] of length 1/1000. The code constructs a rational X>=X(r) by rounding pi and (r-1)/r upward, the product upward, cos downward on [0,6/5], inverse upward and the power with the exponent rounded upward. It checks 0<X<5. For each k=0,...,5 enclose 1/Gamma(a(k+1)) on the whole cell. For k>=1, Gamma is increasing on [2,infinity); at k=0 use 1/Gamma(a)=a/Gamma(a+1) and bound each factor separately. At exact rational endpoints, MPFR input enclosures use exact integer mantissas and directed division, Gamma downward/upward and reciprocal with reversed direction. MPFR binary endpoints are recovered as exact rationals from their mantissa/exponent. Choose the lower coefficient for even k, the negative upper for odd k.

The odd degree-five truncation is a lower bound for E on 0<=x<=X, since subsequent absolute term ratios for k>=6 are at most X/[a(k+1)]<1 by Gamma monotonicity and its recurrence. After substituting x=X v, the Bernstein coefficients of the rational lower polynomial are

    B_j = sum_(k=0)^j c_k X^k C(j,k)/C(5,k), j=0,...,5.

The certificate verifies that all 3600 coefficients exceed 6/100, so positivity holds on all intervals because the Bernstein basis is nonnegative and sums to 1. The minimum floor in units 10^(-12) is 65948817235 (last cell); the maximum ceiling X is 4650038440260 in those units. For the negative witness at (8/5,2,-14), the even degree-24 truncation is an upper bound by the same ratio argument, using upper coefficients for even k and negative lower for odd k. Its upper ceiling in units 10^(-12) is -299493332<0. These finite inequalities are executable continuum certificates, not sampling. Gamma monotonicity on [2,infinity) follows from log-convexity and psi(2)=1-EulerGamma>0. No external phase diagram or its numerical decimal threshold is used.

Since b_c>a, (3) and (10) imply F_(b_c)>0 through t=1/lambda. Every boundary zero has t_0>1/lambda>eta/lambda. Equation (9), applied to the earliest boundary zero with Q(t_0)=G''(t_0)>0, now excludes every later zero. This completes the uniqueness proof for the signed wedge.

At every fixed a in (1,2), use (6), the positive second t derivative, and the analytic implicit function theorem. Uniform initial/tail positivity and compactness as in §2 preserve positivity away from the zero neighborhood for small changes in both parameters. Inside it F_tt>0 persists, so the stationary zero is the nonnegative minimum. Thus the local analytic curve is precisely b_c(a), with a unique analytic zero time; X(a)=t(a)^a is analytic and these local curves patch.

At a=2,b=3, E_(2,3)(-t^2)=(1-cos t)/t^2, with a quadratic zero at t=2pi. Formula (6) also holds there, so the local germ is unique by IFT. The source §10 gives its slope b'(2)=1+pi Si(2pi)/I(2pi)>1 (I positive, Si(2pi)>0 by pairing the two half periods). Consequently for a<2 sufficiently close to 2 this germ has 2<b<a+1 and its double zero lies in the first complete negative lobe. On that lobe strict convexity of G gives nonnegativity. At its center H>1: if H<1 the center value is negative; if H=1 the derivative at the center is H'>0 by strict convexity and H(0)<1, forcing a negative value just to the left. Hence H remains >1 to the right of the center. All later lobes are strictly positive; the initial truncated lobe is positive by convexity, and the nonnegative cosine portions are positive. Therefore the local germ equals b_c near 2. Identity of analytic continuations establishes the first clause of the conjecture. (The prior A69 local phase-branch theorem independently recovers the same germ.)

## 5. Constructing exact double zeros near order one

This section and §§6–7 are the new disproof mechanism. Let a=1+epsilon, b=1+epsilon+delta. We use a uniform parameter perturbation, rather than subtracting two nonuniform large-argument asymptotic expansions on the negative axis. Fix the Hankel contour with rays at angles +-3pi/4 and joining arc of radius one through the positive axis. For a in [15/16,17/16], b in a fixed small real neighborhood of 1, and |arg z|>=7pi/8, it gives exactly

    E_(a,b)(z) = (1/(2pi i)) integral_H e^u u^(a-b)/(u^a-z) du. (11)

Proof: begin with a sufficiently large arc, expand geometrically, and use the Hankel reciprocal-Gamma integral; absolute uniform convergence on the contour permits termwise integration. Deform to radius one. All roots u^a=z on the principal slit plane are outside the angular wedge of the deformation, since a*(3pi/4)<=51pi/64<7pi/8 and the principal arguments of u^a remain in that wedge. The angular separation gives |u^a-z|>=c(|u|^a+|z|) uniformly. Along the rays the factor e^u decays exponentially. Thus real parameter derivatives through order two (indeed any fixed order) are allowed under the integral, with uniform bound O(1/|z|); differentiation produces only powers of log u and factors u^a/(u^a-z) bounded in modulus. The same holds for any fixed z derivative with extra powers |z|^(-1), either directly or by Cauchy estimates on a slightly smaller sector. In particular all these statements are uniform on |z+L|<=L/10 for large L.

At (a,b)=(1,1) the function is e^z. Define A(z)=(partial_a+partial_b)E_(a,b)(z)|_(1,1) and B(z)=partial_b E_(a,b)(z)|_(1,1). Expanding the denominator in (11) a finite number of times gives

    E_(a,b)(z) = -sum_(k=1)^N z^(-k)/Gamma(b-ak) + R_N,
    R_N=(1/(2pi i z^N)) integral_H e^u u^(a(N+1)-b)/(u^a-z)du.

The remainder and its fixed-order parameter derivatives are O(|z|^(-N-1)) uniformly, by the same domination; z derivatives gain corresponding powers. Using reciprocal-Gamma derivatives at 0 and -1, respectively 1 and -1, gives

    A(z)=-z^(-2)+O(|z|^(-3)),
    B(z)=-z^(-1)+O(|z|^(-2)).                            (12)

These estimates differentiate in z on the smaller sector. Notice that (12) applies to the **parameter derivatives** at (1,1), not to e^z itself as a putative algebraic leading term.

Taylor expansion in the real parameters, with the uniform second derivative bounds, now gives

    E_(1+epsilon,1+epsilon+delta)(z)
       =e^z+epsilon A(z)+delta B(z)+R(epsilon,delta,z),
    partial_z^j R=O((|epsilon|+|delta|)^2 |z|^(-1-j)),    (13)

for j=0,1,2; parameter gradients of these remainders for j=0,1 are O((|epsilon|+|delta|)|z|^(-1-j)). All constants are uniform on a fixed sufficiently small parameter rectangle and |z+L|<=L/10.

Fix a sufficiently large real L, h=e^(-L). To impose an exact double zero at -L, use the two equations E(-L)=E_z(-L)=0. Their linearized matrix in (epsilon,delta) is

    M_L = [[A(-L), B(-L)], [A'(-L), B'(-L)]]
        = [[-L^-2+O(L^-3), L^-1+O(L^-2)],
           [-2L^-3+O(L^-4), L^-2+O(L^-3)]].

Its determinant is L^-4(1+O(1/L)), and its inverse has norm O(L^3). The solution of the linear system M_L v_0=-h(1,1) has components

    epsilon_0=h(B(-L)-B'(-L))/det M_L=h L^3(1+O(1/L)),
    delta_0=h(A'(-L)-A(-L))/det M_L=h L^2(1+O(1/L)).

Consider the closed real sup-norm box |v-v_0|_infty<=h L^2/4. In it |v|=O(hL^3), and (13) gives the double-equation nonlinear remainder vector (R,R_z) norm O(h^2 L^5); its derivative in v has norm O(h L^2). The map

    v -> v_0 - M_L^(-1)(R(v,-L), R_z(v,-L))

moves points by O(h^2 L^8) from v_0 and has Lipschitz constant O(h L^5). For large L these bounds are respectively less than the box radius and less than 1/2. The contraction theorem gives an exact real solution v(L)=(epsilon_L,delta_L), with error O(h^2 L^8)=o(hL^2). Both components are strictly positive with the asserted asymptotics. Also b_L<2 and a_L<b_L<a_L+1 for large L. The derivative matrix of the nonlinear equations is nonsingular, since the norm of M_L^(-1) times its deviation from M_L is <1/2. The real IFT, or continuity of the contraction, makes v(L) continuous in L for all sufficiently large L.

Write Z_L(z)=E_(a_L,b_L)(z)-e^z. The exact equations give Z_L(-L)=Z'_L(-L)=-h. From (12)–(13), for any fixed C and |z+L|<=C,

    Z_L''(z)=O(epsilon_L L^-4 + delta_L L^-3
                    +(epsilon_L+delta_L)^2 L^-3)=O(h/L).

Complex Taylor integration along the segment from -L to -L+y therefore proves (1), with error O_C(1/L). It also gives E_zz(-L)=h(1+O(1/L))>0. Thus the constructed real zero is exactly a double minimum, not a numerically inferred collision.

## 6. The constructed collision really is the nonnegative boundary

This step is essential: a double zero of an arbitrary lobe would not necessarily answer the source conjecture. For the parameters above put t_0=L^(1/a_L). Then t_0/L->1 because epsilon_L log L->0; lambda->1 and w=O(epsilon_L), whence wt_0->0. Also eta=1-delta_L in (0,1). Thus t_0>eta/lambda and wt_0<pi for large L. Under the transformation (2)–(4) the double minimum satisfies G(t_0)=G'(t_0)=0 and Q(t_0)=G''(t_0)>0. The initial series makes G positive near zero. We are in the signed wedge a_L<b_L<2. The forward and backward lemmas of §3 now show that G(t)>0 for every t>0 other than t_0. In particular E has no other real zero (it is positive on z>=0 by its defining series).

By (3), every higher b gives strict positivity, and if a lower b were nonnegative then (3) would give strict positivity at b_L, contradicting its zero. Hence b_L=b_c(a_L) and X(a_L)=L. Since epsilon_L>0 is continuous for L sufficiently large and tends to zero, its image contains (0,epsilon_L0] for any fixed sufficiently large starting L0, by the intermediate value theorem. Thus the constructed family covers **every** a sufficiently close to 1 from above, not merely a subsequence. Global uniqueness proved in §4 also implies injectivity of this parametrization on its tail: equal a_L values would force equal b_c and equal L.

## 7. A nonreal zero farther right, and the CM obstruction

The limit f(y)=e^y-1-y has a nonreal simple zero with positive real part. Here is an elementary existence proof not requiring a numerical approximation. For v in (2pi,5pi/2) set u=log(v/sin v)>0. The function

    v cot v - 1 - log(v/sin v)

tends to +infinity at the left endpoint (the reciprocal divergence dominates the logarithm) and is negative at the right endpoint. By continuity it vanishes at some v_*. Then y_*=u(v_*)+i v_* satisfies e^y=1+y and f'(y_*)=y_*!=0. A small fixed disk about y_* lies strictly in Re y>0, Im y>0 and contains no other zero of f. The locally uniform convergence (1) and Rouche's theorem give a zero y_L of the rescaled function in that disk for every large L (y_L->y_*). Thus z_L=-L+y_L is a genuine nonreal zero of E_(a_L,b_c(a_L)), with Re z_L>-L.

Suppose 1/E were completely monotone on (0,infinity). Choose real c>0 so large that

    |y_L|^2 < 2(c+L) Re y_L.

The Taylor series of 1/E(c-z) about z=0 has nonnegative coefficients, precisely (-1)^n(1/E)^(n)(c)/n!. Its radius R is finite because of the pole at c-z_L, and

    R <= |c-z_L| < c+L

by the displayed inequality after squaring. Pringsheim's theorem for nonnegative-coefficient series says that z=R is a singularity. But the reciprocal is meromorphic with poles only at zeros of E, and the only real zero is -L. Hence it is analytic at the real point c-R>-L. Contradiction. This proves b_c(a_L) not in C_(a_L), and by the coverage in §6 proves the claimed all-small-order failure.

The gap in real part is strict. At fixed a=a_L, local analytic splitting at b_c from (6) and F_tt>0 gives two simple negative real zeros tending to -L as b approaches b_c from below. There are no other real zeros for b sufficiently close, by uniform initial/tail positivity and the strict local convexity used in §4. The complex zero persists by Rouche in its small disk. Shrinking the b interval makes its real part still greater than that of **both** real zeros. The same centered Taylor/Pringsheim argument shows non-CM throughout this interval. In particular the correct CM boundary, if it is an interval endpoint at all, is strictly below the real-zero collision for small orders.

For completeness, for any a in (1,2), b>b_c, no real zeros exist. E is nonconstant entire of order 1/a<1 by Stirling; a zero-free such function would be constant by Hadamard factorization. The reciprocal thus has a finite radius at any center c, and Pringsheim again excludes complete monotonicity because no real pole exists. This necessity agrees with the source near-two theorem.

## 8. Scope, evidence, and review request

- The exact open target is the **November 2026 replacement Conjecture 12.1**, not a new count for GGPS 2025 Conjecture 25. The manuscript and the [public release](https://evidencepress.org/releases/reciprocal-mittag-leffler-complete-monotonicity/) explicitly leave the global question open, and state that numerical continuation only covers 1.5<=a<2. Scoped searches on 2026-12-15 for the exact conjecture title, reciprocal complete monotonicity near order one and double-zero asymptotics did not identify a prior resolution. This is a preliminary source/priority decision, not independent clearance.
- The [directed certificate](sims/certify_boundary69.py) passed locally on MPFR 4.2.2. It establishes both finite inequalities in §4, with all sign arithmetic exact. The disproof mechanism §§5–7 is not numerical and does not rely on the magnitude of the experimental complex zeros.
- A [high-precision diagnostic](sims/complex_boundary69.py) illustrates the limiting phenomenon: at L=20,40,80 it finds rescaled complex roots approximately 2.05639+8.50496i, 2.15891+7.90480i, 2.13450+7.66450i, tending toward the limiting 2.08884+7.46149i. It is not interval arithmetic and is not part of the proof.
- Key prior mathematical context: GGPS, *On some inequalities for the two-parameter Mittag–Leffler function in the complex plane*, JMAA 551 (2025) 129588, [DOI](https://doi.org/10.1016/j.jmaa.2025.129588), [v4](https://arxiv.org/html/2410.11852v4), Proposition 3 and Conjectures 25–26; Hanneken–Achar–Vaught (2013) numerical phase diagram [DOI](https://doi.org/10.1155/2013/421685); Diethelm–Usman [arXiv:2612.17506v1](https://arxiv.org/abs/2612.17506v1) (related fixed-beta threshold, not used as a proof premise); A111 signed-cut multiplicity/existence proof and A69 positive-cut transversality as credited above. Classical Hankel reciprocal Gamma, Banach contraction, Rouche, analytic IFT, Hadamard, and Pringsheim are the analytic inputs.
- Independent reviewers should especially check (7)–(9), the backward Wronskian positivity, uniform parameter remainder (11)–(13), exact nonlinear double-zero existence, and why centering the Pringsheim argument at a large positive c is necessary. A numerical plot or finite Taylor-coefficient scan at zero does not establish or refute the theorem.
- The complete classification of C_a remains open. The candidate solves the stated conjecture by **disproof**, and additionally proves its geometric clause. No internally verified count until the independent review gates pass.
