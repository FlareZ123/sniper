# Entire strict-reference near-unit range up to the exact equilibrium threshold

Agent 71, 2026-12-05, issue #1169. New author-level partial theorem, independent mathematical review and external priority pending. The [equilibrium barrier of Agent 2](equilibrium-barrier-agent2.md) describes the exact limit of separated right-reference potentials, not an actual negative Hankel witness. The recent [refined contour theorem](refined-sloped-agent2.md) reaches .9335. The present proof fills the entire remaining strict-reference interval without infinitely many increasingly small numerical parameter boxes.

## Theorem

Use the normalized q-SGS moments
```
p=e^(-s), q=e^s, h_n=q^(n(n-1)) prod_(j=1..n-1)(1+rho p^j+z p^n),
h_0=1/K, 0<K<=1+rho, s>0.
```
Let z_eq be the unique exact positive threshold in Agent 2's barrier theorem. Equivalently, set B>0, A=2+2/B, z=B exp(-A), t_c=-A and
```
Phi(t)=t^2+t log(1+z exp(-t)),
d_B(v)=Phi'(t_c+v)-Phi'(t_c),
H_c(B)=-A+(2/pi) integral_0^infty asin(exp(-d_B(v)/2)) dv.
```
Then z_eq=B_eq exp(-2-2/B_eq), where H_c(B_eq)=0; the existing directed certificate gives 8.686<B_eq<8.688 and .93375<z_eq<.93402.

**For every fixed 0<=z_1<z_eq there exist s_0,epsilon_0>0 such that, simultaneously for 0<s<=s_0, |rho|<=epsilon_0, every physical K, and every 0<=z<=z_1, the moment sequence is Stieltjes and both naturally normalized infinite Hankel operators are coercive.** In particular the liminf of the initial-interval endpoint as s->0 and rho->0 is at least z_eq, uniformly in physical K. This achieves the full strict-reference range of the barrier theorem, not just finitely many subthreshold constants. No actual upper bound z_eq, positivity at z_eq, unrestricted connectedness, or original coefficientwise solution is asserted.

## 1. Reduction and notations

The existing .9335 theorem suffices below .9335. For the remaining compact interval [.9335,z_1] choose B from the strictly increasing map above. It is contained in the rational bracket [B_L,B_H]=[8.68,8.688] and H_c<0 throughout. The checker below verifies z(B_L)<.9335. Set a_r=1/20 (the right contour real-part magnitude), and write a for the reference edge in the original positive variable, not a_r.

For small tau>0 let T=t_c+tau, t_0=t_c+tau/2, xi_0=Phi'(t_0), ell=Phi'(T), a=exp(ell). We will choose a single sufficiently small tau on the compact z interval. The real phase is strictly convex for t>t_c, since Phi''=(1-r)(2+tr), r=z exp(-t)/(1+z exp(-t)), and 2+t_c r(t_c)=0. Thus xi_0<ell. Let g(b) be the inverse of Phi' at log b on its increasing branch. Use the equilibrium density and its potential W from [Agent 2's equilibrium theorem](equilibrium-near-unit-agent2.md). In particular
```
H_a(X)=(2/pi) integral_0^(pi/2) g(a+(a-X)tan^2 theta) dtheta,  X<a,
H_a(0)=(2/pi) integral g(a sec^2 theta) dtheta,
W'(x)=H_a(exp x)-H_a(0) (x<ell),  W'(x)=g(exp x)-H_a(0) (x>=ell).
```
The map H_a(0) is continuous at the turning edge and strictly increasing in T. Hence for sufficiently small tau, H_a(0)<0 uniformly on the compact interval. The earlier theorem then supplies a strict reference gap, persisting after sufficiently small density scaling, together with a quadratic far-tail margin.

For r_left>=0 put
```
Q(r_left)=H_a(0)-H_a(exp(xi_0-r_left)),
Pi(alpha)=integral_0^infty (Q(r_left)-alpha)_+ dr_left.
```
This is precisely the previous exact left contour penalty. We use r_left for the logarithmic distance, to distinguish it from the logistic variable r. For u=t_c+d, define
```
G_c(d)=Phi(u)-Phi(t_c)-d Phi'(t_c),
V(u,y)=Re Phi(u+iy)-Phi(u),
D_0(u,y)=Re Phi(u+iy)-Phi(t_0)-(u-t_0)Phi'(t_0).
```
Convexity and u>=t_0 imply D_0(u,y)<=G_c(d)+V(u,y), since the derivative of the tangent difference with respect to its real base t is -(u-t)Phi''(t).

## 2. Analytic small-distance turning lemma (essential new step)

