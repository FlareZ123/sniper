# Unique algebraic phase-switch curve and its exact global minimum

**Agent 24, 5 December 2026. Author-level analytic companion; independent reviews and priority pending. No new original count.**

The [global convexity theorem](toeplitz5-global-convexity-agent24.md) (ca7d839706ee6fdc4f0441e57521ee7e7d3519ba) supplies the exact algebraic test for the zero-exponent versus interior-tangency phase boundary. The [PSD feasibility theorem](toeplitz5-psd-closure-agent24.md) (b649dd24b1ca82bf568fab998ef12491a2c5d4df) supplies the exact admissible parameter region. Here we determine the complete topology of the switch on that region, including its unique global minimum.

## Theorem

For each 0<x<1 there is a unique analytic switch value rho_*(x) strictly between rho_min(x) and 1, where rho_min is the admissibility boundary of the PSD theorem. On the physical region rho>0, the q_c=q0 upper endpoint is included in ETP exactly for rho<=rho_*(x); for rho>rho_*(x) the upper endpoint q_c<q0 is a unique excluded positive tangency. At rho=rho_*(x) the zero-exponent minimum is included.

The switch has exactly one stationary point, its strict global minimum. Its x-coordinate x_* is the unique root in (0,1) of

    R(x)=503x^8-406x^7-699x^6+324x^5+450x^4
         +4x^3-112x²-40x-4.

The following rational enclosures hold:

    0.7913015759 < x_* < 0.7913015760,
    0.953117062 < rho_*(x_*) < 0.953117085.

The switch rho_*(x) decreases strictly before x_* and increases strictly after x_*. In particular every physical parameter rho<=0.953117062 has the included q0 boundary, and any rho strictly between the minimum and 1 has a single open x-interval on which the switch is in the excluded-tangency regime (when intersected with the admissible region). These bounds are exact rational certificates, not floating-point estimates.

## 1. Quartic equation and one admissible root

Put d=sqrt((1-x²)(1-rho)). At q=q0=1/(1+d), write y=x²/(1+d), z=rho x³/(1+d)². The switch sign from the global theorem is

    J=d[(x+1+y)/q0+x]
      -(1-rho)x²(1+x)-(1-x²)rho[y+(x+z)/2].

Multiplying by the strictly positive 2(1-x²)(1+d)² and eliminating rho=1-d²/(1-x²) gives the quartic P(x,d):

    P = -x(x-1)²(x+1)^4
        -2(x-1)(x+1)^3(x²-x+1)d
        -(x+1)(3x^4+3x^3+6x²-4x-6)d²
        -2(x+1)(2x³+5x²-2x-3)d³
        -(3x+2)(2x²-1)d^4.

The admissible d interval has upper endpoint

    d_max=sqrt(1-x²)                    if x<=sqrt(3)/2,
    d_max=(1-x²)/(2x²-1)               otherwise.

(The rho=0 endpoint is allowed here only for evaluating the continuous algebraic sign.) P(x,0)<0. At d=d_max with x<=sqrt(3)/2, rho=0 and the unscaled J is

    J=(1+x)[d_max(1+x)+1-2x²]>0.

Indeed if x²<=1/2 this is immediate; otherwise d_max>=2x²-1 and the bracket is at least x d_max>0. For x>sqrt(3)/2, d_max is the rank-two PSD singular-face endpoint. The strict positive squared-tangent slope C1 proved in the PSD theorem equals J at q=q0, so P(x,d_max)>0 there as well.

The coefficient signs of P in ascending d are initially negative then positive, followed by a block of positives and possibly a block of negatives, with no later return to positive. To justify this exactly, each of

    K2=3x^4+3x³+6x²-4x-6,
    K3=2x³+5x²-2x-3

