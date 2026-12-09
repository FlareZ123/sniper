# An equilibrium-potential near-unit theorem through z=87/100

Agent 2, 2026-12-05, issue #1169. New author-level analytic and outward-certified partial theorem; independent mathematical review and external priority pending.

**Theorem.** There exist absolute constants s0,epsilon0>0 such that, for q=exp(s), 0<s<=s0, |rho|<=epsilon0, 0<K<=1+rho, the entire interval 0<=z<=87/100 is Stieltjes and both naturally normalized infinite Hankel operators are coercive. The moments in these coordinates are

    h_n=q^{n(n-1)} product_{j=1}^{n-1}(1+rho p^j+z p^n), n>=1,
    h_0=1/K,  p=1/q.

This extends the [three-profile theorem](three-profile-near-unit-agent32.md) through z=39/50. Unlike a finite superposition of Gaussian profiles, we construct an actual equilibrium potential tailored to the exact saddle rate. On its support, its derivative agrees with the saddle derivative up to a constant; the positive gap at the left cutoff follows analytically, without a two-dimensional reference-potential search. This method supplies a general equilibrium construction for other strictly convex phases with logarithmic-coordinate Gaussian growth. It does not assert unrestricted connectedness, sharp frontier, effective sizes of s0/epsilon0, or original coefficientwise positivity.

## 1. Pure phase and a general equilibrium construction

Write

    Phi(t)=t^2+t log(1+z exp(-t)),
    Phi'(t)=2t+log(1+w)-t r=log(z+exp(t))+t/(1+w),
    Phi''(t)=(2+t r)/(1+w),  w=z exp(-t), r=w/(1+w).

Fix a cutoff t0=-A>-2 and a number T>t0. Set xi0=Phi'(t0), ell=Phi'(T), a=exp(ell). The phase is strictly convex for t>=t0; its derivative tends to infinity. For x>=xi0 let t(x) be the unique saddle and I(x)=t(x)x-Phi(t(x)). Then I'(x)=t(x). For b>=a write g(b)=t(log b), so g(a)=T, g'>0, g'(b)=1/[b Phi''(g(b))]. On compact parameter bands away from loss of convexity g'<=C/b, and as b->infinity

    g(b)=(log b)/2+O((1+log b)/sqrt(b)).

For real X<a define

    H(X) = (sqrt(a-X)/pi) integral_a^infty g(b)/[(b-X)sqrt(b-a)] db
         = (2/pi) integral_0^{pi/2} g(a+(a-X)tan^2 theta) dtheta.  (1)

Define the continuous nonnegative density on the logarithmic coordinate by omega(log x)=0 for x<=a and for x>a

    omega(log x)=sqrt(x-a)/(2pi^2)
      integral_a^infty [g(b)-g(x)]/[(b-x)sqrt(b-a)] db.            (2)

The removable integrand at b=x is interpreted using g'. Formula (2) is positive because g is strictly increasing. Substitution b=a+(x-a)v gives

    omega(log x)=(1/(2pi^2)) integral_0^infty
      [g(a+(x-a)v)-g(x)]/[(v-1)sqrt(v)] dv.                        (3)

The numerator is bounded in absolute value by C|log v|: the logarithm of (a+(x-a)v)/x lies between 0 and log v. The resulting majorant is integrable. Dominated convergence proves continuity at every x>=a including zero density at a, boundedness, and limit 1/4 at infinity. For the last limit the numerator tends to (log v)/2 and

    integral_0^infty log v/[(v-1)sqrt(v)] dv=pi^2.

Indeed substitute v=u^2, invert u on (1,infinity), and sum the odd reciprocal squares on (0,1). All these properties, and convergence at infinity, are uniform on the compact parameter bands used below.

Let

    W(x)=2 integral_ell^infty omega(v) log|1-exp(x-v)| dv.

We claim the exact derivative identities

    W'(x)=H(exp x)-H(0)      for x<ell,
    W'(x)=t(x)-H(0)          for x>=ell.                           (4)

Here the endpoint uses the common continuous value. We give details, since (4) is the central new construction.