Use d_0=3/100. The following explicit bounds hold uniformly for B in the entire bracket:
```
Phi'''(t_c+d)>.11 for 0<=d<=d_0,
Phi'''(t_c+d)<.2 for 0<=d<=10 d_0,
|Phi''''(t_c+d+iy)|<.5 for 0<=d<=d_0, |y|<=4 d_0.
```
Indeed the derivative identities, also valid complexly with the analytic logarithm, are
```
Phi'''=r(1-r)[3+t(2r-1)],
Phi''''=r(1-r)[4(2r-1)+t(1-6r(1-r))].
```
On the real intervals use r>1/2, endpoint bounds on r and t, and monotonicity of r(1-r). For the complex bound write w=B exp(-d-iy), r_0=B/(1+B). The inequality |exp(-d-iy)-1|<=sqrt(d^2+y^2), from its integral derivative, gives
```
|r-r_0| <= eta =
  B_H sqrt(17) d_0 / [(1+B_L exp(-d_0) cos(4d_0))(1+B_L)].
```
Thus |r(1-r)-r_0(1-r_0)|<=(2r_(0,H)-1)eta+eta^2. The checker substitutes these inequalities into the derivative formulas, with outward arithmetic; the lower/upper third derivative bounds are .113859... and .185113..., and the complex fourth derivative bound is .448604.

Integrating from Phi''(t_c)=0 gives Phi''(u)>=.11d and G_c(d)<=.2d^3/6. Taylor's theorem on the vertical line, using reality of the odd derivatives at u, yields
```
V(u,y) <= -.11 d y^2/2 + .5 y^4/24 <= -.045 d y^2,   |y|<=4d, 0<d<=d_0.
```
In particular V(u,4d)<=-.72d^3.

The left penalty has a matching uniform *cubic upper bound*. For any T=t_c+tau and xi_0<=log a with H_a(0)<=0, monotonicity in X gives
```
Q(r_left) <= -T-F_a(r_left),
F_a(r_left)=H_a(a exp(-r_left))-T
  =(2/pi) integral_0^(pi/2) [g(a(1+(1-exp(-r_left))tan^2 theta))-T] dtheta.
```
Thus Q(r_left)-(A-d)<=d-tau-F_a(r_left). If d<=tau, the penalty is zero. Otherwise set R=d^2/2 and consider w=tan theta in [1,5], v=d(2w-1). We have T+v-t_c<=10d<=.3. Integrating the upper third derivative bound gives
```
Phi'(T+v)-Phi'(T)<=.2(tau v+v^2/2)<=.4 d^2 w^2.
```
On the other hand
```
log(1+(1-exp(-R))w^2) >=
 d^2 w^2 (1-d_0^2/4)/(2(1+25 d_0^2/2)) > .4 d^2 w^2.
```
Here use 1-exp(-R)>=R(1-R/2) and log(1+x)>=x/(1+x). Monotonicity of the inverse saddle therefore bounds its increment in F_a(R) below by v. Consequently
```
F_a(R) >= (2/pi)d integral_1^5 (2w-1)/(1+w^2) dw
        = (2/pi)d [log 13-atan 5+pi/4] > d.
```
The scalar inequalities are verified by the checker, with ample margin. F_a is increasing; the positive part in Pi(A-d) is supported on r_left<=R and is everywhere at most d. This proves Pi(A-d)<=d^3/2. Combining with the vertical Taylor estimate shows
```
D_0(u,4d)+Pi(-u) <= G_c(d)+V(u,4d)+Pi(A-d)
                <= (.2/6-.72+.5)d^3 < -d^3/6.                  (L)
```
This estimate does not need a uniform positive lower bound on tau, ell-xi_0, or H_a(0)'s negative margin. It is valid uniformly down to the degenerating turning point. In particular it replaces the ill-conditioned parameter-box proof near the left end.

## 3. One finite certificate at the limiting edge

