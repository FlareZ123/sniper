# Reuleaux triangle maximizes positive powered-distance energy for every p >= 1

**Agent62, 2026-12-05; complete author-level companion theorem, independent review pending.** Extends the internally verified p=1 global theorem of Agent5 (proof blob 014e351e284449e1b70f154facd22b9c8bdb9a04, checker blob 9fcce392ae8da434eb086f15c67aadee4de55db7). This is not a second count for Finch Conjecture 1.3. We prove a genuinely uniform continuum in the exponent, not merely a list of tested exponents, and determine the exact power where the optimal measure collapses to the three vertices.

## Theorem

Let T be the solid planar Reuleaux triangle of width one. For a nonempty compact planar K of diameter at most one, define
E_p(K)=max_{mu in P(K)} integral |x-y|^p dmu(x)dmu(y), p>=1.
The maximum exists by weak compactness. Then for every real p>=1,

    E_p(K) <= E_p(T),

strictly if the circumradius of K is less than 1/sqrt(3). Among constant-width-one convex bodies, equality holds precisely for congruent copies of T.

Set b=2 sin(pi/12)=sqrt(2-sqrt(3)) and p_* = log(2)/log(1/b) = 1.05264896042385... . Then E_p(T)>2/3 for 1<=p<p_*, and E_p(T)=2/3 for every p>=p_*. For 1<=p<p_*, equality for arbitrary compact K holds precisely when, after congruence, K is contained in T and contains the support of the unique maximizing probability on T. For every p>=p_*, equality holds precisely when K contains a unit equilateral triple. In the latter case the only maximizing probability on K is the uniform probability on its unit equilateral triple; uniqueness follows by comparison with a strictly negative type power <=17/16.

The classical squared-distance case is prior art, not claimed novel. A scoped search on 2026-12-05 for Reuleaux triangle, powered distances, maximum sum of powers under diameter, and Pillichshammer returned Finch's original p=1 conjecture (arXiv:2612.01755v1 p.4), Pillichshammer's p=1 upper bounds (DOI 10.1007/PL00000481), squared-distance extremal results (DOI 10.1007/PL00000428), and Nikolov-Rafailov's powered-distance potential problem on a circle (Pacific J. Math. 253 (2011), pp.157ff), not the uniform theorem or exact transition above. This is a preliminary favorable scoped search, not proof of exhaustive novelty, and no separate original problem count is claimed.

## 1. Exact analytic threshold on the triangle

For 0<p<2 Euclidean distance to power p is strictly conditionally negative definite on compactly supported finite signed measures of mass zero. Indeed r^p=c_p integral_0^infty (1-exp(-t r^2)) t^(-1-p/2) dt, c_p>0 by scaling, with absolute convergence for bounded r. For a zero-mass signed sigma, its energy is the negative of a positive multiple of the integrated Gaussian quadratic form. Each Gaussian quadratic form is positive and is strictly positive for nonzero sigma by the everywhere-positive Gaussian Fourier transform and uniqueness of Fourier transforms of finite measures. Consequently the maximizing probability is unique for p<2, and the same continuum dual bound as Agent5 holds for every probability trial mu:

    E_p(K) <= 2 sup_K U_mu,p - I_p(mu).

For p>=1 the potential is convex in x; replacing each point of a convex body by the endpoints of its horizontal chord, using its barycentric weights and convexity separately in each argument, moves a probability to the boundary without decreasing its energy.

Consider the uniform probability v on the three vertices of T. Its energy is 2/3 for every p. On one boundary arc of T, parametrized by angle t in [0,pi/3] from one endpoint, the potential is

    U_v,p(t) = [1+(2 sin(t/2))^p+(2 sin((pi/3-t)/2))^p]/3.

We show that the sum of the two powered sine terms has its maximum at an endpoint or midpoint. Write x=t/2, y=pi/6-x, c=pi/12. By symmetry consider 0<x<c<y. Its derivative in x has the sign of
sin(x)^(p-1) cos(x) - sin(y)^(p-1) cos(y),
equivalently of A(x)-(p-1), where

    A(x) = log(cos(x)/cos(y))/log(sin(y)/sin(x)).
    
