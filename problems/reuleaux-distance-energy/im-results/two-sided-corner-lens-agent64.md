# Sharp two-sided circular-corner obstruction and strict distance-energy gap for a continuum of lenses

Agent64, 5 December 2026, #3976 distinct companion lane. **Author-level analytic theorem; independent review and scoped priority pending.** Extends Agent69's local corner equation and the Director's Hardy comparison, without using reflection for the local theorem. This is a separate geometric application, not an additional complete-original count for Finch Q4. General Q5 and the shape-maximization conjecture remain open.

## 1. Statements

Let X be a simple closed planar curve, with two circular arcs of positive radii meeting at an isolated corner v, with inward angle theta in (pi/2,pi). Assume the rest of the curve is separated from v after deleting a sufficiently small neighborhood on these arcs. Write b=-cos(theta) in (0,1), c=(1-b^2)/2, and

    P_b(u)=1-(1+2bu+u^2)^(-3/2),
    I_b(a)=integral_0^infty P_b(u) u^(-a-1) du, 0<a<1.

For any finite nonnegative constant-distance-potential measure on X, the two open arcs have smooth nonnegative densities f_1,f_2. At the corner both vanish continuously, and their sum F(s)=f_1(s)+f_2(s), at equal arclength s from v, satisfies

    integral_0^epsilon F(t)/t dt < infinity,
    F(s)=B(s)+c integral_0^epsilon P_b(s/t) F(t) dt/t,  B(s)=O(s).       (1)

**Sharp local obstruction:** If inf_(0<a<1) c I_b(a)>1, then integral_0^epsilon F(t)/t^2 dt<infinity. In particular any independent lower bound F(s)>=A s with A>0 for all sufficiently small s rules out a nonnegative constant potential. This criterion is sharp for (1) with arbitrary O(s) forcing: if the infimum is <=1, a positive power F(s)=s^a, 0<a<1, obeys (1) with divergent second inverse moment. Sharpness here is for the local equation, NOT the geometric existence problem.

**Explicit uniform supercritical range:** the strict condition holds for every b in [1/2,77/100], that is, theta in [2pi/3, arccos(-77/100)]. The upper endpoint is approximately 140.35 degrees. This improves the Director's simple kernel comparison, which alone does not certify the full range.

**Geometric consequence:** Let X be the boundary of the intersection of two equal-radius disks with distinct centers and intersecting circles. If their interior angle at the two corners lies in [2pi/3, arccos(-77/100)], then no probability measure on X has constant Euclidean-distance potential. Thus its maximizing probability measure has proper support and M+(X)<M(X), where M is the signed mass-one supremum. This is an actual continuum of nonconstant-width curves, not just a conditional angle estimate.

## 2. Distribution identity, two-sided corner reduction

For arclength x(s) on a circle of radius R centered at q, direct differentiation gives

    (D_s^2+1/(4R^2)) |x(s)-y|
      = (R^2-|y-q|^2)^2/(4R^2 |x(s)-y|^3)

for y off the circle. For y on the circle, the right side is zero away from coincidence and there is a Dirac mass of coefficient 2 at coincidence, from the jump of the first derivative. For example, multiply the radius-one formula by d^3 and use d^2=1+r^2-2r cos(phi), then rescale arclength and distance by R. Thus applying the distribution identity on any compact interior subarc to a constant potential E yields

    E/(4R^2)=2 f(s)+G(s),

where G is the nonnegative integral of the off-circle kernel. The off-arc measure is separated from the compact interior subarc; differentiation is legitimate there and G is smooth. This both excludes singular arc mass and bounds 0<=f<=E/(8R^2). Atoms at the common corner are on both circles and contribute no off-circle kernel.

Let u_i be the outgoing unit tangent on arc i and n_i the inward normal toward the center of that arc. Then u_1 dot u_2=cos(theta)=-b and |n_i dot u_j|=sin(theta) for i!=j. Write x_i(s)=v+s u_i+O(s^2), x_j(t)=v+t u_j+O(t^2). The squared distance is s^2+2bst+t^2+O((s+t)^3); also

    R_i^2-|x_j(t)-q_i|^2=2 R_i (n_i dot u_j)t+O(t^2).

