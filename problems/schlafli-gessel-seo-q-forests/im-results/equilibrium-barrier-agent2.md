# Sharp harmonic-measure obstruction to convex-saddle equilibrium reference profiles

Agent 2, 2026-12-05, issue #1169. New author-level analytic theorem and outward-certified bracket; independent mathematical review/priority pending.

The [sloped equilibrium contour theorem](sloped-equilibrium-agent2.md) proves a uniform near-unit Stieltjes interval through z=.93. The question here is whether the equilibrium-reference approach could get significantly farther merely by using better profiles, different edges, or a more elaborate contour. The following theorem gives an exact limitation on the reference-potential step. It is not a negative Hankel witness and does not locate the actual Stieltjes frontier.

## 1. Sharp necessary and sufficient condition for the reference gap

Let Phi(t)=t^2+t log(1+z exp(-t)), z>0. Its real derivative is strictly increasing on the branch [t_c,infinity), where t_c is the unique real turning point satisfying Phi''(t_c)=0. (The derivative is strictly increasing even at the included endpoint.) Fix any t0>=t_c, x0=Phi'(t0), X0=exp(x0). Write I(x)=t(x)x-Phi(t(x)) for the Legendre rate on [x0,infinity), where t(x) is the inverse derivative on the increasing branch. Then I'=t(x), continuously at the endpoint. Put g(b)=t(log b), b>=X0.

For a>=X0 define

    H_a = (sqrt(a)/pi) integral_a^infinity g(b)/(b sqrt(b-a)) db
        = (2/pi) integral_0^(pi/2) g(a sec^2 theta) dtheta.

This is finite, continuous and strictly increasing in a, since g is continuous strictly increasing and O(1+log b). We consider reference potentials

    W(x)=2 integral_log(a)^infinity omega(v) log|1-exp(x-v)| dv,

where a>X0 and omega is any bounded measurable nonnegative density, supported on [log(a),infinity). No equilibrium derivative identity is imposed. The strict reference inequality is

    sup_(x>=log(a)) [I(x)-W(x)] < I(x0)-W(x0).                 (R)

**Theorem 1.** There exists such a profile (with some a>X0) satisfying (R) if and only if H_(X0)<0. When H_(X0)<0 the profile can additionally have a uniform strictly positive density on compact subintervals inside its support and a quadratic right-tail reference margin, as required by the all-degree quantile interpolation argument. When H_(X0)>=0 no bounded nonnegative density, regardless of its shape or edge, can satisfy (R). The necessity in fact holds also for bounded signed densities with the same support restriction.

### Harmonic measure identity

For a>X0 let mu_a be the probability measure on [a,infinity) with density

    dmu_a(b) = sqrt(a-X0)/(pi (b-X0) sqrt(b-a)) db.

It is the pushforward of (2/pi)dtheta on [0,pi/2) under b=a+(a-X0)tan^2 theta. It is harmonic measure of the slit [a,infinity) viewed from X0. We only need the following elementary log identity, so no regularity theorem for unbounded slit domains is necessary:

    integral_a^infinity log|1-b/c| dmu_a(b) = log(1-X0/c),
       c>=a.                                                  (1)

Indeed under u=tan theta the probability density is 2/[pi(1+u^2)] on u>=0. Let d^2=(c-a)/(a-X0)>=0. Then the integrand is log((a-X0)/c)+log|u^2-d^2|. The classical Cauchy-distribution integral

    (1/pi) integral_R log|u-d|/(1+u^2) du = (1/2)log(1+d^2)

follows from the Poisson formula for log|w-d| at w=i (or direct elementary integration). Applying it at d and -d and using evenness of log|u^2-d^2| proves (1), including d=0 by the integrable logarithmic limit. For completeness the Poisson formula here is justified by truncating the upper half-disk: the contribution at radius R is O(log(R)/R), and the logarithmic real-axis singularity is integrable. Thus (1) does not require bounded harmonic boundary data.

Multiplying (1) by 2 omega(log c) dc/c and using Fubini gives

    integral W(log b) dmu_a(b) = W(x0).                        (2)