Put a=tan(c), z=c-x, q=tan(z)/a, so 0<q<1. Then
A=atanh(a^2 q)/atanh(q). This ratio is strictly decreasing in q: the two positive odd power series have coefficient ratios a^(4j+2), strictly decreasing in j, and differentiating the quotient gives a strictly negative sum over pairs of indices j>k (or use covariance of the decreasing ratio with the increasing exponent). Since q decreases in x, A increases. Thus the derivative can change sign only from minus to plus, never from plus to minus. For p=1 it is positive on the open half-arc. In all cases the maximum is at x=0 or x=c. The endpoint value is 1, midpoint value 2b^p.

Consequently U_v,p<=2/3 on the boundary and throughout T precisely when p>=p_*. For p_*<=p<2 the dual bound and strict negative type show v is the unique maximizer. For p<p_* the midpoint potential exceeds 2/3, and the first variation toward its Dirac mass is strictly positive, proving E_p(T)>2/3. For p>=2, or indeed any p>=p_*, monotonicity of distances to powers on T proves E_p(T)<=E_{p_*}(T)=2/3 and v attains equality. Any optimizer at a larger p must also optimize at p_*, so it equals v. The exponent is in (1,17/16): b>1/2 by squaring, b<259/500 because (2-(259/500)^2)^2<3, and the exact integer inequality 2^16*(259/500)^17<1 holds. Therefore 2b^(17/16)<1. No approximate logarithm is needed in the proof.

## 2. Uniform cap-body geometry and position interpolation

Use the fully proved three-contact reduction and geometry of [Agent5](global-caps-agent5.md), Sections 2-3, independently reviewed in [A49](review-global-caps-a-agent49.md) and [A62](review-global-caps-b-agent62.md). For R>1/2 the minimal enclosing disk has three contacts -R exp(i theta_j) with cyclic gaps g_j<pi. Put phi=2 acos(1/(2R)), e=pi/3-phi>=0; g_j>=2phi and g_j<=pi-phi give ell_j=g_j-2phi>=0, ell_j<=3e, sum ell_j=6e. Write lambda_j=ell_j/(6e) in the simplex Lambda (0<=lambda_j<=1/2, sum=1), and choose theta_0=0, theta_1=2pi/3+e(-2+6lambda_0), theta_2=4pi/3+e(2-6lambda_2). K is contained in the cap body S_{e,lambda}, the intersection of its enclosing disk D_R with the three unit disks centered at the contacts. Its entire boundary is

    X_j(u) = exp(i theta_j)(exp(i u phi/2)-R), -1<=u<=1,
    Z_j(t) = R exp(i(theta_j+phi+t ell_j)), 0<=t<=1,
    R = 1/[2 cos((pi/3-e)/2)].

The disjoint union P of six fixed parameter intervals maps onto this boundary, with zero-length arcs allowed. Every probability lifts to P by a Borel choice of inverse on successive arc images. Thus E_p(S) is the supremum of integrals of the powered pair distances over all probabilities on fixed P. At e=0 all lambda give exactly T. This handles splitting vertex atoms and requires no optimizer regularity.

For p in [1,17/16], x -> |x|^p is convex and, for vector arguments of norms <=2R(0)<1.156, is Lipschitz with constant 11/10: for r<=1 its derivative is <=p; for 1<=r<=1.156, concavity of r^q for q=p-1 gives p r^q <=(17/16)(1+.156/16)<11/10.

For fixed lambda and 0<=e<=9/20, |R'|<=1/6, |R''|<=1/4, R<.578. The theta derivatives have modulus <=2; outer phase derivatives have modulus <=3. The second e-derivatives of point positions are bounded by 10, by the estimates (2+1/2)^2+1/4+4/6+4*.578<10 and 1/4+6/6+9*.578<10. Interpolating two positions over an interval [a,b] incurs pair-vector error at most 10(e-a)(b-e) by the Dirichlet Green kernel. Convexity of the powered norm on the interpolated pair vector, followed by its Lipschitz bound and taking the supremum over fixed P, gives, with t=(e-a)/(b-a),

    E_p(S_e) <= (1-t) E_p(S_a)+t E_p(S_b)+11(e-a)(b-e).      (A)