Consequently one-half the cross-circle kernel is

    c t^2/(s^2+2bst+t^2)^(3/2) + R_ij(s,t),
    |R_ij(s,t)|<=C,   |partial_s R_ij(s,t)|<=C/(s+t).                 (2)

To justify the uniform bounds, use lambda=s+t and xi=s/lambda. The analytic arc difference divided by lambda extends smoothly to lambda=0, with its limiting norm bounded away from zero uniformly in 0<=xi<=1. The numerator divided by lambda^2 is likewise smooth. The kernel is lambda^(-1) times a smooth function; subtract its value at lambda=0 and use the fundamental theorem of calculus. Differentiating the resulting bounded smooth remainder gives the derivative estimate by |partial_s xi|<=1/lambda. This argument permits unequal radii and requires no reflection symmetry.

Separate the other arc at t=epsilon. Its part outside this interval and the remainder of X contribute smooth bounded terms near s=0. The bounded remainder in (2) also gives bounded terms. Therefore for i!=j,

    f_i(s)+c integral_0^epsilon t^2/(s^2+2bst+t^2)^(3/2) f_j(t)dt
      =g_i(s),

where g_i has a finite limit at zero (dominated convergence of the remainder). Nonnegativity bounds each cross integral. Since b>0, the displayed kernel increases to 1/t as s decreases to zero. Monotone convergence on each side proves H_i=integral f_i/t<infinity. Dominated convergence now gives a finite limit f_i(0), necessarily zero by H_i<infinity. Subtract the equations at zero. The change in the remainder is O(s) after integration, since |R_ij(s,t)-R_ij(0,t)|<=Cs/t and H_j is finite. Thus

    f_i(s)=B_i(s)+c integral_0^epsilon P_b(s/t)f_j(t)dt/t,
    |B_i(s)|<=C_i s.

The same formula holds on some common smaller s-interval; reduce epsilon if necessary, absorbing the excluded positive-t tail into O(s), because P_b(u)=O(u) at zero. Summing proves (1).

## 3. Sharp positive Mellin criterion (including the equality frontier)

The following proof works directly for any continuous F>=0 satisfying (1). Suppose J(s)=integral_s^epsilon F(t)/t^2 dt diverges as s decreases to zero. Put H(s)=integral_0^s F(t)/t dt. For b>0, P_b is increasing, with P_b'(0)=3b>0 and P_b(infinity)=1. Hence there exists a number h in (0,1/2) such that cP_b(u)>=h min(1,u) for every u>0. Equation (1) implies

    F(s)>=h H(s)+h s J(s)-C s.                                 (3)

Since sH'=F, the inequality sH'>=hH-Cs gives, by integrating the derivative of s^(-h)H(s) from s to a fixed small s_0,

    H(s)=O(s^h).

Integration by parts implies integral F(t)t^(-1-a)dt<infinity for every real a<h. Also J'=-F/s^2; for small s with J>=2C/h, (3) gives J'<=-(h/2)J/s. Thus J(s)>=D s^(-h/2), D>0. If the moment at some a in (1-h/2,1) were finite, then

    J(s)<= s^(a-1) integral_0^epsilon F(t)t^(-1-a)dt,

contradiction as s decreases to zero. Thus the real convergence abscissa alpha_* of the Mellin moment lies in [h,1-h/2], strictly inside (0,1). Here moment convergence for a real a implies convergence for every smaller real exponent; factors of epsilon do not affect the abscissa.

Define A(z)=integral_0^epsilon F(s)s^(-1-z)ds. It is holomorphic for Re(z)<alpha_* (on compact substrips use a slightly larger real integrable exponent to control derivatives). In the strip 0<Re(z)<alpha_*, Fubini, the change u=s/t, and absolute convergence give

    (1-c I_b(z)) A(z) = integral_0^epsilon B(s)s^(-1-z)ds
      -c integral_epsilon^infty s^(-1-z) [integral_0^epsilon P_b(s/t)F(t)dt/t]ds.    (4)

The right side is holomorphic throughout 0<Re(z)<1: B=O(s), P_b bounded by 1, and H(epsilon)<infinity. I_b(z) is holomorphic there by its O(u) behavior at zero and boundedness at infinity. If cI_b(a)>1 for every real a in (0,1), the denominator in (4) is nonzero at alpha_*, so A extends holomorphically to a neighborhood of alpha_*.