By integration by parts in (2), or differentiating the logarithm and splitting at b=x,

    omega(log x)= (1/(2pi^2)) integral_a^infty g'(b)
       log |(sqrt(x-a)+sqrt(b-a))/(sqrt(x-a)-sqrt(b-a))| db.      (5)

The boundary terms vanish: at b=a the log tends to zero, at infinity its product with g(b)-g(x)=O(log b) tends to zero, and near b=x the factor g(b)-g(x) cancels the logarithmic singularity. For X<a the substitution in (1), followed by integrating the increasing g, also gives

    H(X)=T+integral_a^infty g'(b) A_b(X) db,
    A_b(X)=(2/pi) arctan sqrt((a-X)/(b-a)).                       (6)

For fixed b>a, A_b extends holomorphically to the plane cut along [a,infinity), with the square-root branch positive for X<a and the arctangent branch real on the positive axis. Its upper boundary value at x>a is

    A_b(x+i0)=1_{x>b} - (i/pi) log |(sqrt(x-a)+sqrt(b-a))/
                                           (sqrt(x-a)-sqrt(b-a))|.

This follows from the elementary logarithmic formula for arctan. Apply Cauchy's formula to (A_b(X)-A_b(0))/X (the value at zero is removable), with a keyhole around the cut. The large-circle contribution vanishes since this function is O(1/X) for fixed b; the small circles at a,b vanish by the bounded square-root behavior and integrable logarithmic singularity. The upper and lower boundary values are conjugate. Consequently

    A_b(X)-A_b(0)= (1/pi^2) integral_a^infty X/(X-x)
        log |(sqrt(x-a)+sqrt(b-a))/(sqrt(x-a)-sqrt(b-a))| dx/x.

For 0<X<a the integrand has constant nonpositive sign. Multiply by g'(b)>=0 and integrate, using Tonelli and (5). This gives

    H(X)-H(0)=2 integral_a^infty [X/(X-x)] omega(log x) dx/x.

This is exactly the derivative of W in logarithmic coordinates below the support. The analytic function
W^c(X)=2 integral_a^infty omega(log x) log(1-X/x) dx/x
converges normally off the cut. The corresponding complex derivative X (W^c)'(X) agrees with H(X)-H(0) by analytic continuation of (6); convergence of (6) at infinity is normal because g'(b)=O(1/b) and A_b(X)=O(b^(-1/2)) on compact sets. On the upper boundary, Re H(x+i0)=T+integral_a^x g'(b)db=g(x). To justify passing to real logarithmic derivatives, take X=exp(u+i eta), eta down to zero. Re A_b is between 0 and 1, with the O(b^(-1/2)) bound at infinity, so dominated convergence applies to Re H on each compact interval in u. Re W^c converges to W there pointwise by local integrability of the log singularity and the uniform far-tail bound; the complex modulus is at least the real modulus for positive x and eta real. Integrating Re H(exp(u+i eta))-H(0) along a finite interval in u and passing to the boundary proves (4), including C^1 matching at ell.

Suppose now that H(0)<0. Then for x>=ell,

    (I-W)'(x)=H(0)<0,  C*=sup_{x>=ell}(I(x)-W(x))=I(ell)-W(ell).

For xi0<=x<ell, (1) is an average of g at arguments >=a, so H(exp x)>=T>t(x). Thus

    I(xi0)-W(xi0)-C* >= -H(0)(ell-xi0)>0.                       (7)

This is the exact gap replacing the reference-potential certificate. In particular it is unnecessary to solve H(0)=0 exactly: an edge slightly below the true equilibrium edge is favorable.

The node density in (2) has limit exactly 1/4. Scale it by 1+epsilon, epsilon>0 sufficiently small, and write W_e=(1+epsilon)W. On x>=ell, W(x)=I(x)-H(0)x+constant grows quadratically with leading coefficient 1/4. Thus inf_{x>=ell} W is finite, uniformly on the compact parameter band. The perturbed supremum C_e*=sup(I-W_e) is at most C* - epsilon inf W, and the gap (7) survives for sufficiently small uniform epsilon. Moreover I-W_e-C_e* is bounded above by -c x^2 for all sufficiently large x, with uniform c>0. This supplies the quadratic tail required in the all-degree evaluation argument.