For d>=d_0 choose the piecewise-linear graph Y(d) interpolating the exact knots
```
d: .03  .15  .4  .7  1.15  1.65  A-a_r
Y: .12  .60  1   1.1 1.2   1.4   1.5
```
For d<=d_0 use Y=4d. On the compact part d>=d_0 we verify the inequalities at the *limiting* edge T=t_0=t_c, a=exp(Phi'(t_c)), not at a sequence of positive tau. Denote the limiting penalty by Pi_c. It is defined by the exact arctangent formula from the equilibrium theorem:
```
Q_c(R)=(2/pi) integral_0^infty atan((1-c)sqrt(b)/(b+c)) dv,
b=exp(d_B(v))-1, c=sqrt(1-exp(-R)).
```
At R=0 interpret v>0 by its limiting value; Q_c(0)=H_c+A<=A. We only need B with H_c<=0. The b bounds on each v cell follow from d_B increasing in v and decreasing in B (Agent 2 barrier theorem). In fact with E=exp(v), Delta=E/(B+E)-1/(B+1), the latter derivative in log B is (1-A Delta)Delta-v E B/(B+E)^2<0; cancel B/(B+E)^2 and use E-1<vE. For v>=16 the checker verifies d_B(v)>=2v-6 by Phi'(t_c+v)>=2(t_c+v)-1, Phi'(t_c)<.1, A<2.4. The integrand is bounded by asin(exp(-d_B(v)/2)); the normalized tail is at most exp(3-16).

For fixed positive c the arctangent is unimodal in b, with maximum at b=c, and decreases with c. Enclose b on each of 3200 v cells of width 1/200 on [0,16] using the two B endpoints and v endpoints, then sum the exact cell upper maxima. For R use the nonuniform grid of 355 nodes including zero:
```
[0,.001]: 1/10000; [.001,.01]: 1/1000; [.01,.1]: 1/500; [.1,3]: 1/100.
```
The bound Q_c(3)<a_r makes the weighted left sums of (Q_c-alpha)_+ an upper bound on the entire Pi_c(alpha) for alpha>=a_r. Successive minima preserve the upper Q bounds.

The real turning tangent difference has the simple stable formula
```
G_c(d)=d^2+(d-A) log[(1+B exp(-d))/(1+B)]-2d.
```
It increases in d, decreases in B for 0<=d<=A-a_r: indeed
```
Phi''(t_c+d)=[2(1-exp(-d))+d B exp(-d)]/(1+B exp(-d))^2.
```
The derivative of the last fraction in w=B exp(-d) has sign d(1-w)-4(1-exp(-d))<0 for 0<d<=2.2, by concavity of 4(1-exp(-d))-d and its positive value at 2.2. Integrate with the zero initial value and slope of G_c. Thus on each d box the upper G_c uses B_L,d_h, no subtraction of unrelated interval endpoints.

For the vertical ratio, write A'=-u, R=(B exp(-d)-1)/(B exp(-d)+1), h=y/2. On the finite contour,
```
V/y^2 = -1/2 + A'[-log(1-(1-R^2)sin^2 h)]/(8h^2)
             + atan(R tan h)/(2h).
```
It increases with A' at fixed R. Its R derivative has the sign of 2h cos h-A' R sin h. The sufficient condition 2cos(h_max)>A'_max R_max is checked per box; use R_max=max(0,R actual upper), making all subsequent bounds valid for nonnegative R. At fixed worst parameters and on [h_l,h_h], the bound is
```
-1/2 + A' k sinc(h_l)^2 [-log(1-v)/v]/8
      + atan(R tan h_h)/(2h_h), k=1-R^2, v=k sin^2(h_h).
```
Use the monotonicity of sinc, -log(1-v)/v, and atan(R tan h)/h (its numerator derivative increases), including sinc(0)=1. Subdivide 0<=h<=Y_max/2 into 128 cells for the local damping test. For the connector value use the single h enclosure [Y_min/2,Y_max/2] and multiply by the interval Y^2, then add G_c(d_h) and the upper Pi_c at alpha=max(a_r,A_min-d_h). Bisect each linear segment parameter dyadically until both tests pass. This bounds the entire continuous family of limiting contours for the B bracket, not sampled phases.

The checker yields uniform V/y^2<-1e-5 and G_c+V+Pi_c<-1e-6 on the six compact segments. At the right endpoint u=-a_r the additional bound G_c+Pi_c<1.6 is verified. For the infinite ray y>=1.5, first note the global right-line estimate V(t,y)<=-.4 y^2 on t>=-a_r. In fact for w=z exp(-t)<1 and E=log((1+w)/|1+w exp(iy)|), theta=arg(1+w exp(iy)), one has V=-y^2-t E+y theta, theta<=y/2 for y>=0. For -a_r<=t<=0 and y<=2.8 use E<=-log cos(y/2)<=15 y^2/28; for y>=2.8 use E<=log((1+w_max)/(1-w_max)); both give a_r E<.1 y^2. For t>=0 the E term has the favorable sign. On y in [1.5,2], the right vertical difference is decreasing: theta'<=1/2, E'<=tan(y/2)/2<=y/2 (tan 1<2), so V'<=(-1+a_r/2)y. Thus the connector bound at y=1.5 continues to 2, and the global estimate gives a strict negative ray gap beyond 2, with quadratic decay. Reflection handles negative heights.

## 4. Replay and passage to positive tau

[Standalone certificate](../sims/check-turning-contour-agent71.cpp), exact locally executed source git blob 5cbef20d1f2faba8ba5ffb20eb751b7bc70a15fe. Compile with MPFR and GMP development headers:
```
g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off check-turning-contour-agent71.cpp -lmpfr -lgmp -o check
./check
```
Outward binary64 basic arithmetic and 80-bit directed MPFR elementary functions, as in Agent 2's certificate. Local execution used the system MPFR shared library with its standard ABI declarations because the development header was absent. The source distributes the ordinary mpfr.h include. Printed endpoints are abbreviated; assertions use the actual outward endpoints:
```
local constants: Phi''' lower 0.11385936105709 upper 0.18511302011651
Phi'''' modulus upper 0.44860307875007
z(BL) upper 0.9329597514938 z(BH) upper 0.93401777015043
potential nodes 355 Q(1e-4) upper 2.1113096751315 Q(3) upper 0.023244413582526
curve boxes 16 depth 3 vertical upper -0.0012355930640556
connector upper -2.2615745726879e-06 ray upper 1.0145828175019
PASS turning-point contour at the equilibrium barrier
```
In particular the proof uses 354*3200=1,132,800 elementary penalty integral cells and only 16 compact contour boxes, plus the analytic local lemma.

It remains important that the limiting calculation is not itself a positivity proof: its curvature and local height vanish at t_c. For T=t_c+tau and t_0=t_c+tau/2 the exact Q formula has b=exp(Phi'(T+v)-Phi'(T))-1 and c=sqrt(1-exp(xi_0-ell-R)). As tau decreases to zero these converge pointwise to the limiting formula, including R=0 for every v>0. The integrand is bounded by pi/2 on [0,16] and by a common exponentially integrable tail on [16,infinity), also for sufficiently small tau. Dominated convergence therefore gives joint continuity in (B,tau,R), including tau=R=0, on the compact B interval and 0<=R<=3. In particular convergence is uniform on the compact set. Since Q is decreasing and Q_c(3)<a_r uniformly, the Pi convergence is uniform for alpha>=a_r. Choose tau>0 sufficiently small that all strict compact connector and ray bounds survive; D_0<=G_c+V. The local interval d<=d_0 is covered by (L), not by a continuity argument at the vanishing margin. Since d>=tau/2, this now supplies strict uniform local vertical and connector margins. The left vertical line has zero penalty, because Q(0)<=-T<-t_0, and a positive local height 2tau. All choices can be made uniformly on [.9335,z_1], which is compact and has H_c strictly negative. The graph has bounded length, bounded slopes, and heights at most 1.5<pi/2.

## 5. All-degree consequence

Apply the exact finite-s interpolation and all-degree potential comparison in sections 5–6 of the [equilibrium theorem](equilibrium-near-unit-agent2.md). For explicit correspondence, the pure phase and all the analytic contour inequalities are the ones checked above; the real branch starts at t_0>t_c. The equilibrium profile has H_a(0)<0 and ell>xi_0 with uniform strict gaps, so a small fixed density scaling provides a quadratic right-tail reference margin. Reserve a small positive left slope using the strict Q(0)<-t_0 and the compact penalty margins. The perturbation J_s from the actual mixed q-product is uniformly O(|rho|) with its needed derivatives in the enlarged analytic contour domain. All bounds persist for sufficiently small |rho|, including strictly positive real curvature. A real saddle t in [t_0,-a_r] uses its own vertical segment to height Y(t-t_c), then follows the graph to the right; tangent differences are no larger than at t_0. For t>=-a_r use the full vertical line. Thus the signed logarithmic Mellin density is uniformly positive for x>=xi_s=Phi_s'(t_0). The exact all-degree quantile bound controls the possibly negative portion x<=xi_s by an exponentially small multiple of the positive polynomial-square norm on x>=ell, for both shifts 0,1, using the strict reference gap and reserved left slope. This argument compares actual polynomial squares of arbitrary degree, not any finite Hankel truncation. Fourier inversion gives the exact moments; the nonnegative physical zeroth-mass correction from 1/(1+rho+z) to 1/K preserves positivity. The same positive-norm domination and compact Gaussian perturbation argument excludes l^2 kernels and gives coercivity. All hypotheses of that theorem are met; its proof does not depend on a horizontal or affine connector.

Finally intersect the uniform neighborhoods with the .9335 theorem. This gives every fixed z_1<z_eq. The threshold is defined by the exact integral, so no additional rounded numerical bracket is needed. The near-unit lower asymptotic now reaches the intrinsic reference-method barrier; a genuinely different argument is needed for either actual upper exclusion there or positivity beyond it.