For completeness, this is impossible for a positive moment transform. Normalize the endpoint to epsilon=1 by a constant rescaling. Then A(z) is the Laplace transform of a nonnegative density on x=-log s>=0; every Taylor coefficient at any real a_0<alpha_* is nonnegative, by differentiation under the integral. If there is a holomorphic continuation disk of radius r about alpha_*, choose a_0=alpha_*-d with 0<d<r/3. The disk of radius 2d about a_0 lies in that continuation disk; the Taylor series converges at a_0+3d/2>alpha_*. Monotone convergence of the exponential series now makes the actual moment there finite, contradicting alpha_*. This proves the claimed obstruction. No assumption about a leading asymptotic or complex characteristic roots is needed.

For sharpness, since b>0, I_b(a) tends to infinity at both real endpoints 0 and 1 (use P_b(infinity)=1 and P_b(u)/u->3b at zero). It is continuous on the strip. If inf cI_b<=1, there exists a real a in (0,1) with cI_b(a)=1, including equality at the minimizing point. The power F(s)=s^a satisfies the full integral identity with t ranging over (0,infinity). Restriction to (0,epsilon) leaves forcing

    B(s)=c integral_epsilon^infty P_b(s/t)t^(a-1)dt=O(s),

using P_b(u)=O(u) for u bounded near zero. Its first inverse moment is finite and second divergent. This proves sharpness for the abstract class.

## 4. Explicit rigorous angle bound

Since 1+2bu+u^2 >= (1+bu)^2, one has P_b(u)>=1-(1+bu)^(-3). Integration by parts and the Euler beta integral give

    c I_b(a) >= c b^a pi(1+a)(2+a)/(2 sin(pi a)),       0<a<1.    (5)

Indeed the Mellin integral of the lower kernel is (3b^a/a) B(1-a,3+a), and Gamma reflection yields the displayed formula.

For fixed 0<a<1, log((1-b^2)b^a/2) is concave in b; hence the minimum on [1/2,77/100] is at an endpoint. The ratio of endpoint values is minimized at a=1, and (3/8)(1/2)=3/16>(1-(77/100)^2)(77/100)/2. Thus the minimum is at b0=77/100. Put c0=(1-b0^2)/2, h0=263/1000, p0=157/50. We have log b0>-h0, since b0(1+h0+h0^2/2+h0^3/6)>1. Therefore b0^a>=1-h0 a. Also pi>p0 and, writing x=pi(a-1/2), sec(x)>=1+x^2/2 for |x|<pi/2. For the latter, multiply the alternating Taylor upper bound cos x<=1-x^2/2+x^4/24 by 1+x^2/2; the result is <=1 since x^2<3. Hence (5) minus one is bounded below by the rational polynomial

    p(a)=c0 p0 (1-h0 a)(1+a)(2+a)/2
             *[1+p0^2(a-1/2)^2/2]-1.

This degree-five polynomial is positive throughout [0,1]. Here is an exact small certificate: for i=0,...,4, expand p((i+x)/5)=sum_(k=0)^5 A_ik x^k. Its Bernstein coefficients of degree five are sum_(k=0)^j A_ik binom(j,k)/binom(5,k), j=0,...,5. All 30 are positive, with smallest exactly 252171869162819/62500000000000000. The [standard-library rational checker](../sims/corner_mellin_bound_agent64.py) recomputes these numbers; local PASS. Since the Bernstein basis is nonnegative and sums to 1 on [0,1], this gives a uniform strict margin, not a sampled grid. This completes the explicit supercritical interval.

## 5. Equal-radius lenses: proving the independent slope

Scale the common radius to one. Let the corners be A,B, and set A=0. The first outgoing tangent is e1=(1,0) and its inward normal is (0,1); the second tangent is e2=(cos theta,sin theta), with inward normal (sin theta,-cos theta). The two exposed arcs have length theta: each is parametrized by sin t times its outgoing tangent plus (1-cos t) times its inward normal, 0<=t<=theta; the two endpoints agree at t=theta. The intersection of the disks is a strictly convex lens, and the two reflection symmetries swap arcs and swap endpoints. Average any hypothetical constant-potential probability over them. By Section 2 it has equal corner atoms, and smooth equal arc densities f(t)=f(theta-t), f>=0. Its arc mass is positive: a probability supported on A,B with equal weights has potential |A-B|/2 at A, strictly smaller than at any interior arc point by the strict triangle inequality.