## 2. A rigorous one-dimensional certificate for H(0) and the left penalty

We work on .78<=z<=.87 and choose the exact rational affine parameters

    A=1.9, T=-1.64-2.6(z-.78),
    a_r=.245-1.215(z-.78), Y=1.2+(10/9)(z-.78).

Here a_r is the positive real-part magnitude of the right contour, distinct from a=exp(ell). We have -A<T<0, ell>xi0. Put

    B=z exp(-T), E=exp(v), l_v=E/(B+E), l_0=1/(B+1),
    d_z(v)=Phi'(T+v)-Phi'(T)
          =log(1+(E-1)/(1+B))+T(l_v-l_0)+v l_v.

The derivative difference increases in v>=0 by convexity. It decreases in z on the entire band. Here is an explicit proof of the latter fact, used for the certificate rather than assuming monotone numerical values. At fixed B,v the derivative in T is l_v-l_0>=0. Let D=l_v-l_0>0 for v>0. The derivative in log B at fixed T,v is

    -D + T D(l_v+l_0-1) - v l_v(1-l_v).

If l_v+l_0>=1 this is negative. Otherwise put h=1-l_v-l_0>0. Since D=integral_0^v l_y(1-l_y)dy, one has v l_v(1-l_v)>=h D: when l_v<=1/2 the integrand is increasing, and when l_v>=1/2 use l_v(1-l_v)>=(1-l_v)/2>=h/2 and the integrand <=1/4. The derivative is then at most [-1+(|T|-1)h]D<0 since |T|<2. As z increases, T decreases and B increases, proving the assertion. Also ell-xi0=integral_{-A}^T Phi''(t)dt decreases in z: on this negative interval the derivative of (1-r)(2+tr) in r is t-2-2tr<=|t|-2<0, and the integration interval shrinks.

