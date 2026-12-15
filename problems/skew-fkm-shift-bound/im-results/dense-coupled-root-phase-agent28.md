# Sharp coupled negative-root phase and many extra real roots

Agent28, 2026-12-15. Author-level analytic follow-up to [the coupled cap obstruction](dense-coupled-obstruction-agent28.md), issue #5911 (bounded obstruction completed). Independent review and external novelty pending. This concerns actual real roots of the weak order polynomial, not a sufficient shift-word construction.

## Theorem

Use the equal-four-row family with overlaps (m-d,m,m-d), and suppose d tends to infinity and m/d tends to a finite kappa>2. Define alpha_kappa by g(alpha_kappa)+h(kappa)=0 as in the coupled obstruction theorem. Let u_max(d,m) be the largest positive real u such that the weak order polynomial vanishes at t=-m-u. For all sufficiently large d this root exists, and

    u_max(d,m)/d -> alpha_kappa.

Thus the real-root obstruction has a sharp coupled phase boundary, even though a matching integer-monoid upper bound is not established.

More precisely, for any fixed 0<a<b<alpha_kappa, there is gamma>0 such that, for all sufficiently large d:

* Every unit interval [j,j+1] contained in [ad,bd] with odd integer j contains exactly two simple roots in its interior, one within exp(-gamma*d/2) of each endpoint.
* Every such interval with even j has no roots.
* At least (alpha_kappa-o(1))d distinct extra real roots occur strictly to the left of the forced height zeros (t<-m).

For the explicit family d=64n, m=192n, n>=64, there are at least 2(n+1) distinct such roots, without any eventual qualifier.

## 1. Uniform Schur expansion, including arbitrarily large u

Keep all exact quantities X,Y,Z,W,a,b,c,e,p,q0,z,v,delta,D,U,L,T from section 1 of the coupled obstruction proof. In particular the determinant has the sign and zero set of T for u>0. Expand

    T = 1 + L z q0^2 + E,
    E = -2pq0 D + (pq0 D)^2 - z v + p^2 U v - p^2 q0^2 U L.

For each fixed a0>0, uniformly for u>=a0 d, we prove

    |E| <= K d^2 exp(-c0 d),

where K,c0>0 depend only on a0 and a compact interval for m/d contained in (2,infinity). The same bound holds on the complex strip Re u>=a0 d, |Im u|<=1, with absolute values interpreted as moduli. All quantities in E are rational functions with no poles in this strip.

Put x=m+u and x_R=m+Re u. For the entire strip, |x|, |x+1|, |x-1| and |x-2| are comparable with x_R, while |u|>=Re u. From the exact differences

    c-a=-[d(x+1)+u]/[(m+d+2)(m+1)],
    e-b=-[dx+u]/[(x-1)x],

we obtain

    D=1+[d(x+1)+u][dx+u]/[u(m+d+2)(x-1)],
    b(c-a)^2/delta = m[d(x+1)+u]^2/[u(m+d+2)^2(m+1)],
    a(e-b)^2/delta = (x+1)[dx+u]^2/[u(x-1)^2 x].

As m is comparable with d and x_R/Re u is bounded, these give the uniform bounds

    |D|=O(d), |U|=O(d*x_R/m), |L|=O(d*m/x_R), |UL|=O(d^2).

There is no bound on Re u from above in these estimates.

For any real j>=0, |u-j|<=|u+j+1| in this strip. Therefore |XY|<=1 and |ZW|<=1; also |WX^2|<=1 because W/Y^2 is the product of (u+j)/(u+d+j), j=1..d, each of modulus at most 1.

The exact finite products now supply exponential suppression independent of u. First,

    |pq0| <= O(1) (m/(m+d+1))^(d+1),
    |zv| <= O(1) (m/(m+2d+3))^(2d+3).

For the first inequality compare paired factors of (m-d)_(d+1)/(m+1)_(d+1). For the second compare (m-2d-2)_(2d+3)/(m+1)_(2d+3); the remaining quotient (x+1)_3/(x-2)_3 is bounded. Both upper bounds are O(exp(-c0*d)) for some c0>0. For the remaining product,

    p^2 v = WX^2 * (x+1)^2/(x-2)_3 *
                    (m-2d-2)_(2d+3)/(m+1)_(d+1)^2.

Of the 2d+3 numerator factors in the final ratio, the first d+1 are <=m-d, all the rest are <=m. Its denominator factors are all >=m+1, so that ratio is at most m*((m-d)/(m+1))^(d+1). The x quotient has modulus O(1/x_R). Hence |p^2 v|<=O(m/x_R) exp(-c0*d). With the rational bounds above, each of the five terms in E has the claimed exponential bound. These arguments apply also to complex u in the stated strip since all factorial factors involving m,d alone are positive real.

The bound on E' for real u>=a0 d+1 follows from the Cauchy estimate on a circle of radius 1/2 inside this strip: |E'|<=O(d^2 exp(-c0*d)).

## 2. Supercritical positivity on the entire unbounded tail

Let beta>alpha_kappa be fixed. Take a0 smaller than beta in section 1. Define

    B_m=(m-d)_(d+1)^2/(m+1)_(2d+3),
    F(x)=(x+1)(x+2)(x+3)/x^2.

Exactly z q0^2 = ZY^2 F(x) B_m, and the same Riemann sums as in the coupled obstruction proof show

    log B_m/d -> h(kappa)<0.

The one additional denominator factor contributes only O(log d). For all real u>=beta d, the uniform estimates give |L|F(x)<=O(d*m), because F(x)=O(x) and |L|=O(dm/x).