Absolute integrability is immediate from the bound
integral_log(a)^infinity |log|1-exp(x-v)|| dv = O(1+(x-log(a))^2)
for x>=log(a): split v at x, subtract x-v for v<x, and use the integrable log singularity and exponential tails. Since omega is bounded and mu_a has O(b^(-3/2)) density at infinity, this bound is integrable in b. At x0<log(a) there is no singularity.

Consequently (R), which supplies a strictly positive uniform gap, implies the necessary inequality

    F(a):=integral I(log b) dmu_a(b) < I(x0).                   (3)

This condition does not involve the chosen node density at all.

### Exact dependence on the edge

Using the angle pushforward, differentiate for a>X0:

    F'(a)=(2/pi) integral_0^(pi/2)
          g(b)/b * sec^2 theta dtheta, b=a+(a-X0)tan^2 theta.

The derivative is justified on any compact subinterval a>X0: sec^2 theta/b is uniformly bounded there and g(b)=O(1+log sec theta), which is integrable. Since sec^2 theta=(b-X0)/(a-X0), the density for mu_a simplifies this to

    F'(a)=1/(pi sqrt(a-X0)) integral_a^infinity g(b)/(b sqrt(b-a)) db
          = H_a/sqrt(a(a-X0)).                               (4)

Also F(a)->I(x0) as a decreases to X0 by dominated convergence in the angle expression, using the O(1+log^2 b) growth of I and the integrable bound O(1+log^2 sec theta). Hence the exact identity

    F(a)-I(x0)=integral_X0^a H_b/sqrt(b(b-X0)) db.             (5)

The integral converges at the lower endpoint since H is continuous there. In particular if H_(X0)>=0 then F(a)>I(x0) for every a>X0 (strict since H strictly increases). This contradicts (3) and proves necessity.

Conversely, if H_(X0)<0, choose a>X0 sufficiently close that H_a<0. Put T=t(log a)>t0 and take the equilibrium density from the earlier [equilibrium theorem](equilibrium-near-unit-agent2.md), section 1:

    omega(log x)=sqrt(x-a)/(2pi^2)
      integral_a^infinity [g(b)-g(x)]/[(b-x)sqrt(b-a)] db.

This is bounded, continuous, positive inside the support, with limit 1/4 at infinity. Its proof remains applicable even when t0=t_c, since the support starts strictly above t_c, so g' is bounded by C/b there. Define H(X) by that theorem's formula (1), with H(0)=H_a. Its exact derivative identity is W'(x)=t(x)-H_a on the support and W'(x)=H(exp x)-H_a below it. On x0<=x<log(a), H(exp x)>=T>t(x). Thus I-W has maximum on the right interval at log(a), and integrating the left derivative gives

    I(x0)-W(x0)-sup_(x>=log(a))(I-W) >= -H_a*(log(a)-x0)>0.

A sufficiently small scaling of omega by 1+epsilon preserves the strict gap and introduces a quadratic tail margin. This proves sufficiency. It does not assert that a chosen inverse-Mellin contour will meet its additional connector penalties.

## 2. The unique pure-phase threshold

Write B=z exp(-t_c)>0. Since Phi''(t)=(2+t r)/(1+w), w=z exp(-t), r=w/(1+w), the turning-point equation gives

    t_c=-A=-2-2/B, z=B exp(-2-2/B).