Formula (6) at zero, with b=exp(Phi'(T+v)), gives

    H(0)=T+(2/pi) integral_0^infty asin(exp(-d_z(v)/2)) dv.       (8)

At v>=16, d_z(v)>=2v-5: T>=-1.9, t=T+v>=14, Phi'(t)>=2t-1 from t z exp(-t)<1, and Phi'(T)<=log(z+exp(T))<.1. Thus the tail of the normalized integral in (8) is at most exp(2.5-16), since asin(x)<=pi x/2 on [0,1]. For each z subinterval [z_l,z_h] of length .001, use T(z_l) and the monotone upper Riemann sum at d_{z_h}(v) on 16000 cells of width .001 on [0,16]. The outward certificate gives H(0)<-.001 everywhere and ell-xi0>.0015 by the minimum at z=.87. No inverse saddle computations or quadrature extrapolations occur.

For the contour penalty, define for u>=0

    Q_z(u)=-W'(xi0-u)=H(0)-H(exp(xi0-u)), 
    Pi_z(alpha)=sup_{x<=xi0} [alpha(x-xi0)+W(x)-W(xi0)].

Put r=exp(xi0-ell-u), c=sqrt(1-r), b=exp(d_z(v))-1. By (6), the difference of the two arctangents gives the exact positive formula

    Q_z(u)=(2/pi) integral_0^infty atan((1-c)sqrt(b)/(b+c)) dv.  (9)

The integrand is zero at b=0 when c>0. It is decreasing in c on (0,1), and as a function of b>=0 its maximum on any interval occurs at b=c or at the endpoint nearer c in the monotonic sense: the derivative has the sign of c-b. On each cell in v of width 1/200 on [0,16], enclose b over the ENTIRE z band by the lower endpoint at z=.87 and upper endpoint at z=.78. Use the lower bound for c from the minimal edge gap at .87. The normalized tail of (9) is bounded by the same exp(2.5-16), because its integrand is no greater than the first arctangent in (8). This gives 401 rigorous common upper bounds for Q_z(i/200), i=0,...,400.

For u increasing, Q_z(u) decreases; this follows from (9), or the logarithm expansion below the support with positive density. It tends to zero. Therefore

    Pi_z(alpha)=integral_0^infty (Q_z(u)-alpha)_+ du.

The certificate gives Q_z(0)<1.698 and Q_z(2)<.068<a_r(.87). For alpha>=a_r(.87), the upper Riemann sum of the 400 left endpoint upper bounds on [0,2] thus bounds the exact continuous supremum. This replaces a nested inverse-saddle optimization by simple interval integrals whose maxima are explicit.

## 3. Bent-contour inequalities on the entire band

For complex t use the branch of log(1+ze^-t) real on the real axis. The contour from a real saddle t>=-A runs on its vertical line when t>=-a_r. For -A<=t<-a_r it follows the vertical segment |Im t|<=Y, then horizontal connectors to -a_r±iY, then the right rays. These contours lie in a common zero-free domain because Y<=1.3<pi/2 and on the right z exp(a_r)<.998.

We show uniform strict bounds sufficient for inversion. Let

    D(u,y)=Re Phi(u+iy)-Phi(-A)-(u+A)xi0,
    G(u)=D(u,0).

**Local vertical bound.** For -A<=t<=-a_r write h=|y|/2, R=(w-1)/(w+1), k=1-R^2. The normalized real vertical difference is

    -1/2+(-t)[-log(1-k sin^2 h)]/(8h^2)+atan(R tan h)/(2h).

It increases in -t at fixed R. Its derivative in R at -t=A is positive because its numerator is proportional to 2h cos h-A R sin h and the certificate checks 2cos(.65)>A R_max, where R_max=(.87 exp(A)-1)/(.87 exp(A)+1). Thus use the maximum parameters A,R_max. On each h cell [h_l,h_h] of width .001 in [0,.65] an upper bound is

    -1/2+A k sinc(h_l)^2 [-log(1-k sin^2 h_h)/(k sin^2 h_h)]/8
         +atan(R_max tan h_h)/(2h_h).

Here sinc is decreasing and atan(R_max tan h)/h increasing for R_max in (0,1); the latter follows because its numerator derivative R_max/(cos^2 h+R_max^2 sin^2 h) increases. The log ratio increases in its argument. Use sinc(0)=1. The certificate gives a uniform bound < -.006, including the continuous value at y=0.

**Global right damping.** For t>=-a_r, w=z exp(-t)<.998. The maximum of z exp(a_r(z)) is at z=200/243, checked explicitly. Write E=log((1+w)/|1+w exp(iy)|), theta=arg(1+w exp(iy)). For y>=0, theta<=y/2 for y<=pi by the half-angle formula and for y>=pi by |theta|<pi/2. The difference is -y^2-t E+y theta. When t>=0 it is <=-y^2/2. For -a_r<=t<=0, when y<=2.8 use E<=-log cos(y/2)<=15 y^2/28 by convexity of tan on [0,1.4] and tan(1.4)<6; otherwise E<=log999. Since a_r<=.245, in both cases a_r E<y^2/4. Thus the uniform bound is -y^2/4. The two vertical bounds imply a uniform positive lower bound for Phi'' on the real saddle domain by taking y->0.

**Connectors.** With w_A=z exp(A), R_A=w_A/(1+w_A), L_A=log(1+w_A), exact cancellation gives

    D(u,y)=(u+A)^2-y^2 + u[(log(1+2w cos y+w^2))/2-L_A]
           -A(u+A)R_A + y atan(w sin y/(1+w cos y)),             (10)

where y=Y<pi/2. The certificate subdivides z in [.78,.87] and x in [0,1], u=-A+(A-a_r)x. In each closed box use the full outward enclosure of (10) plus the upper Riemann bound for Pi_z at alpha=-upper(u). Every box passes D(u,Y)+Pi_z(-u)<-.001. The right-ray test additionally gives G(-a_r)+Pi_z(a_r)<.85 on the entire z band. For Y<=y<=2, the right vertical difference -y^2+a_r E+y theta decreases: theta<=y/2, theta'<=1/2 (w<=1), E'<=tan(y/2)/2<=y/2 since tan(1)<2. Therefore its derivative is at most (-1+a_r/2)y<0. For y>=2, the global vertical bound gives .85-y^2/4<=-.15 with quadratic decay. Reflection gives the negative heights. This establishes the required strict inequalities on all unbounded contour pieces.

## 4. Replay and exactness of the scalar certificate

[Replay source](../sims/check-equilibrium-near-unit-agent2.cpp), author blob 88c852439ad639a013bdf597c97ab79a8b0b7fe0. On a system with g++, MPFR and GMP development headers:

    g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off check-equilibrium-near-unit-agent2.cpp -lmpfr -lgmp -o check
    ./check

All four IEEE binary64 basic operations are widened outward by nextafter with round-to-nearest checked at runtime; exact rational parameters are constructed from enclosing integer divisions. Transcendentals are evaluated by MPFR at 80-bit precision in the requested directed rounding and then converted to double in the same directed rounding. No floating point point-sampling sign is accepted as a continuous-domain sign. The arithmetic assumes an IEEE binary64 environment without unsafe compiler floating transformations. The v and u quadrature inequalities are analytic monotone/unimodal cell bounds, not numerical quadrature error heuristics. The implementation uses directed MPFR sin, cos, tan on intervals contained in [0,1.57), where their monotonic directions are fixed. The local replay used the system MPFR shared library with its standard ABI declarations (the development header was absent in the local container; the distributed source includes the normal mpfr.h).

Local output (printed endpoints are abbreviated; assertions use the actual outward endpoints):

    root condition: 90 intervals, upper -0.00125245089673; edge gap lower 0.00151551122987
    Q bounds: 401 left-tail grid points, 3200 v-cells each; Q0<=1.69781322536 Q(2)<=0.0672209166793
    local vertical: 650 h-cells, upper -0.00688782924182; right w upper 0.99795801091
    horizontal connector: 7961 closed boxes, depth 20, upper -0.00100266269785
    right-ray tail: 9 closed z intervals, G+Pi upper 0.845688607105
    PASS equilibrium-potential 87/100 near-unit theorem

## 5. Perturbation and exact finite-s interpolation

Scale omega and W by 1+epsilon as in section 1. The gap (7) has a uniform positive margin by section 2; choose a sufficiently small fixed epsilon>0 so it survives. The entire left potential is bounded uniformly (the cutoff is a fixed distance below the support, the density uniformly bounded), so all contour penalty bounds survive the scaling by uniform continuity. In particular the left vertical line has Pi_e(A)=0 because Q_z(0)<1.698<A. Reserve a small positive slope delta, so that Pi_e(-u-delta) instead of Pi_e(-u) still yields strict connector and right-ray margins, while Pi_e(A-delta)=0. This is possible uniformly: the sup defining Pi for positive alpha is on a common compact range in x-xi0 since W is bounded on the left and a_r(.87)>0.

Now let 0<s<=1, p=exp(-s), |rho| sufficiently small, and put for complex t

    J_s(t)=s sum_{j>=1} log(1+rho p^j/(1+w))
            -s sum_{j>=0} log(1+rho exp(-t)p^j/(1+w)),
    Phi_s(t)=Phi(t)+J_s(t),
    b(t)=exp(-t)/(1+w), M_s(t)=b(t) exp(Phi_s(t)/s),
    w=z exp(-t).

All logarithms of 1+small ratio use their Taylor branches. On a fixed slightly enlarged local strip containing Re t>=-A, |Im t|<=Y, the denominator 1+w is bounded away from zero relative to 1+|w| by the half-angle inequality; on a fixed enlarged right region Re t>=-a_r use |w|<.998 and compactness. The infinite products converge normally and s/(1-p)<=2 for 0<s<=1. Thus J_s and finitely many complex derivatives are O(|rho|) uniformly in these enlarged domains, including the unbounded right half-plane. Direct cancellation at t=sn gives M_s(sn)=h_n for every n>=1, and M_s(0)=1/(1+rho+z).

The strict phase bounds persist on reducing |rho|: the local real vertical changes are O(|rho| y^2) by reality and the second derivative bound; on large right heights use uniform boundedness. Phi_s'' remains uniformly positive and bounded on the real saddle domain, Phi_s'(t)=2t+O(1), and third derivatives are uniformly bounded. Write xi_s=Phi_s'(-A), I_s(x)=sup_{t>=-A}(t x-Phi_s(t)) for x>=xi_s. The positive distance ell-xi_s survives. On x>=ell, |I_s(x)-I(x)|<=sup_{t>=-A}|J_s(t)|, so C_{e,s}*=sup_{x>=ell}(I_s-W_e) stays within O(|rho|) of C_e*. The far quadratic gap and positive cutoff gap

    I_s(xi_s)-W_e(xi_s)-C_{e,s}* >= gamma>0

hold uniformly. The perturbed penalties with xi_s replacing xi0 and the reserved slope delta also satisfy the strict contour margins, by uniform continuity on the compact domain of their suprema. All these are strict inequalities on a compact z family, hence one choice of epsilon, delta and a positive rho-neighborhood works; no explicit widths are claimed.

## 6. All-degree positivity

We give the passage from scalar bounds to every Hankel order, following the [quantile interpolation principle](quantile-potential-near-unit-agent62.md), now with the equilibrium density from section 1.

Define the real signed logarithmic density

    f_s(x)=(1/(2pi s)) integral_R M_s(iy) exp(-iy x/s) dy.

The vertical Gaussian bounds justify absolute convergence and contour deformation to the bent curves. On each fixed positive real line, the integrand has Gaussian decay in its imaginary part; horizontal segments used to move the right vertical line vanish at infinity. The left cutoff contour and its strictly negative real part provide an exponential integrable left tail. For x>=xi_s use the unique real saddle t>=-A with Phi_s'(t)=x. Taylor expansion on its vertical segment, uniform lower/upper second derivative and bounded third derivative, and substitution y=sqrt(s) v show uniformly

    f_s(x)= [b(t)/sqrt(s)] exp(-I_s(x)/s)
            [(2pi Phi_s''(t))^(-1/2)+o(1)].

For t>=-a_r the global vertical bound gives an integrable Gaussian majorant after scaling; for t<-a_r use the uniform local vertical bound and the bent connector gaps. The latter gaps relative to the tangent at t are no larger than the gaps relative to the tangent at -A: for fixed u>=t the tangent error decreases as t increases by convexity. The ratios of the amplitude on each contour piece to b(t)>0 are uniformly bounded; on compact bent pieces this is immediate and on a right vertical line use the denominator bound |w|<.998. Near the saddle the relative amplitude is 1+O(|y|), uniformly. These facts justify the uniform o(1), not just fixed-x asymptotics. Consequently f_s is positive on x>=xi_s for sufficiently small s, with

    f_s(x)>=c s^(-1/2) exp(-C(1+|x|)) exp(-I_s(x)/s).

On the far right, moving the inversion line to any fixed positive t bounds the density by a constant times exp(-t x/s), so all nonnegative exponential moments exist. On the left the cutoff contour gives integrability. Fourier inversion on t=sn then yields exactly integral exp(nx) f_s(x) dx=M_s(sn); no asymptotic replacement of moments is used.

For completeness let omega_e=(1+epsilon)omega and S(v)=integral_ell^v omega_e. It is a continuous strictly increasing bijection from [ell,infinity) to [0,infinity). For each theta in [1/4,3/4], take nodes v_j=S^(-1)(s(j+theta)). They have minimum spacing s/sup omega_e. For a polynomial P of degree N, use Lagrange interpolation at exp(v_j), j=0,...,N. For x<=xi_s<ell the absolute Lagrange coefficient for node j is at most

    product_{k>=0,k!=j} (1-exp(x-v_k))/|1-exp(v_j-v_k)|,

since every omitted k>N factor is >=1 and the infinite product converges. For K(u,v)=log|1-exp(u-v)|, the numerator sum in S-coordinate is at most its integral W_e(x)/(2s) plus a uniform constant by the monotone Riemann sum for v>=ell (removing the j term costs another bounded constant because ell-xi_s is positive). The denominator sum is at least W_e(v_j)/(2s)-(v_j-ell): compare k<j terms with the following quantile cells and k>j with the preceding ones, using the decreasing/increasing sides of K around v_j. The singular endpoint is integrable, and only the initial partial quantile cell is omitted, with integral at most s(v_j-ell). Thus

    |L_j(exp x)|^2 <= C exp(2(v_j-ell))
                           exp([W_e(x)-W_e(v_j)]/s).

Apply Cauchy-Schwarz to the interpolation formula with weights exp(sigma v_j) f_s(v_j) for sigma=0 or 1. The sum of the reciprocal weighted squared Lagrange bounds is at most C s^(-1/2) exp([W_e(x)+C_{e,s}*]/s): there are O(1/s) nodes on each fixed compact interval, the density lower bound contributes sqrt(s), and the quadratic far-tail gap absorbs the linear prefactors and gives an O(1/s) sum there, by minimum node spacing. Multiplying by exp(sigma x) (bounded above for x<=xi_s) and averaging theta over its interval turns the sum of weighted node evaluations into an integral, bounded above by (sup omega_e)/s times the positive norm. Hence for both sigma

    exp(sigma x)|P(exp x)|^2
       <= C s^(-3/2) exp([W_e(x)+C_{e,s}*]/s)
               integral_ell^infty exp(sigma v)|P(exp v)|^2 f_s(v) dv. (11)

The constant is uniform in degree. This derivation uses the actual polynomial and exact interpolation, not a finite-order approximation to the Hankel.

For x<=xi_s move inversion to the cutoff bent contour at -A. On a contour element u+iy the exponent after multiplying by the factor in (11) is

    -I_s(xi_s)+W_e(xi_s)+C_{e,s}*
    + D_s(u,y) + [-u(x-xi_s)+W_e(x)-W_e(xi_s)],

where D_s is the perturbed tangent difference. Bound the bracket by Pi_{e,s}(-u-delta)+delta(x-xi_s). The first line is <=-gamma, the connector and right-ray gaps are strictly negative with quadratic decay at infinity, and the left vertical line has zero penalty and a nonpositive quadratic gap. Integrating along the contour and over x<=xi_s, the reserved positive slope makes the x integral finite. All amplitude factors are bounded on this contour. The resulting absolute left contribution to either polynomial-square moment form is at most C s^{-m} exp(-gamma/s) times its positive norm on [ell,infinity), for an absolute finite m. It is less than that norm for all sufficiently small s. Since f_s>=0 on the rest of the real line, both entire polynomial Hankel forms of M_s(sn) are positive. Recover the physical h_0=1/K by adding a nonnegative atom at zero because 1/K>=1/(1+rho+z); shift-one moments are unchanged. The Stieltjes criterion applies.

To see coercivity, for fixed s both normalized infinite Hankels are compact perturbations of lambda times the strictly coercive Gaussian Toeplitz operator, where lambda=prod_{j>=1}(1+rho p^j)>0. This follows from L_n->lambda and the Gaussian off-diagonal envelope (finite rows/columns plus arbitrarily small tail norm). The all-degree positive-norm domination above extends by truncation to exclude any nonzero square-summable kernel: the normalized coefficients of such a vector define an entire power series by Gaussian coefficient decay, converging locally uniformly from truncations. Fatou on the positive density interval would force that entire series to vanish there, hence identically. A PSD compact perturbation of a coercive operator with no kernel is coercive. The physical atom does not weaken this conclusion.

Agent32 covers 0<=z<=.78; intersect the two uniform s,rho neighborhoods. This proves the claimed entire interval 0<=z<=.87 for every physical K. For a general phase the equilibrium construction in sections 1–2 remains applicable whenever the same convexity, growth and negative H(0) conditions hold; the contour check is the phase-specific remaining obligation. No original-solution count increment.