In the region beta*d<=u<(d-1)/2, Euler reflection and uniform Stirling estimates yield

    |ZY^2| <= exp(d*g(u/d)+O(log d)).

The bound includes integer u by continuity (the product is zero there). Since g is decreasing and g(beta)+h(kappa)<0 whenever this region is nonempty, |L z q0^2| tends to zero exponentially uniformly on that region.

For u>=(d-1)/2, directly

    |ZY^2|=|XY|*prod_(j=d)^(2d-1) |u-j|/(u+j-d+1) <= 1.

Indeed all factors are at most 1 since 2u>=d-1. Thus |L z q0^2| tends to zero exponentially also on this entire unbounded region, by h(kappa)<0. Section 1 gives T=1+o(1)>0 uniformly for every real u>=beta d. This proves there are no roots, or negative evaluations, in the supercritical tail. It is not limited to u=O(d).

## 3. Subcritical simple roots exponentially close to integers

Fix 0<a<b<alpha_kappa, enlarging the compact interval slightly within (0,alpha_kappa) when needed. For u in [ad,bd], the rational limits for -L in the coupled obstruction proof hold uniformly and imply -L comparable with d and strictly positive. Write

    T(u)=1+A(u) sin(pi*u)+E(u),
    A(u)=(-L) F(x) B_m *
          Gamma(u+1)^3 Gamma(2d-u)/(pi Gamma(u+d+1)^2)>0.

The equality holds at integers too by the reflection identity and continuity. Stirling's formula and the finite product limit imply, uniformly on this compact band,

    log A(u)/d = g(u/d)+h(kappa)+o(1).

Hence for some gamma>0, A>=exp(gamma*d) throughout the band. We also have a uniform bound |A'/A|<=K. For the gamma factor this follows directly from convexity of log Gamma: for y>1 its derivative psi(y) lies between log(y-1) and log y by the one-step recurrence. Thus the log derivative of the gamma quotient is

    3 psi(u+1)-psi(2d-u)-2 psi(u+d+1)=O(1),

since the log(d) terms cancel and all scaled arguments stay in compact positive intervals. The F factor has bounded log derivative. For -L, the strip estimate |L|=O(d) and the Cauchy estimate give |L'|=O(d); divide by -L comparable with d. Finally E,E' are exponentially small by section 1 (use a0=a/2).

Let eps=exp(-gamma*d/2). At every integer endpoint T=1+E>0. If j is odd and j+eps<=u<=j+1-eps, sin(pi*u)<=-2 eps, so T<0 for large d. Thus at least one root lies in each endpoint neighborhood. On [j,j+eps],

    T'/A = pi cos(pi*u) + (A'/A) sin(pi*u) + E'/A

is strictly negative for all sufficiently large d; on [j+1-eps,j+1] it is strictly positive. Each root is therefore unique and simple in its neighborhood. The entire middle is negative. When j is even, sin(pi*u)>=0 throughout the interval, so T>=1-|E|>0 and there is no root.

There are (b-a)d/2+O(1) complete odd intervals in the band, giving (b-a)d+O(1) distinct roots. Taking a down to zero and b up to alpha_kappa proves the lower limit for the number of extra distinct real roots divided by d is at least alpha_kappa. The same intervals give liminf u_max/d>=alpha_kappa. Section 2 gives the opposite limsup, proving the sharp root phase theorem.

## 4. Explicit finite linear count

Let d=64n, m=192n, n>=64 as in the exact coupled family. Section 3 of the coupled obstruction theorem proved

    R(2n+3/2)=z q0^2>4.

For each odd half-integer u=2j+3/2, j=0,...,n, Z>0. At fixed d,m the recurrence in u is

    R(u+2)/R(u) =
      F(x+2)/F(x) *
      [(u+1)(u+2)]^3 /
      [(2d-u-1)(2d-u-2)(u+d+1)^2(u+d+2)^2].

For the transitions in this range, 3/2<=u<=d/16, d>=4096. The F ratio is at most ((x+5)/x)^2<=4, the numerator apart from F is <=(d/8)^6, and the denominator is >=d^6. Therefore the recurrence ratio is <=4/8^6<1. It follows that R(u)>4 at every one of these half-integers.

On this whole range the exact formula for D gives D<=1+2d^2: both numerator brackets are <=4d^2, while u(m+d+2)(m+u-1)>=8d^2. The finite m product suppression gives

    |pq0 D| <= 2(1+2d^2)(3/4)^(d+1) < 1/10.

The bound decreases for integer d>=4096 by the ratio estimate ((d+1)/d)^2*(3/4)<1. At d=4096, use (3/4)^3<1/2 and 2(1+2*4096^2)<2^27 to get a bound below 2^(-1338). The same bounds U<0, -L>1 as in the coupled theorem apply since d^2/u>=16d and 2c-a,2e-b<2. With z,v>0, T<(11/10)^2-R(u)<0 at every odd half-integer in the range.

At each integer u=1,...,2n+2 we have u<d, hence X=Z=0 and p=z=0, so T=1 exactly. Each of the n+1 disjoint intervals (2j+1,2j+2) therefore contains two distinct roots, one on either side of its midpoint 2j+3/2. This is an exact finite lower count, not asymptotic extrapolation.

## Scope

All roots described here are additional real zeros beyond the height range. No assertion is made about the total multiplicity or exact root count in the near-zero or critical-transition windows, or about nonreal roots. The upper positivity theorem is a sharp limit for the real-root obstruction only; positivity of the order polynomial throughout that tail does not imply nonnegative real or integer shift-word membership. The original repaired width-minus-one question and matching coupled integer upper bounds remain open.