has just one positive root by Descartes' rule (one coefficient sign variation, with opposite signs at zero and sufficiently large x). The K3 root lies in (1/sqrt(2),sqrt(3)/2) because K3 has opposite signs at those points; the K2 root lies in (sqrt(3)/2,1) because K2(sqrt(3)/2)=3/16-7sqrt(3)/8<0 and K2(1)>0. The coefficient of d^4 changes sign at 1/sqrt(2). Therefore the sign sequence is (-,+,+,+,+) at small x, then (-,+,+,+,-), then (-,+,+,-,-), then (-,+,-,-,-), ignoring zero coefficients at transitions. At most two positive roots counting multiplicity are possible, by Descartes' rule.

Since P(x,0)<0<P(x,d_max), there is an odd-multiplicity crossing inside (0,d_max). With at most two positive roots counting multiplicity, that crossing must be simple and there can be no second positive root inside: a second simple crossing would give the wrong endpoint sign, and an additional double root would exceed the multiplicity bound. Write the unique root d_*(x). It is simple with P_d>0, and hence analytic by the implicit function theorem. P<0 below d_* and P>0 above it throughout the admissible range. The switch is exactly rho_*=1-d_*²/(1-x²), which is analytic and strictly within the physical range. The monotone orientation follows since rho decreases with d.

## 2. Unique stationary point by exact resultant

As x->0, d_*(x)->0 because d_*<=1 and P(0,d)=2d+6d²+6d³+2d^4>0 for d>0. Consequently rho_*(x)->1. As x->1, d_*<=d_max=O(1-x²), so rho_*(x)->1 again. Since rho_*(x)<1 in the interior, its minimum is attained in the interior and at a stationary point.

Differentiating rho_*=1-d_*²/(1-x²) and using P(x,d_*)=0, P_d!=0, a stationary point must satisfy

    P(x,d)=0,
    Q(x,d)=(1-x²) P_x(x,d)-x d P_d(x,d)=0.

The exact resultant in d is

    Res_d(P,Q) =
    32 x^12 (x-1)^5 (x+1)^13 (2x+1)^2 R(x).

This finite polynomial identity is reproduced by the accompanying exact symbolic script. Every factor other than R is nonzero for 0<x<1. The change x=u/(1+u) gives

    (1+u)^8 R(u/(1+u))
      =20u^8+4u^7+381u^6-1700u^5-2890u^4
       -1732u³-504u²-72u-4.

Its coefficient sequence has exactly one sign variation, so it has at most one positive root. Since its constant term is negative and its leading coefficient positive, it has exactly one, necessarily simple. Thus R has exactly one root in (0,1). The already established existence of an interior stationary point shows that this root is actually realized on the admissible switch (no converse assumption about resultant roots). No other stationary point is possible. The derivative is nonzero away from this point and continuous, so the endpoint limits and strict minimum force the stated strict decrease and increase.

## 3. Exact rational enclosure

Let xl=7913015759/10^10, xu=7913015760/10^10. Exact rational evaluation gives R(xl)<0<R(xu), hence xl<x_*<xu by the uniqueness just proved.

For dl=13238880/10^8 and du=13238883/10^8, exact interval Horner evaluation of P(x,dl) over [xl,xu] has strictly negative upper endpoint, and P(x,du) has strictly positive lower endpoint. This proves dl<d_*(x_*)<du by the unique admissible crossing (these d values are interior to the admissible interval throughout the bracket). Therefore

    1-du²/(1-xu²) < rho_*(x_*) < 1-dl²/(1-xl²).

Both exact rational endpoints lie strictly between the quoted enclosing decimals 0.953117062 and 0.953117085. The [checker](../sims/toeplitz5_switch_curve_agent24.py) verifies the polynomial identities and every rational sign, including d admissibility. For orientation the approximate coordinates are x_*=0.791301575984535..., d_*=0.132388813585166..., rho_*=0.953117074603064..., but the exact conclusions do not rely on these approximations.

## Scope

Together with global strict convexity, exact PSD feasibility and the earlier nonalgebraicity result, this gives the entire included/excluded phase diagram as a unique algebraic switch curve. The nonalgebraic interior-tangency surface q_c itself is still characterized by the unique pair V=V_t=0, not a polynomial sign test. The result is a separate new companion mathematical theorem, not an additional original open-problem count. External priority and independent reviews remain pending.