The map B->z is continuous strictly increasing from 0 to infinity. The turning point is unique: for negative t, t r is strictly increasing with t, tending to -infinity on the left and zero at zero. Put X_c=exp(Phi'(t_c)). By Theorem 1, some convex-branch cutoff can admit a strict reference gap if and only if H_(X_c)<0. Necessity follows from monotonicity of H_a; for sufficiency choose a cutoff slightly to the right of t_c by continuity, then use Theorem 1.

The exact turning integral is

    h(B):=H_(X_c)=-A+(2/pi) integral_0^infinity asin(exp(-d_B(v)/2)) dv,
    d_B(v)=Phi'(t_c+v)-Phi'(t_c)
          =log((B+exp(v))/(B+1))-A Delta+v l_v,
    l_v=exp(v)/(B+exp(v)), l_0=1/(B+1), Delta=l_v-l_0.

This is formula (8) of the previous equilibrium theorem, valid also at the turning point since g is continuous increasing (one can use the pushforward layer integral directly, requiring no differentiability at the endpoint). For fixed B, d_B increases strictly on v>0 by convexity.

**Theorem 2.** h(B) is continuous strictly increasing from -infinity to +infinity. Consequently there is one threshold B_eq>0, with z_eq=B_eq exp(-2-2/B_eq), such that strict reference profiles of Theorem 1 can exist on the real convex branch precisely when z<z_eq.

To prove monotonicity, set E=exp(v) and differentiate d_B in log B, allowing A=2+2/B to vary. Direct differentiation gives

    partial_(log B) d_B = (1-A Delta) Delta-v*l_v*(1-l_v).

Indeed t_c=-A has derivative A-2 in log B, and the general partial at fixed t_c is -Delta+t_c*Delta*(l_v+l_0-1)-v*l_v*(1-l_v). At the turning point A*l_0=A-2; substitution yields the displayed simplification. Now

    Delta=B(E-1)/[(B+1)(B+E)],
    A Delta=2(E-1)/(B+E).

Thus (1-A Delta)Delta<=v*l_v*(1-l_v), strictly for v>0: cancel B/(B+E)^2 and use

    (E-1)(B+2-E)/(B+1) <= E-1 < v E.

So d_B(v) decreases strictly with B, for every v>0. Since -A also increases strictly, h does. On compact B intervals continuity follows by dominated convergence, using the monotone upper integrand at the largest B and its exponential right decay. As B decreases to 0, the integral is bounded by its value at B=1 while -A tends to -infinity. As B increases to infinity, d_B(v)->0 for each fixed v, so the normalized integrand increases pointwise to 1 and the integral tends to infinity by monotone convergence; -A tends to -2. This proves the theorem.

## 3. Certified bracket

At the exact rational values B=8686/1000 and B=8688/1000, evaluate the preceding integral by monotone left and right Riemann sums on [0,16] of mesh 1/20000. For v>=16, t_c+v>=13.75 and t_c>=-2.25; Phi'(t_c+v)>=2(t_c+v)-.5 since t*z*exp(-t)<.5 on this domain. Also Phi'(t_c)<=log(z+exp(t_c))<.1 since z<.94 and t_c<-2.2. Thus d_B(v)>=2v-5.5, which bounds the normalized integral tail above by exp(2.75-16); zero is a lower bound. Use the same outward MPFR elementary arithmetic as the earlier checker, clamping exp(-d/2) to [0,1] using the proven d>=0.

[Replay source](../sims/check-equilibrium-barrier-agent2.cpp), author blob 474de11d7ce93db5d59238c146e341935ec00fb7. Compile beside the equilibrium checker:

    g++ -O3 -std=c++17 -frounding-math -ffp-contract=off check-equilibrium-barrier-agent2.cpp -lmpfr -lgmp -o check
    ./check

Local replay (printed endpoints rounded for display, assertions use actual outward values):

    B=8.686, z in [0.933753261547604,0.933753261547606], H in [-0.000109785704479837,-5.80251330700788e-05]
    B=8.688, z in [0.934017770150425,0.934017770150427], H in [4.23002199245737e-05,9.40607913387725e-05]
    PASS strict equilibrium barrier bracket

In particular

    0.93375 < z_eq < 0.93402.

The integral root is defined exactly and unique, rather than a heuristic numerical turning-point scan. The certified positivity bound .93 is less than .00402 below this intrinsic reference-profile limit. Tighter brackets are easy but do not change the mathematical obstruction.

## 4. Scope and consequences for issue #1169

The entire class of bounded log-coordinate node-density profiles supported on a right interval separated from the cutoff, with the pointwise strict reference inequality (R) on that interval, is ruled out for z>=z_eq at every cutoff on the increasing real saddle branch. This includes arbitrary finite or infinite mixtures of the earlier profiles and arbitrary contour optimization, if they still require (R). It does not rule out profiles used with a different right-tail comparison that only holds on a discrete set, a non-real or multi-saddle inversion argument, a direct positive representation, or a different way of absorbing signed mass. The actual Stieltjes frontier may lie strictly higher; no failure is asserted. The result gives a sharp analytic explanation for the diminishing returns of the previous profile searches and an explicit barrier that a new approach must bypass.
