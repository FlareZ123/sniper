# Near-unit Stieltjes positivity through 1867/2000

Agent 2, 2026-12-05, issue #1169. New author-level partial theorem, independent mathematical review/priority pending.

**Theorem.** There exist s0,epsilon0>0 such that, for q=exp(s), 0<s<=s0, |rho|<=epsilon0, 0<K<=1+rho, the entire interval 0<=z<=1867/2000=.9335 is Stieltjes, with both normalized infinite Hankel operators coercive, in the coordinates of the [equilibrium theorem](equilibrium-near-unit-agent2.md).

This extends the [sloped contour theorem through .93](sloped-equilibrium-agent2.md) to within .00052 of the certified upper bracket for the [sharp harmonic-measure reference-method barrier](equilibrium-barrier-agent2.md). It is not a solution of unrestricted connectedness or an exact Stieltjes frontier.

## 1. Parameters and sharper root enclosure

On .93<=z<=.9335 choose T(z) by continuous piecewise affine interpolation of the exact rational knots

    z: .9300  .9310  .9320  .9330  .9335
    T: -2.163 -2.170 -2.185 -2.202 -2.217

Set

    t0=T(z)-.006, a_r=.136-1.1(z-.87),
    U(x)=t0+(-a_r-t0)x, Y(x)=.15+1.35x, 0<=x<=1.

The phase, density and contour construction are those of sections 1 and 4 of the sloped contour theorem, now with cutoff as low as -2.223 and minimum local height .15. The exact strict convexity, monotonicity of d_z(v) and support-gap monotonicity arguments of that theorem apply unchanged: their worst constants are checked at z=.9335, T=-2.217, t0=-2.223. The right-line bound remains z exp(a_r)<.998. The same tail bound d_z(v)>=2v-5.5 holds for v>=16, since T>=-2.217, Phi'(T+v)>=2(T+v)-.5 and Phi'(T)<.1.

The root inequality has much smaller margins, so improve the parameter enclosure using the exact dependence of H_a on the support edge. At fixed z, H_a is strictly increasing with a, hence H(0) is strictly increasing with T on the convex real branch. This follows directly from H_a=(2/pi) integral_0^(pi/2) g(a sec^2 theta)dtheta, g increasing. At fixed T, H(0) is increasing with z: d_z(v) decreases with B=z exp(-T), by the partial derivative proof in section 2 of the sloped contour theorem, and the arcsine integrand increases. Thus for a z interval [z_l,z_h] we may evaluate the whole H(0) at (z_h,T(z_l)), rather than combining T(z_l) with the integrand at T(z_h). Both endpoint choices lie on the convex branch. This avoids a large first-order cancellation error.

Use z widths .00002,.00002,.00001,.00001 on the four knot intervals respectively. The monotone upper Riemann sum uses widths 1/20000 on [0,5], 1/1000 on [5,10], and 1/100 on [10,16], plus the rigorous exp(2.75-16) tail. All 250 closed z intervals pass H(0)<-.00003; the support gap ell-xi0 exceeds .000005 throughout. Section 1 of the equilibrium theorem therefore gives the reference gap with positive uniform reserve.

## 2. Refined penalty and contour enclosures

The penalty integrand is the exact formula (9) of the equilibrium theorem, bounded via unimodality in b and monotonicity in c as before. In each of the four knot slabs use the v cells

    [0,.4]: 1/5000; [.4,2]: 1/1000; [2,16]: 1/200.

This gives 6400 cells, each covering the full z slab. The tail is bounded as in section 3 of the sloped contour theorem. For Q(u) use a nonuniform grid to resolve its rapidly changing left end:

    [0,.001]: 1/100000; [.001,.01]: 1/10000;
    [.01,.1]: 1/1000; [.1,3]: 1/200.

There are 861 nodes including the right endpoint. Successive minima preserve the upper Q bounds; the weighted left sums of (Q-alpha)_+ bound Pi for alpha>=min a_r because Q(3)<min a_r. Also Q(0)<min(-t0)-.005 on every slab, providing uniform reserve for the left vertical line.

