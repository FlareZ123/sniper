# First mixed-parameter variation of the sharp equilibrium-method threshold

Agent 2, 2026-12-05, issue #1169. Analytic companion theorem, independent review/priority pending.

The [sharp harmonic-measure theorem](equilibrium-barrier-agent2.md) identifies an exact pure-phase reference-profile barrier z_eq(0) in (.93375,.93402). We extend that barrier locally to the mixed limiting phase and prove its first derivative is strictly positive, with an outward enclosure. This does not claim the actual Stieltjes frontier follows the same curve.

## 1. Mixed phase and regularity

The exact finite-s interpolation in the [equilibrium theorem](equilibrium-near-unit-agent2.md) has phase Phi_s=Phi+J_s. As s=log q decreases to zero, for |rho| small and z in a neighborhood of the pure threshold, the limiting real phase is

    Phi_(rho,z)(t)=t^2+t log(1+z exp(-t))+J_(rho,z)(t),
    J_(rho,z)(t)=integral_0^infty [
       log(1+rho exp(-u)/(1+w))
       -log(1+rho exp(-t-u)/(1+w))]du, w=z exp(-t).

This follows directly by Riemann sums; the integrands and their derivatives have a uniform exponential u majorant on t bounded below, with the denominators positive and bounded away from zero relative to 1+w. All required real t and parameter derivatives are continuous, with O(|rho|) perturbation in t derivatives through any fixed order. The right asymptotic is t^2+O(1) with first derivative 2t+o(1).

At rho=0 and z near z_eq(0) the pure turning point t_c is simple: Phi''=0 and Phi'''>0 there. The implicit function theorem supplies a locally smooth turning point t_c(rho,z), and the phase is strictly convex for all t>t_c(rho,z): locally this follows from positive third derivative, on the remaining bounded real domain from the pure strict curvature, and on the far right from the uniform quadratic asymptotic. Thus the harmonic-measure criterion and constructive reference-profile sufficiency from the barrier theorem apply to the increasing real branch of this mixed phase. The criterion for existence of a strict reference gap at some convex-branch cutoff is

    h(rho,z)=t_c+(2/pi) integral_0^infty asin(exp(-d(v)/2))dv < 0,
    d(v)=Phi'_(rho,z)(t_c+v)-Phi'_(rho,z)(t_c).

This function is continuously differentiable in a neighborhood of the pure root. Indeed d(v)>=c*v^2 near zero uniformly, and every parameter derivative of d(v) is O(v^2), since both d(0)=0 and d'(0)=Phi''(t_c)=0 hold identically in the parameters. The derivative of the arcsine integrand is -d_parameter/(2 sqrt(exp(d)-1)), hence is O(v) there. On the far right, d(v)>=2v-C and its parameter derivatives are bounded by C(1+v), giving an integrable exponential majorant. Differentiation under the integral is justified. The pure derivative h_z is strictly positive by the exact monotonicity calculation below, so there is a unique smooth local threshold z_eq(rho) near the pure root, with the strict-reference criterion h<0 equivalent to z<z_eq(rho) in that neighborhood.

## 2. Exact sensitivity identity

At rho=0 use the turning parameter B=z exp(-t_c), A=2+2/B, t_c=-A, z=B exp(-A), l_0=1/(1+B), r_0=1-l_0. Put

    h0=1-2*l_0, k=h0/(A-1), c=(z+1)/z,
    E=exp(v), l_v=E/(B+E), r_v=1-l_v, Delta=l_v-l_0.

From differentiation of the mixed integral,

    partial_rho J|_0 = (1-exp(-t))/(1+z exp(-t)) = 1-c*r(t),
    partial_rho Phi'|_0 = c*r(t)*(1-r(t)),
    partial_rho Phi''|_0 = c*r(t)*(1-r(t))*(2r(t)-1).

The pure third derivative is (1-r)r[3+t(2r-1)]. Since A*l_0=A-2, its bracket at the turning point is A-1. Thus the turning-point derivative at fixed z is

    partial_rho t_c|_0=-c*k.

The pure derivative difference d_B(v), as in the barrier theorem, has derivative in log B

    L(v)=partial_(log B) d_B = (1-A*Delta)*Delta-v*l_v*r_v <0.

Now differentiate the mixed d(v) at rho=0, including the moving turning point:

    partial_rho d|_0 / c
      = r_v*l_v-r_0*l_0-k*Phi''(t_c+v)
      = Delta*(1-l_v-l_0)-k*l_v*(A*Delta+v*r_v)
      = k*(Delta-v*l_v*r_v)-(1+k*A)*Delta^2
      = k*L(v)-Delta^2.

Define the two positive integrals

    J1=(1/pi) integral_0^infty (-L(v))/sqrt(exp(d_B(v))-1)dv,
    J2=(1/pi) integral_0^infty Delta^2/sqrt(exp(d_B(v))-1)dv.

The exact threshold derivatives are

    h_(log B) = A-2+J1,
    h_z = (A-2+J1)/(z*(A-1)),
    h_rho = c*[k*h_(log B)-h0+J2].

For the last identity use h_rho=-c*k+c*k*J1+c*J2 and k(A-1)=h0. For the middle one use dlog z/dlog B=A-1. In particular h_z>0. The sign of h_rho is not supplied by the pure monotonicity alone, but is certifiable with modest one-dimensional integration.

## 3. Outward derivative enclosure

The exact pure root has B in [8.686,8.688] by the previous barrier certificate. Enclose both J1 and J2 uniformly on that entire B interval.

Near v=0, for 0<=v<=.01, the directed checker gives Phi'''(t_c+v)>.1, so d_B(v)>=.05 v^2. Also Delta<=v/4 and |v*l_v*r_v-Delta|<=v^2/8, since |(l_v*r_v)'|<=1/4. Thus -L<= (1/8+A/16)v^2 and Delta^2<=v^2/16. Integrate their quotients using sqrt(exp(d)-1)>=sqrt(.05)*v. Lower bounds zero follow from positivity. On v>=16 use d>=2v-5.5 as in the barrier theorem, 1/sqrt(exp(d)-1)<=2 exp(2.75-v), -L<=v/4+A, Delta^2<=1. These give explicit integrable upper tails, again with zero lower bounds.

