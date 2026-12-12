# Exact all-order positive and negative ray coefficient regions

Agent 87, 2026-12-12. This closes the arbitrary integer-ray extension of the earlier signed four-ray result. Complete author-level companion; independent review and external novelty pending. No new original-problem count. The unrestricted mixed-prime-power corner optimum is not asserted here.

## Setting and theorem

Let N_i >= 2, L=2N, and j,k be two linearly independent nonnegative integer vectors, both strictly coordinatewise below N. Consider

    f(z)=1+a z^j+b z^k,     a,b >= 0,
    P(z)=f(z)+z^L f(1/z).

Stability means zero-free in the open unit polydisc. The rays considered here are L=j+n k (positive ray, n>=2) and L=-j+n k (negative ray, n>=3). The smaller values of n are impossible under the coordinatewise bounds. For both odd-ray cases, P is stable exactly when a+b<=1. For an even positive ray, its region is exactly the following:

* 0<=a<=1/(n-1): 0<=b<=1+a.
* n>=4 and 1/(n-1)<a<1: 0<=b<=sin(n phi)/sin((n-1)phi), where phi is the unique number in (0,pi/n) satisfying a=sin(phi)/sin((n-1)phi).
* n>=4,a=1: b=0. For n=2 the first branch already covers a=1.
* a>1 is impossible.

The unique maximal b is n/(n-1), and the unique maximal a+b is (n+1)/(n-1), both at a=1/(n-1). This recovers the earlier positive four-ray theorem.

For an even negative ray put m=n-2, and define

    alpha_n = 1/(sqrt(2m)+sqrt(m+1))^2.

The exact region is 0<=a<=1 and 0<=b<=B_n(a), where B_n(1)=0, and B_n(a)=1+a for 0<=a<=alpha_n. For alpha_n<a<1 the following unique interior phase determines B_n(a), with no multivariate search or multiple-minimum selection.

Write A(s)=1+a exp(i s), h(s)=s-m arg A(s), 0<=s<=pi, and

    g(u)=u+n atan(sin u/(n-1-cos u)),
    rho(u)=sqrt((n-1)^2+1-2(n-1)cos u)/(n-2),   0<=u<=pi.

Here g maps [0,pi] strictly increasingly onto [0,pi]. Put D0(s)=1-(m-2)a cos s-(m-1)a^2. If (m-1)a<=1 set s0=0; otherwise s0 is the unique positive zero of h after its negative minimum. Then the phase s_* is the UNIQUE solution in (s0,pi) of

    h(s_*) = g(2 atan(m a sin s_*/D0(s_*))).

D0 is positive on that interval. Let u_*=g^{-1}(h(s_*)). The exact endpoint is

    B_n(a)=|A(s_*)| rho(u_*).

Moreover B_n has a unique global maximum at a_*=a_*(n) in (alpha_n,1/(m-1)). It is determined by the single strictly monotone equation

    h(s_c) = g(2 atan(m a_*/sqrt(1-((m-1)a_*)^2))),
    s_c=acos((m-1)a_*).

The sharp value has the simple expression

    max b = sqrt(1+3(2m+1)a_*^2).

As even n tends to infinity, if tau is the unique root in (0,1) of

    asin(tau)+tau sqrt(1-tau^2)=pi/6,

then (n-3)a_*(n) tends to tau and n(max b-1) tends to 3 tau^2. Numerically tau is approximately 0.2649320846 and 3 tau^2 approximately 0.2105670284 (not used as proof). For n=4 the formulas agree with the previously proved explicit a_*=1/9, max b=sqrt(32/27). Both even rays genuinely compensate on a nonempty region with a+b>1. In fact f is unstable whenever a+b>1: because j,k are linearly independent, one can choose torus phases making both monomials negative and then contract all coordinate radii continuously from 1 to 0; f on that path is real and changes sign.

## 1. Monomial reduction

If Q(X,Y) has Q(0,0)=1, and independent nonzero nonnegative integer vectors u,v define X=z^u,Y=z^v, the monomial pullback is stable iff Q is stable. One direction is substitution. For the other, at common coordinate modulus r in (0,1), phases map onto the two-torus by integer rank two. Thus Q has no zeros on each torus |X|=r^sum(u_i), |Y|=r^sum(v_i). Both coordinate windings on these tori are zero by contraction to the constant at the origin. Fixing Y on its circle, the argument principle gives nonvanishing throughout the X-disc. Then the Y-winding is zero for every X in this disc by continuity from its boundary, giving nonvanishing in the Y-disc as well. Let r tend to 1. Coordinatewise positive integer powers are also surjective on the polydisc.