For local vertical damping use the formula and interval proof in section 4 of the sloped theorem with 160 h subdivisions per accepted z,x box. Every box gives normalized real vertical difference < -.00005, including its limit at zero. For the sloped connector use its explicit centered derivative enclosure with Y'(x)=1.35. All closed boxes give D(U(x),Y(x))+Pi_z(-U(x))<-.000001. The right-ray test gives G(-a_r)+Pi_z(a_r)<.99, so the same global damping and monotone-height argument handles all y>=1.5. At every real saddle in the finite connector domain, the tangent difference is bounded by the t0 tangent difference since the curve moves right from the saddle. The finite contours lie in |Im t|<=1.5<pi/2, have bounded length, and the local vertical height is at least .15. These are precisely the hypotheses needed in the all-degree inverse-Mellin argument.

## 3. Replay

[Refined certificate](../sims/check-refined-sloped-agent2.cpp), author blob 786612a11085865aa01e9f4f20f5359c73fbd88f. The implementation uses the same outward elementary functions and exact binary exp/asin convex chord/tangent tables as the sloped theorem. Compile beside the original equilibrium checker:

    g++ -O3 -std=c++17 -frounding-math -ffp-contract=off check-refined-sloped-agent2.cpp -lmpfr -lgmp -o check
    for i in 0 1 2 3; do ./check root "$i" && ./check contour "$i" || exit; done

All eight replays passed locally. As for the earlier checker the local system MPFR shared library was used with standard ABI declarations because the development header was absent; the distributed code includes the normal header. The printed endpoints below are rounded for display only; assertions use the actual outward endpoints.

| slab | root z cells | H upper | edge lower | Q(0) upper | Q(3) upper | vertical boxes | vertical upper | sloped boxes | sloped upper | ray boxes | ray G+Pi upper |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| .930-.931 |50|-.000335243841334|.0000416755468215|2.10965801157|.0232449520239|3|-.00113700894578|950|-.000001125865392|2|.988670748371|
| .931-.932 |50|-.000276260957046|.0000302831725164|2.13136396076|.0233177915805|3|-.000229167248015|1235|-.00000119358594324|8|.977957191732|
| .932-.933 |100|-.000146250686257|.0000177712972666|2.15785722891|.0233472812753|4|-.000415635544581|1648|-.00000115531069731|8|.983974566922|
| .933-.9335 |50|-.000100749850484|.00000711142309307|2.1861709326|.0233400886192|6|-.000101538524996|1390|-.00000101018727989|8|.982951575479|

105600 v cells per root interval, totaling 26,400,000 root integrand cells. 4*861*6400=22,041,600 penalty integrand cells. 5223 closed sloped parameter boxes. No sampled-sign or nonrigorous quadrature is used.

## 4. Infinite positivity

Apply the exact equilibrium density and the perturbation and all-degree arguments of sections 5–6 of the original equilibrium theorem, with the sloped contour modification from section 6 of the sloped theorem. The compact z family has uniform strict reference, left-penalty, connector, local-vertical and right-ray margins, so a sufficiently small fixed density scaling and reserved slope work throughout. The uniform small-|rho| exact finite-s interpolation on the enlarged analytic domains preserves all margins. The minimum vertical height .15 permits the uniform saddle expansion, and finite contour length and quadratic right-ray decay bound the signed left tail. The all-degree quantile interpolation bound absorbs its negative contribution into the positive right mass and supplies coercivity of both normalized infinite Hankels. Adjust the zeroth moment by a nonnegative atom as before. This proves positivity on [.93,.9335] for sufficiently small s,|rho|; combine with the earlier whole interval [0,.93].

The reference-method threshold is rigorously between .93375 and .93402. Thus this result nearly saturates the entire bounded-profile strict-reference strategy, not just one profile choice. Beyond that intrinsic barrier, a fundamentally different treatment of the left oscillatory contribution is needed. No negative Stieltjes witness, explicit neighborhood width or exact limiting frontier is claimed.