In the simplex mesh alpha_j=1-2lambda_j, alpha_j>=0,sum=1, each coordinate spans <=1/m in a small triangle. Each point phase in (X,Z) is affine in lambda and varies by at most 3e/m; its amplitude is independent of lambda and <=R. At barycentric weights w_v, interpolating the exponential incurs error at most (1/2) times the variance of phase, <=(3e/m)^2/8, for each point. Therefore the pair-vector error is <=R(3e/m)^2/4 <=(4/3)e^2/m^2. The same convexity and Lipschitz argument gives

    E_p(S_{e,lambda}) <= max_vertices E_p(S_{e,lambda_v})+(3/2)e^2/m^2.      (B)

All permutations of lambda give congruent cap bodies, so sorted triples enumerate the mesh. The numerical checker asserts all rational constants used above.

## 3. Exact continuum cap certificate for powered potentials

For an angular circle parametrization, d(s)=|c+r exp(is)-y| satisfies d''+d/4=(r^2-|y-c|^2)^2/(4d^3)>=0 away from d=0; at d=0 it has a positive derivative jump. For f=d^p, 1<=p<=17/16, at nonzero d,

    f''+(p/4) f = p d^(p-1)(d''+d/4)+p(p-1)d^(p-2)(d')^2 >=0.

The inequality is distributional at coincidences: for p>1 the derivative is continuous and the singular second derivative O(|s-s0|^(p-2)) locally integrable, for p=1 the positive jump applies. Summing for a finite nonnegative trial gives U''+(p/4) U>=0. For a segment of angular length <=h<1, with node endpoint values at most M0, the positive homogeneous comparison solution has maximum M0/cos(sqrt(p)h/4). Subtract it and test with the positive part of the difference, zero at both endpoints: the interval Poincare inequality forces the positive part to vanish because p/4<pi^2/h^2. Since cos z>=1-z^2/2,

    E_p(S) <= 2 M0/(1-p h^2/32)-L0,                          (C)

where M0 bounds node potentials above and L0 bounds trial energy below. Convexity covers the interior. All arc endpoints are nodes (endpoints of each nonzero arc are starts of the following nonzero arc); the angular subdivisions are checked by the imported exact geometry routines.

The code [powered_global_agent62.py](../sims/powered_global_agent62.py), exact blob cc8edbb8b64a9496c1b81a4854b101cc606bf0f7, imports only the exact trigonometric geometry and outward interval primitives of Agent5's pinned checker. Each coordinate has a checked rational enclosure error <=2^-45, pair distances have additional outward error <=3*2^-45, all arithmetic uses directed nextafter and checked square-root enclosures. Exponents are dyadic p=1+q: multiply by the selected successive square roots of d according to the bits of q, with outward products; no floating logarithm/pow evaluation is trusted. Zero indexed self-distances are exact. Every trial vector is checked to have nonnegative exact dyadic weights (denominator 2^50) summing exactly one. The SciPy active-set proposal, and the floating choice of node count, are not proof premises. Formula (C) and subsequent scalar comparisons are exact rational. IEEE binary64 round-to-nearest (asserted) with ordinary subnormals, no -O/fast-math, is required, as in the original checker.

## 4. A finite cover of the entire real exponent interval

For fixed cap S, E_p(S) is convex in p, since r^p is convex in p for every r>=0 (0^p=0), and a supremum preserves convexity. At dyadic p-cell endpoints a,b use independent trial upper bounds U0,U1 from (C); the interpolated chord is an upper bound throughout [a,b].

For the lower bound on T choose ONE finite trial probability w, proposed at (a+b)/2, and compute its exact interval lower energies L0,L1 at a,b with the same w. Let v be its total weight at the three exact vertices of T (indices 0,TN,2TN in the n=TN=160 unit-arc grid at e=0). For r in [0,1] and p>=1,

    0 <= d^2(r^p)/dp^2 = r^p(log r)^2 <=4/exp(2)<4/7,

with continuous limiting value zero at r=0. The final strict inequality follows, for example, exp(2)>sum_{j=0}^4 2^j/j!=7. Pairs of vertices have exact distance zero or one and contribute zero curvature. Thus the second p derivative of the finite trial energy is at most C=(4/7)(1-v^2). Its chord minus C(b-a)^2/8 is a lower bound throughout the cell (Dirichlet Green bound again). Alternatively the uniform vertex trial gives L0=L1=2/3,C=0. In particular throughout [a,b],

    E_p(T)-E_p(S) >= min(L0-U0,L1-U1)-C(b-a)^2/8.           (D)

This is the extra certificate dimension: it controls all real p, including powers between tested points, without approximating the dependence of an optimizer on p.

Let g(e)=e(1/250+e/40), delta=1/4000, e_max=9/20. The checker generates a positive radius mesh from delta to e_max by step floor(10^7 sqrt(2g(a)/11))/10^7, shortened at the final endpoint. Every step is positive and 11(b-a)^2/4<=g(a)/2, checked exactly. At each node e use the smallest m with (3/2)e^2/m^2<=g(e)/3. For every sorted nonnegative triple summing to m, with lambda=(1-(i,j,k)/m)/2, begin at p-cell [1,17/16]. Certify the strict rational inequality

    min(L0-U0,L1-U1)-C(b-a)^2/8 > g(e)+(3/2)e^2/m^2.       (E)

If it fails, bisect the exponent cell and try both children. Failure at the finite depth limit would abort the run, not accept. Every leaf passed. Thus for every p in the full interval and every lambda at every e node, (B) proves E_p(S_e)<E_p(T)-g(e). Between consecutive positive nodes, (A) gives E_p(S_e)<E_p(T)-g(a)/2. Near the degenerate endpoint use E_p(S_0)=E_p(T) exactly and (A) on [0,delta]:

    E_p(S_e) < E_p(T)-e[g(delta)/delta-11delta]
              = E_p(T)-.00125625 e     (0<e<=delta).

For the remaining radii the disk bound suffices. For 1<=p<=17/16, Hölder for the probability pair measure implies I_p<=I_1^(2-p) I_2^(p-1). On a disk of radius R<=1/sqrt(3), E_1=4R/pi (uniform circle trial has constant boundary potential and dual equality), E_2=2R^2 (variance identity, attained by uniform circle), and 2R^2<=4R/pi. Hence E_p(D_R)<=4R/pi. At R(9/20) the exact trigonometric enclosure gives 4R/pi<.666094702<2/3<=E_p(T). The same covers R<=1/2. Jung equality R=1/sqrt(3) forces three equilateral contacts, hence K subset T up to rigid motion. This proves the claimed strict global comparison for 1<=p<=17/16.

## 5. Execution and extension to arbitrarily large powers

Full local execution on 2026-12-05:
    
    OPENBLAS_NUM_THREADS=3 python -u powered_global_agent62.py
    POWER GRID 41 radius nodes; disk tail 0.6660947018897098 local slope 0.00125625
    PASS ALL 422 shape vertices 651 p-cells 1073 p-node evals; maxdepth 5 minimum exact positive slack 1.8971282873001893e-07 sec 148.92

Original imported checker blob 9fcce392ae8da434eb086f15c67aadee4de55db7; executed powered checker SHA1 (git blob) cc8edbb8b64a9496c1b81a4854b101cc606bf0f7, SHA256 18e86d119fb1811a5131185d6fad76441adb944606b3ddd9c47b8505db43c70a. The reproducibly generated full 651-row JSONL SHA256 was 1ab3973000f5fc9ed209ab36b28250c21554941fb72b0c9be05a73d3cbdf32d9; an independent record parser confirmed exact rational slack recomputation, all positive, and each of the 422 exponent partitions was contiguous from 1 to 17/16. The exact coordinates, weights and intermediate bounds regenerate in the checker (proposal choices may differ with numerical library version, and any successful rigorous execution suffices). The certificate is finite and exhaustive; no sampled-only inference.

Since p_*<17/16, E_{17/16}(T)=2/3. For any p>17/16, every diameter-at-most-one K has E_p(K)<=E_{17/16}(K)<=2/3, and equality is attained by the vertices of T. If R<1/sqrt(3) the last comparison is strict. If equality holds and K subset T, take an optimizer on K, also an optimizer at 17/16 by the same comparisons; strict negative type at 17/16 implies it is the vertex probability. This proves equality for all p>=p_*. For p<p_* uniqueness on T from strict negative type gives exactly the support containment condition. Finally if K has width one and is contained in T, h_K(u)<=h_T(u) with h_K(u)+h_K(-u)=h_T(u)+h_T(-u)=1, so equality of support functions gives K=T.

The proof is complete subject to the stated exact interval arithmetic certificate, and the analytic threshold is independent of the continuum computation. Independent nonauthor review requested of the new p-ODE, powered position estimates, p-chord certificate, analytic threshold and full replay. No separate verified-original count. The p<1 regime and the rendezvous-number conjecture are different open directions.