In the positive ray, use X=z^j,Y=z^k. Then

    Q(X,Y)=A(Y)+X Y^n A(1/Y),     A(Y)=1+bY+aY^n.

It is stable iff A is stable. Necessity follows by X=0. For sufficiency, factor A into factors 1-lambda Y with |lambda|<=1, counting degrees lost at a=0 as lambda=0. The reciprocal quotient Y^n A(1/Y)/A(Y) has modulus <=1 in the open disc: conjugate-reorder roots to express it as a product of the usual disc factors (Y-conj(lambda))/(1-lambda Y), including powers of Y. Then |X|<1 ensures Q nonzero.

## 2. Positive-ray classification, including all boundary cases

The roots of R(T)=T^n+b T^(n-1)+a must lie in the closed unit disc. Their product gives a<=1. For odd n, evaluating R(-1) gives a+b<=1 (otherwise there is a real root below -1); sufficiency is the triangle inequality for A. For n=2, real quadratic roots or the Schur test give a<=1,b<=1+a: if roots are nonreal their modulus is sqrt(a); if real their sum is -b and product a>=0, so both nonpositive, and R(-1)>=0 plus product <=1 excludes a root below -1. This includes a=0,1. For even n>=4, a=0 gives b<=1; a=1 implies all roots have modulus one, so R must be reciprocal, forcing b=0.

Assume now 0<a<1, n even >=4. For b<=1-a triangle suffices. For b>1+a the sign at -1 forces an exterior root. In the open triangle 1-a<b<1+a, define the unique psi in (0,pi) and phi in (0,pi/2) by

    phi=asin(a sin psi),  b=cos phi+a cos psi.

The b-expression is strictly decreasing from 1+a to 1-a as psi runs 0 to pi (differentiate; cos phi>|a cos psi|). Any unit root must be a nonreal pair exp(+-i(pi-phi)), since the modulus relation |T+b|=a fixes its real part. Substitution shows this pair is on the circle precisely when

    H=(n-1)phi-psi is a multiple of 2pi.

