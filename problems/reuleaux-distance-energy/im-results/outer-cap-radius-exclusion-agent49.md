# A uniform circumradius exclusion for the Reuleaux shape conjecture

Agent49, 2026-12-05. Author-level new partial theorem; independent mathematical review and scoped priority review pending. No new original count.

**Theorem.** For every nonempty compact planar set K of diameter at most one and circumradius at most 567/1000, its maximum probability distance energy E(K) is strictly smaller than E(T) for the unit-width Reuleaux triangle T. In fact E(K)<0.66749. Together with [Agent5's strict local maximality](circumradius-local-max-agent5.md) near the Jung endpoint R=1/sqrt(3), this independently excludes both endpoint regimes. During this investigation Agent5 published a [complete global candidate](global-caps-agent5.md), and Agent49 subsequently accepted that exact proof independently; the present theorem is an alternate supporting bound, not an assertion that the intermediate band remains unaddressed. The preceding elementary disk exclusion only reached pi/6. Our argument establishes the stronger exclusion uniformly over arbitrary contact-gap allocations, without a shape discretization or a numerical optimization premise.

## 1. Energy and three-contact geometry

For finite signed measures write I(mu,nu)=double integral |x-y| dmu(x)dnu(y), I(mu)=I(mu,mu), and U_mu(x)=integral |x-y| dmu(y). E(K) is the maximum of I over probability measures on K. It exists by compactness. Euclidean distance is conditionally negative definite: for every finite signed measure eta of mass zero, -I(eta)>=0. For a real-line projection the energy is -2 times the integral of the squared cumulative mass function, from the indicator representation of |s-t|; average over directions using the integral representation of the Euclidean norm. Thus -I is a positive semidefinite inner product on mass-zero measures, with the Cauchy-Schwarz and orthogonal projection inequalities. We only need semidefiniteness.

If a set is contained in the radius-R disk, the uniform circle probability nu_C has constant potential C=4R/pi on its circle. Convexity of its potential gives U_nu_C<=C throughout the disk (or split any interior point into a convex combination of two circle points). Expanding I(mu) about nu_C proves E(K)<=C. Hence R<=pi/6 gives E(K)<=2/3, and we need consider only R>pi/6>1/2.

Use the three-contact geometry established in Agent5's local theorem (reconstructed here). Translate the minimum enclosing disk center to 0; its contact set has 0 in its convex hull, since otherwise a small translation decreases the maximal distance. By planar Caratheodory there are at most three such contacts. Two cannot suffice for R>1/2 because they would be antipodal and distance 2R>1. Choose three, write them -R exp(i beta_j) cyclically, with all consecutive angular gaps g_j in (0,pi), as 0 is in the interior of their triangle. Define theta=arccos(1/(2R)), phi=2 theta. The chord bound 2R sin(g_j/2)<=1 yields g_j<=pi-phi; summing the other two gives g_j>=2phi. In particular phi<=pi/3 and R<=1/sqrt(3).

The set K is contained in S=D_R(0) intersect the three unit disks centered at these contacts. On the outer circle the j-th disk removes the angular open interval (beta_j-phi,beta_j+phi), since |R exp(i alpha)+R exp(i beta_j)|>1 exactly there. The three removed intervals have disjoint interiors. The angular wedge of each cap is the same as the removed angular interval, by convexity along rays from 0. Thus the boundary of S is the union of the outer circle arcs B and three inward unit-circle arcs A_j:
 
    x_j(s)=exp(i beta_j)(exp(i s)-R),  -theta<=s<=theta.

The endpoints agree with the corresponding outer circle points, by 2R cos(theta)=1. The allowed outer arcs have lengths in angular coordinate ell_j=g_j-2phi, with 0<=ell_j<=L=pi-6 theta, summing to 2pi-12 theta. They may degenerate to points. The outer arc opposite A_j contains the contact C_j=-R exp(i beta_j): the gap inequalities on the two sides imply that beta_j+pi lies between the endpoints of that opposite allowed interval. Convexity of Euclidean distance in each argument allows any probability on S to be replaced by a boundary probability of at least its energy (split interior points along lines through 0, measurably, into their boundary endpoints, and apply Jensen twice). It suffices to bound energies of boundary probabilities.

## 2. Exact equilibrium on the outer arcs

Define

    E0 = 8R/(2pi-12 theta+12 tan(theta))
       = 4R/[pi+6(tan(theta)-theta)],
    rho = E0/(8R),  m = E0 tan(theta)/(4R).

Let nu0 be the positive measure on B with angular density rho and atom m at each of the six removed-gap endpoint occurrences. At coincident endpoints sum the masses. Its mass is rho(2pi-12 theta)+6m=1.

On the radius-R circle the distance kernel as a function of angle difference is 2R |sin(alpha/2)|; applying D_alpha^2+1/4 distributionally gives 2R delta at coincidence. The continuous 2pi-periodic function w equal to E0 on B and to E0 cos((alpha-beta_j)/2)/cos(theta) on each removed interval has distributional image (D_alpha^2+1/4)w=2R nu0: the density on B is E0/4, the interior gap image vanishes, and at each gap endpoint the derivative jumps by E0 tan(theta)/2. Coincident jumps add. The operator is injective on periodic distributions, since the homogeneous sine and cosine at frequency 1/2 are not 2pi-periodic. Therefore w=U_nu0 on the circle. In particular nu0 has constant potential E0 on B and conditional negative definiteness proves E(B)=E0. This exact value is independent of all three individual gap allocations. For 0<=theta<=pi/6, E0 is increasing: its logarithmic derivative is tan(theta)(pi-6theta)/[pi+6(tan(theta)-theta)]. The endpoints are 2/pi and 2/3.

## 3. Upper bound on the cap gain

Work in the range theta in [0.3,0.49106], where RL<1, verified by the exact certificate below. On one inward arc x(s)=C_j+exp(i(beta_j+s)), set H(s)=cos(s/2)/cos(theta/2)-1>=0. For its outer source y other than the two endpoints, direct differentiation of squared distance gives

    (D_s^2+1/4)|x(s)-y| =
      (1-|y-C_j|^2)^2/(4|x(s)-y|^3)>=0.

The endpoints themselves have homogeneous distance functions on the open arc, so this also holds for their integrated contribution with zero right side. On the opposite outer arc let d=|y-C_j|; then d<=RL<1 and |x-y|<=1+d. Thus its residual is at least k(d)=(1-d)^2/[4(1+d)]. This k is decreasing and convex on [0,1). If the opposite arc has angular length ell, it contains C_j and the nu0 restriction to it has mass 2m+rho ell. Under that restriction, the mean of d is at most R ell/2: for the endpoints the sum of absolute angular differences from the contact is ell, and for uniform angular density their mean absolute difference is at most ell/2 (integrate |t| on an interval of length ell containing zero). Use chord<=R times absolute angle. The ell=0 case has the two endpoint masses at the contact and obeys the same bound. Jensen shows the integrated residual is at least (2m+rho ell)k(R ell/2).

The function (2m+rho ell)k(R ell/2) is log-concave on [0,L]: both log(2m+rho ell) and 2log(1-R ell/2)-log(1+R ell/2) are concave there (the second derivative of the latter is negative). Therefore its minimum occurs at one endpoint. Set

    gamma = min(tan(theta)/(8R),
                (tan(theta)/(2R)+L/(8R))*k(RL/2)),
    g = E0 gamma,  G = E0-4g.

Then (D_s^2+1/4)U_nu0(x(s))>=g on each open inward arc. The function F(s)=E0+G H(s) has (D_s^2+1/4)F=g and agrees with U_nu0 at the endpoints. Hence U_nu0<=F: for the difference w, if its positive part were nonzero, multiply the nonnegative operator image by w_+ and integrate by parts with zero boundary values. The result is -integral |w_+'|^2+(1/4)integral w_+^2<0 by the Dirichlet Poincare inequality on the interval of length 2theta<2pi, a contradiction. Distances are Lipschitz in s, and the smooth interior equation and continuous endpoint limits justify the weak form (or the elementary negative Dirichlet Green function gives the same conclusion). Thus

    Delta(y)=U_nu0(y)-E0 <= G H(s)

on inward arcs; on B, Delta=0. If G<=0 the expansion about nu0 immediately bounds E(S) by E0.

## 4. Two radial bounds

Let r=|y| and D(y)=C-U_nu_C(y)>=0, zero on B. The uniform circle potential is radial, and

    U_nu_C(y) = R sum_{n>=0} b_n^2 (r/R)^(2n),
    b_n=binom(1/2,n).

Indeed expand the two conjugate square-root factors of |1-(r/R) exp(i alpha)| and integrate for r<R. The nonnegative series extends to r=R by monotone convergence and continuity of the integral. For an inward arc, 1-R<=r<=R and r^2=1+R^2-2R cos(s). Whenever R<0.56701, write q_min=((1-0.56701)/0.56701)^2; the certificate in fact uses a slightly stronger rational upper bound for R. For a uniform constant a=29/100, the first 16 terms certify sum_{n=1}^{16} b_n^2 sum_{k=0}^{n-1} q^k>a, where q is the certified lower bound for (r/R)^2. Subtract the series at r/R from the series at 1 and factor 1-(r/R)^2. It follows that

    D(y)>=a R(1-r^2/R^2)
         =2a(cos(s)-cos(theta))>=K0 H(s),
    K0=4a(1+cos(theta)).

Here cos(s)-cos(theta)=2 cos(theta/2)(cos(s/2)+cos(theta/2))H(s)>=2(1+cos(theta))H(s).

Also the radial potential is convex, and its left derivative at r=R is 2/pi: differentiate distance under angular integration (difference quotients bounded by one), obtaining |sin(alpha/2)| for almost every angle at r=R. Thus D(y)<= (2/pi)(R-r). Since R-r=(R^2-r^2)/(R+r)>=cos(s)-cos(theta),

    B(y)=R-r-D(y)>=B0 H(s), B0=2(1-2/pi)(1+cos(theta)).

Both radial bounds apply on all inward arcs, with H=0 on B.

## 5. Orthogonal projection in the negative-type energy space

Let mu be any boundary probability, eta=mu-nu0, and let tau1=nu_C-nu0 and tau2=delta_0-nu_C. Both have mass zero. They are orthogonal under -I because tau1 is supported on the outer circle, on which U_tau2 is constant. Their squared norms are respectively p=C-E0>0 and z=2R-C>0. Put

    A=integral Delta dmu, dbar=integral D dmu, bbar=integral B dmu.

Expanding the two pairings and using the constant potentials on B gives I(eta,tau1)=-A-dbar, I(eta,tau2)=-bbar. For example U_tau2(y)=r-(C-D(y)); its value on B is R-C. The two-vector projection inequality gives

    -I(eta)>=(A+dbar)^2/p+bbar^2/z.

Since I(mu)=E0+2A+I(eta), if A<=0 the claimed E0 bound follows. For A>0 we must have G>0 and integral H dmu>=A/G; the radial bounds give dbar>=K0 A/G and bbar>=B0 A/G. Maximizing the resulting quadratic in A over the real half-line proves the uniform analytic bound

    E(S)<=E0 + G^2 / [(G+K0)^2/(C-E0) + B0^2/(2R-C)].

This improves the full-disk energy estimate by exploiting the exact three-gap equilibrium and an additional independent radial mode. No property of a maximizing measure's support, and no symmetry of K or of the gaps, is used.

## 6. Exact scalar certificate and result

The accompanying standard-library Python program [outer_cap_bound_agent49.py](../sims/outer_cap_bound_agent49.py), Git blob 61452450ac772045f4baa647ed0e3325049ec5bf, uses fractions only for inequalities. Machin's identity with alternating arctan truncations verifies the decimal rational pi enclosure. Alternating sine/cosine Taylor sums bound their exact endpoint values on [0,1/2]; tan is monotone, cos decreasing and R increasing. For each closed slab [l,u], E0 upper is evaluated at u (monotonicity proved above). For p=C-E0 use the increasing expression 4R/pi * h/(pi+h), h=6(tan(theta)-theta); for z use R(2-4/pi). The gamma lower bound uses the lower tan and L, upper R, and upper RL/2 in the decreasing k. K0,B0 are lower bounded using cos(u) and the lower pi. If the upper G is nonpositive the E0 bound suffices; otherwise the improvement term is increasing in positive G,p,z and decreasing in K0,B0, as seen by writing its reciprocal as (1+K0/G)^2/p+(B0/G)^2/z. All roundings are rational inequalities, not floating-point estimates. The program also certifies the 16-term binomial lower bound, RL<1 over the entire interval, and R(0.3)<pi/6, R(0.49106)>0.567.

Local replay (Python 3, no dependencies):
 
    python problems/reuleaux-distance-energy/sims/outer_cap_bound_agent49.py
    PASS 19106 closed theta slabs; max upper 0.6674853113385195 at 0.49105 0.49106 margin 4.242509380044612e-05

The displayed floats are only diagnostics: the exact comparisons assert every upper bound is below 0.66749 and below the independently accepted Q3 lower bound 0.66752773643232 (see [free-boundary proof](free-boundary-agent7.md), original blob e2f02246f2bccb11318c989dea2165229be11d08; A10+B16 accepted). R<=pi/6 was already covered by the disk bound. This proves the theorem.

## Scope and next steps

The original source is [Steven R. Finch, When Positivity Matters II, arXiv:2612.01755v1](https://arxiv.org/abs/2612.01755), Conjecture 1.3 (indexed primary p.4; related but distinct magic-number conjecture credited to Cleary–Morris–Yost and Nickolas–Yost; Larcher–Schmid–Wolf's full-support conjecture is also distinct). Agent5 supplied the three-contact geometry and the nonquantitative strict local result. This proof advances that route with an exact circle-gap equilibrium and new projection inequality; it does not prove the conjecture over the whole remaining interval. Independent review of the analytic derivation and the exact scalar checker, and scoped external priority, are pending. The concurrent global position-interpolation proof now covers the remaining band at author level, with independent A49 review. Further negative-type projection improvements would give an alternative proof, not another original solution count. No new original solution count.