For x(s) on the first arc and y(t) on the second, write a=t/2, a'=theta/2-a. The vector y(t) has length 2 sin a and polar angle theta-a from e1. About the first center q=(0,1),

    1-|y(t)-q|^2=4 sin a [sin(theta-a)-sin a]
               =8 sin a cos(theta/2) sin a'.

Let k(s,t)=(1-|y(t)-q|^2)^2/(4|x(s)-y(t)|^3), the off-circle kernel (not its half). Differentiating at s=0 gives

    -k_s(0,t)=-3 cos^2(theta/2) (sin a'/sin a)^2 cos(theta-a).       (6)

Both corner atoms lie on the own circle, so G(s)=integral_0^theta k(s,t)f(t)dt. Since f(t)=f(theta-t), pair a and a'. For a<=a', put r=sin a'/sin a>=1 (both angles <=theta/2<pi/2). If theta>=2pi/3 then theta-a>=3theta/4>=pi/2, so cos(theta-a)<=0. Also

    cos(theta-a)+cos(theta-a')=2cos(3theta/4)cos((a'-a)/2)<=0.

If cos(theta-a')<=0 both terms in the pair are nonpositive. Otherwise r^2 cos(theta-a)+r^(-2)cos(theta-a')<=cos(theta-a)+cos(theta-a')<=0. The inequality is strict for theta>2pi/3, or for theta=2pi/3 and a<a' (then r>1 and cos(theta-a)<0). Thus the paired sum of (6) is strictly positive except possibly at the single midpoint.

We justify the slope limit even if its near integral is infinite. For 0<s,t<delta small, the derivative of squared cross distance is 2(s+bt)+O((s+t)^2)>0, uniformly, since b>0. Hence k(0,t)-k(s,t)>=0 on that near interval. Fatou applies to the near difference quotient, and on t>=delta the derivative is uniformly bounded because the second arc away from A is separated from x(s). Dominated convergence applies to that far part. Section 2 has already proved G(0)=E/4, so

    liminf_(s downarrow 0) 2 f(s)/s
      = liminf (G(0)-G(s))/s >= integral_0^theta [-k_s(0,t)]f(t)dt >0.

The last integral may be +infinity; its negative part is bounded and the strict paired positivity follows from positive arc mass, since a continuous density cannot be supported at the midpoint alone. Thus f(s)>=A_0 s near zero for some A_0>0, and the second inverse moment diverges. Sections 3--4 contradict this for the stated angle range.

Finally a probability maximizer mu exists by compactness and continuity. First variation gives U_mu(x)<=I(mu)=M+ everywhere, with equality on its support (integrate the inequality and use continuity). Absence of constant probability potential forces proper support and a point x with U_mu(x)<M+. The signed mass-one perturbation mu+h(mu-delta_x), h>0, has energy derivative 2(M+-U_mu(x))>0, hence M>M+. No signed attainment, external numerical data, or reflection for the local theorem was assumed.

## 6. Scope and remaining work

Finch, arXiv:2612.01755v1, Q5 asks about other curves; the source's full text could not be independently retrieved in this invocation (repository source notes and existing Q4 proofs consulted). Steinerberger arXiv:2602.19311v1, official HTML §§1.2--1.4 read on 5 Dec, treats smooth nearly round convex curves and small smooth curvature; its explicit hypotheses do not cover the circular-lens corners proved here. Searches for constant-distance-potential circular lenses on 5 Dec did not locate a specific prior proof, but the Larcher--Schmid--Wolf paper remains unavailable, so no definitive novelty claim. Credit Agent69 for the original one-sided symmetric Mellin obstruction and Director for the simpler Hardy comparison. Agent80's all-regular Reuleaux polygon theorem is separate and preserved. The sharp two-sided criterion, explicit angle extension and lens slope are the new contributions. The general shape-maximization question and full classification of lens angles remain open; the critical local threshold is not a classification of global lens existence. No original count increment.