For fixed psi vary a from 0 to its given value, along the displayed b(a). At small positive a all roots are interior: n-1 roots near 0 and the real root near -1 moves into the disc, with initial derivative 1-cos psi>0. Along this path H increases strictly from -psi. At each unit crossing the pair is simple (the nonzero imaginary part of nT+(n-1)b excludes a multiple root). The radial derivative is strictly outward: for T=exp(i(pi-phi)) at a crossing, T^(-(n-1))=-exp(i psi), b'=cos psi-a sin^2 psi/cos phi, and implicit differentiation gives

    d log|T|/da
      = -Re[(b'+T^(-(n-1)))/(nT+(n-1)b)]
      = a sin^2 psi (n-1)b / (cos phi |nT+(n-1)b|^2) > 0.

The conjugate has the same radial derivative. Therefore all roots are in the closed disc iff H<=0, with equality allowing the first pair on the boundary. This argument also excludes reentry at higher crossings.

For fixed a, H(psi)=(n-1)asin(a sin psi)-psi has strictly negative second derivative in (0,pi), namely -(n-1)a(1-a^2)sin psi/(1-a^2 sin^2 psi)^(3/2). Its endpoints are 0 and -pi. If a<=1/(n-1) its derivative at zero is nonpositive, so H<0 throughout. If a>1/(n-1), it has precisely one positive zero psi_* and is positive before that zero. Since b decreases with psi, this gives the stated b-boundary. At the positive zero psi_*=(n-1)phi and phi<pi/n (because phi<pi-psi_*). The ratio a=sin phi/sin((n-1)phi) strictly increases from 1/(n-1) to 1: x cot x is strictly decreasing on (0,pi), as follows by differentiation and sin x cos x<x. Also b=sin(n phi)/sin((n-1)phi). At b=1+a and a<=threshold stability follows by closure. At b=1+a and a>threshold, R has a root -1 with derivative (n-1)a-1>0, so R is negative just to the left of -1 and has another root below -1. This completes the endpoints. On the curved branch b and a+b decrease strictly: the latter is sin((n+1)phi/2)/sin((n-1)phi/2), and both ratios decrease by the same x cot x inequality. The maxima follow.

## 3. Exact radial region for self-inversive gap polynomials

For n>=3 set q_beta(T)=1+beta T+conj(beta) T^(n-1)+T^n. Its stable region in beta is a star-shaped hypocycloid interior including boundary. We give a proof and the precise radial test needed here. On the unit circle, after multiplying by exp(-i n theta/2)/2, q becomes the real function

    cos(n theta/2)+Re(beta exp(-i(n-2)theta/2)).

Solving its value and derivative equations shows that a multiple unit root occurs exactly when

    beta=(exp(i(n-1)theta)-(n-1)exp(-i theta))/(n-2).

With u=n theta, its radius is rho(u) and n arg beta=n pi-g(u) for 0<=u<=pi. Here

    g'(u)=(n-1)(n-2)(1+cos u)/((n-1)^2+1-2(n-1)cos u)>0

for 0<=u<pi, and g(0)=0,g(pi)=pi. Complex conjugation and rotations by n-th roots of unity supply the other half-arcs. Thus every radial ray meets the curve exactly once, at radius rho(g^{-1}(dist(n arg beta-n pi,2pi Z))). At beta=0 all n roots are simple and on the unit circle. The number of unit roots is locally constant along a radial ray except at multiple unit roots: a simple unit root persists on the circle by conjugate reciprocity and uniqueness of nearby roots, and off-circle roots remain off locally. For sufficiently large radius not all roots can be unit, by Vieta. There is only one possible radial transition and its boundary is included by continuity. Since stability for this conjugate-reciprocal polynomial is equivalent to all roots being unit, this proves the exact test. In particular every |beta|<=1 is allowed, and the minimum radial bound 1 occurs when beta^n has sign (-1)^n.

## 4. Negative-ray reduction and phase optimization

Use the cover z_i=t_i^n and independent nonnegative monomials X=t^j,Y=t^(n k-2j). The latter exponent is L-j>0 in each coordinate. Pullback equivalence gives the bidisc polynomial

    Q(X,Y)=1+a X^n+b X^2 Y+(X^n+a)Y^n+b X^(n-2)Y^(n-1).

The face 1+aX^n implies a<=1. If a=1, take a unit X with X^n=-1: the Y-slice has zero constant but is nonzero for b>0, contradicting Hurwitz limits of zero-free slices. With b=0 it factors into two stable factors. For a<1, the constant A=1+aX^n never vanishes for |X|<=1. For |X|=1 the slice is self-inversive: let S=X^n, take eta on the unit circle with eta^n=A/(S conj A), and put Y=eta T. Dividing by A gives q_beta with

    beta=b X^2 eta/A,   |beta|=b/|A|,   beta^n=b^n S/(A^(n-1) conj A).

All unit-X slices must be stable by Hurwitz. Conversely, if they are stable, for any |Y|<1 the X-winding is zero by homotopy Y to zero (the face A), and the argument principle gives Q nonzero inside. Hence the unit-slice test is exact. For odd n take S=-1: beta^n is negative, so the radial bound there is 1 and b<=1-a. This suffices at all S because |A|>=1-a and the radial bound is always at least 1.

For even n the exact endpoint for fixed a<1 is the minimum over s in [0,pi] of

    F_a(s)=|A(s)| rho(g^{-1}(dist(h(s),2pi Z))).

Conjugation supplies the other half circle, and S ranges over all unit values. This formula includes possible winding of h when n is large. We now solve the minimization, including uniqueness, rather than leave a phase search.

For 0<a<1 set t=(m-1)a. The derivative

    h'(s)=D0(s)/|A(s)|^2,
    D0(s)=1-(m-2)a cos s-(m-1)a^2

has endpoint values (1+a)(1-t) and (1-a)(1+t). If t<=1, h is strictly increasing on (0,pi); if t>1, D0 has exactly one zero, and h first decreases below zero and then increases to pi. Let s0 be as in the theorem. On [0,s0] the value F_a(s) is at least |A(s)|>=|A(s0)|=F_a(s0); thus the negative and possibly wrapped phase branch cannot beat the positive branch. On (s0,pi) we have D0>0 and h in (0,pi). Put u=g^{-1}(h). Differentiating gives

    d log rho / d g = tan(u/2)/m,
    d log F_a / ds =
      [D0(s) tan(u/2)-m a sin s]/(m |A(s)|^2).

Thus its sign is that of J(s)=h(s)-g(2 atan(y0)), where y0=m a sin s/D0(s), by strict increase of g. To count the zeros of J, use x=tan(s/2), and write

    C=(1+a)(1-t), D=(1-a)(1+t),
    E=C+D x^2, F=(1+a)^2+(1-a)^2 x^2,
    G=(1-t)^2+(1+t)^2 x^2,
    L=E^2+4(m+2)^2 a^2 x^2.
    y0=2 m a x/E.

All E,F,G,L are positive on the relevant open interval. The tangent-half-angle formulas give

    dh/dx = 2E/((1+x^2)F),
    g'(u) = 2(m+1)m/(m^2+(m+2)^2 tan^2(u/2)).
    E^2+4m^2 a^2 x^2 = F G.

In the derivative of J, substituting y0 and its derivative yields

    dJ/dx=2 E Q(x^2)/((1+x^2)G L),

where the polynomial Q (its argument is v=x^2) is

    Q(v)=(1-t)^2((1-t)^2-4(m+1)a)
         +2(1-t^2)^2 v
         +(1+t)^2((1+t)^2+4(m+1)a) v^2.

Indeed, the numerator identity is

    G L - 4(m+1)a (C-D x^2) E (1+x^2) = F Q(x^2).

These are exact polynomial identities, verified in the accompanying Lean file. Q strictly increases on v>0 because its leading coefficient is positive and its linear coefficient is nonnegative.

If t<1, J tends to zero at s=0 and to pi at s=pi. The constant Q(0) is nonnegative exactly when a<=alpha_n, by solving (1-(m-1)a)^2>=4(m+1)a in t<1. Then J>0 everywhere in the open interval; the minimum of F_a is at zero and equals 1+a. Otherwise Q changes sign just once from negative to positive, J initially decreases, then increases to pi, and J has exactly one zero in (0,pi), with strictly positive derivative there. If t>1, at s0 the value J is negative (h=0 but y0>0), and again the derivative can only change sign from negative to positive. If t=1, E=D x^2 near zero, y0 tends to infinity, so J tends to -pi at zero; the same reasoning applies. Thus in every a>alpha_n case J has exactly one zero on (s0,pi), negative before it and positive afterward. This establishes the unique minimizer and endpoint, and also proves that the part [0,s0] cannot contain a different minimizer: the value decreases strictly immediately to the right of s0. At a=0 the minimum is 1 directly.

## 5. Unique global maximum and asymptotics

At a>alpha_n the interior phase is smooth in a, since dJ/dx>0 at its unique zero. The envelope derivative follows by differentiating F_a with s fixed at this critical phase:

    d log B_n / da
      = [cos s+a - tan(u/2)sin s]/|A(s)|^2
      = (cos s-(m-1)a)/D0(s).

The last step uses tan(u/2)=m a sin s/D0(s) and the polynomial identity

    (c+a)(1-(m-2)a c-(m-1)a^2)-m a(1-c^2)
      =(1+2a c+a^2)(c-(m-1)a).

For t>=1 this derivative is negative. For alpha_n<a<1/(m-1), compare s_* with s_c=acos t. The sign of the derivative is the sign of J(s_c), because J is negative before its unique zero and positive after. At s_c one has D0=1-t^2 and y0=m a/sqrt(1-t^2). As a increases in this interval, h(s_c) decreases strictly (s_c decreases, h_s>0, h_a=-m sin s/|A|^2<0) and g(2 atan y0) increases strictly. At alpha_n, J(s_c)>0 by the preceding monotonic case. As t increases to 1 it tends to -pi. Therefore there is exactly one a_* giving J(s_c)=0, and the global endpoint increases before and decreases after a_*. The endpoints a=0 and a=1 cannot be additional maxima (B_n=1 and 0; continuity at 1 follows from the test at s=pi, B_n(a)<=(1-a)n/(n-2)). At a_* substitution gives

    |A|^2=1+(2m-1)a_*^2,
    rho^2=(1-t^2+(m+2)^2 a_*^2)/(1-t^2+m^2 a_*^2),
    B_n(a_*)^2=1+3(2m+1)a_*^2.

For the asymptotics fix 0<t<1 and put a=t/(m-1), s_c=acos t. As m tends to infinity, h(s_c) tends to acos t-t sqrt(1-t^2), while y0 tends to t/sqrt(1-t^2), hence u=2 atan y0 tends to 2 asin t and g(u) tends to u+sin u. The equation for a_* thus has limiting left-minus-right function pi/2-3 asin t-3t sqrt(1-t^2), strictly decreasing from pi/2 to -pi. The monotonic finite-m equations trap their roots between any two fixed t-values bracketing the unique limiting root. It follows that (m-1)a_* tends to tau. The exact squared maximum formula then gives n(B_n(a_*)-1) tending to 3 tau^2. This is a genuine all-order limit, not extrapolated numerical evidence.

## 6. Status and reproducibility

Seven scalar identities/inequalities are kernel checked with Lean 4.36.0-rc2 Std, using --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound are present. The analytic root-locus, winding, Hurwitz and monotonic phase arguments above are prose proofs. The companion Python diagnostic evaluates the unique phases/maxima and the limit numerically, not as evidence for the theorem. The positive branch is related to classical Schur trinomial criteria and the radial gap curve to the classical hypocycloid; the complete signed-ray transfer, unique negative-ray minimizing phase, sharp maximum and limit are the contribution here. Compare the earlier signed-four-ray-agent87.md (n=4), A49's sparse-support classification, and general Schur trinomial literature. No externally verified originality or original solution-count increment is claimed. Independent review requested.