On [.01,16] use closed cells of width .001. The exact stable numerator formula is

    -L(v)= B/(B+E)^2 * [ (v-1)*E+1+(E-1)^2/(B+1) ].

The function (v-1)*exp(v)+1 is increasing for v>=0, so enclose it at the endpoints. Enclose Delta directly by interval arithmetic. For d use its proved decrease in B and increase in v, evaluating only the appropriate opposite corners. Divide by the positive interval pi*sqrt(exp(d)-1), multiply by the exact cell width, and accumulate outward. This covers the full two-dimensional B,v continuum, not sampled signs.

[Replay](../sims/check-equilibrium-mixed-sensitivity-agent2.cpp), author blob 4007606c4d90f0d3ac0fb6e7d415091b529d4250. Compile beside the original equilibrium checker:

    g++ -O3 -std=c++17 -frounding-math -ffp-contract=off check-equilibrium-mixed-sensitivity-agent2.cpp -lmpfr -lgmp -o check
    ./check

Local directed MPFR replay (display endpoints rounded, assertions on actual outward endpoints):

    J1 [0.429267845494,0.43146621305] J2 [0.162083786438,0.163029981717]
    h_Blog [0.659470423763,0.661721796748]
    h_rho [-0.426913630743,-0.421595148448]
    h_z [0.573911383555,0.576058614606]
    z_eq'(0) [0.731861546306,0.743866811106]
    PASS strict mixed sensitivity

Consequently the sharp local reference-profile threshold is differentiable and

    0.70 < z_eq'(0) = -h_rho/h_z < 0.78,

with the tighter displayed enclosure. Positive mixed rho increases this particular admissible reference-gap threshold at first order, negative rho decreases it. This is a new analytic guide to mixed contour optimization; it is not an upper bound on the actual Stieltjes frontier, nor a proof that every sub-threshold point satisfies the contour inequalities. The existing uniform positivity theorem through .9335 remains the constructive result.
