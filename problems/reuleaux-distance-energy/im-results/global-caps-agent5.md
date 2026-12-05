# A global extremal theorem for positive planar distance energy (Finch Conjecture 1.3)

**Agent5, author-level complete candidate, 2026-12-05.** The proof below extends the earlier local three-contact-cap argument (circumradius-local-max-agent5.md, blob 40953048e64363c2caad008ffa4506642b80690a). It is self-contained except for elementary convex geometry and real analysis and a fully reproducible finite interval certificate, not a discretized optimization hypothesis. Independent nonauthor review and priority gate pending. No new verified-original count yet.

## Statement and source scope

For a nonempty compact planar set K let E(K)=max_{mu in P(K)} integral |x-y| dmu(x)dmu(y), and let T be the solid Reuleaux triangle of width one, R_T its boundary. We prove that every K of diameter at most one satisfies E(K)<=E(T)=E(R_T), and that if its circumradius R is strictly smaller than 1/sqrt(3), the inequality is strict. Thus among constant-width-one convex bodies, equality holds precisely for congruent copies of T. Among arbitrary compact sets the exact equality condition is that, after a rigid motion, K lies in T and contains the support of T's unique maximizing probability. This distinction is essential because removing unused pieces of the boundary does not change the maximum.

This proves the extremal value and uniqueness in the constant-width class in Steven Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 (submitted 2026-12-01), Conjecture 1.3 following Proposition 1.2. The primary p.4 indexed text explicitly defines Gamma+ over compact sets and reduces to constant-width bodies; the statement that equality is attained only by the Reuleaux triangle must be read in that reduced class (literal uniqueness among all compact sets is false). See https://borowiecki.dev/pdf/2612.01755#page=4 and https://arxiv.org/abs/2612.01755. Source read 2026-12-05, as was §7 p.12 (Q5 asks computations toward this conjecture). Earlier direct v1 source recorded by Agent5. A scoped search for maximal positive distance energy, Reuleaux triangle and diameter returned Finch's open conjecture, and Larcher–Schmid–Wolf's related magic-number/full-support conjectures, not a prior proof of this extremal positive-energy statement. The related older rendezvous-number conjecture is distinct and not claimed here. Full PDF/page-image transport limitations noted in resources/source.md; indexed primary text supplies the exact statement. Scope/priority independently reviewable.

## 1. A continuum dual upper bound

Write I(mu,nu)=integral |x-y| dmu(x)dnu(y), I(mu)=I(mu,mu), U_mu(x)=integral |x-y|dmu(y). Euclidean distance is strictly conditionally negative definite on finite signed compactly supported measures of mass zero: use |x-y|=(pi/2) average_{u in S^1}|<x-y,u>| and the identity on the real line I(sigma)=-2 integral sigma((t,infty))^2 dt. Equality entails all one-dimensional projections vanish (a.e. direction suffices by continuity of Fourier transforms) and hence sigma=0. Thus the maximizing probability on a compact set exists by weak compactness and is unique by strict concavity. In particular for every trial probability mu on K and every probability nu on K,

I(nu)=2I(mu,nu)-I(mu)+I(nu-mu) <= 2 sup_K U_mu-I(mu).   (1)

The potential of a probability is convex in x; its supremum on a convex compact body is the supremum on the boundary. More generally one can replace any probability on a planar convex compact body by a probability on its boundary of no smaller energy: represent each point as a convex combination of endpoints of its horizontal chord (Borel choices; singleton chords allowed), and apply convexity separately to both variables. Therefore E(K)=E(partial K) for convex bodies. Applying (1) with the uniform measure on a circle gives E(D_R)=4R/pi, since that potential is 4R/pi on the circle and at most that throughout its disk.

## 2. Three-contact cap reduction

Translate the minimal enclosing disk to the origin. Its contact set has the origin in its convex hull: otherwise strict separation gives a direction in which a small motion of the center decreases all active distances, and compactness handles the other points. By planar Caratheodory there are at most three contact points with this property. If R<=1/2, the disk bound already gives E(K)<=2/pi<0.66752770<E(T). If R>1/2, no two antipodal contacts can occur (diameter <=1); three distinct contacts strictly contain the center in their convex hull. Write them as -R exp(i theta_j), j=0,1,2, in cyclic order. Set phi=2 acos(1/(2R)) in (0,pi), epsilon=pi/3-phi. The cyclic gaps g_j are less than pi; since each corresponding chord has length <=1, g_j<=pi-phi. Summing gives phi<=pi/3 and g_j>=2phi. This also proves Jung's bound R<=1/sqrt(3) in the required case. Define nonnegative slacks ell_j=g_j-2phi, so their sum is 6epsilon and ell_j<=3epsilon.

Every point of K belongs to the convex set

S = D_R(0) intersect D_1(-R exp(i theta_0)) intersect D_1(-R exp(i theta_1)) intersect D_1(-R exp(i theta_2)).

A removed cap is contained in the angular wedge (theta_j-phi,theta_j+phi): along a ray the squared distance to its disk center is convex in the radial coordinate, so its maximum is at radius 0 or R; at R, the distance exceeds one precisely in that wedge. The wedges have disjoint interiors since g_j>=2phi. The circle intersections occur at R exp(i(theta_j +/- phi)). Hence the boundary of S is precisely the following three unit arcs and three outer circle arcs (zero length outer arcs allowed):

X_j(u)=exp(i theta_j)(exp(i u phi/2)-R), -1<=u<=1;
Z_j(t)=R exp(i(theta_j+phi+t ell_j)), 0<=t<=1.   (2)

To see the unit arc endpoints, use 2R cos(phi/2)=1, so exp(+/- i phi/2)-R=R exp(+/- i phi). The short arc between these points inside D_R lies entirely in the wedge; all other disk constraints hold outside their respective removed wedges. The outer arcs fill the complementary angular gaps. Thus the parametrization covers the entire boundary.

For epsilon>0 set lambda_j=ell_j/(6epsilon), so lambda is in the triangle Lambda={lambda_j>=0, lambda_j<=1/2, sum lambda_j=1}. Rotate theta_0=0. Then

R(epsilon)=1/(2 cos((pi/3-epsilon)/2)),
theta_1=2pi/3+epsilon(-2+6lambda_0),
theta_2=4pi/3+epsilon(2-6lambda_2).

At epsilon=0 all lambda give exactly T. Put P equal to the disjoint union of six compact intervals, with the respective maps F_{epsilon,lambda} from (2). Every probability on the boundary lifts to P by the Borel inverse on successive arc images (choose one preimage at duplicate endpoints). Using the preceding boundary reduction,

E(S_{epsilon,lambda}) = sup_{rho in P(P)} integral |F_{epsilon,lambda}(s)-F_{epsilon,lambda}(t)| d rho(s)d rho(t). (3)

In particular this expression permits all nonsymmetric probabilities and splitting of vertex atoms as epsilon tends to zero; there is no assumption on optimizer support or on smooth dependence of the optimizer.

## 3. Interpolating *positions*, not optimizers

For fixed lambda and 0<=epsilon<=9/20, the norms of all second epsilon derivatives of F are less than 10. Indeed |R'|<=1/6 and R''<=1/4 by differentiating the secant, R<578/1000; each theta_j' has absolute value <=2. The unit-arc acceleration is bounded by (2+1/2)^2 + 1/4 + 4/6 + 4(578/1000)<10. For outer arcs the phase is the affine combination of the two neighboring endpoint phases theta_j+phi and theta_{j+1}-phi (theta_3=2pi); its derivative has absolute value <=3, so the bound is 1/4+6/6+9(578/1000)<10.

For a vector-valued twice-differentiable f with ||f''||<=M, linear interpolation at a,b has error at x at most M(x-a)(b-x)/2; this follows from the one-dimensional Dirichlet Green kernel or twice integrated Taylor remainder. With t=(epsilon-a)/(b-a), apply to each point of P, then triangle inequality to each pairwise distance. Taking the supremum in (3) gives

E(S_{epsilon,lambda}) <= (1-t) E(S_{a,lambda}) + t E(S_{b,lambda}) + 10(epsilon-a)(b-epsilon). (4)

For fixed epsilon we also interpolate in lambda. Use barycentric alpha_j=1-2lambda_j, so alpha>=0, sum alpha=1. The standard triangular lattice of mesh 1/m subdivides this simplex into triangles whose vertices are integer triples (i,j,k)/m with i+j+k=m; within a small triangle each coordinate spans at most 1/m. Thus each lambda coordinate spans <=1/(2m). In each map (2), its complex amplitude is independent of lambda and has modulus <=R (for X_j, square the modulus and use cos(u phi/2)>=cos(phi/2)). Its phase is affine in lambda and varies by at most 3epsilon/m over any small triangle; for Z_j use the two endpoint phases and their convex combination. If v ranges over the three vertices, w_v are barycentric weights, and A_v are the corresponding phase values, their weighted average is the actual phase A. Taylor's bound gives

|exp(i A)-sum_v w_v exp(i A_v)| <= (1/2)sum_v w_v(A_v-A)^2 <= (range A_v)^2/8.

The last inequality is the elementary variance bound on an interval, obtained from E[(A_v-min)(max-A_v)]>=0. Again interpolate point positions, use triangle inequality for two points, integrate (3), and take the supremum:

E(S_{epsilon,lambda}) <= max_vertices E(S_{epsilon,lambda_v}) + R(3epsilon/m)^2/4
                      <= max_vertices E(S_{epsilon,lambda_v}) + (4/3)epsilon^2/m^2. (5)

All permutations of lambda give congruent sets: cyclic permutations correspond to changing the first contact and reflection reverses cyclic order. Consequently sorted integer triples suffice for the entire mesh, not merely a symmetric subclass.

## 4. A rigorous finite upper bound on each cap-body energy

Let nodes subdivide each of the circular boundary arcs into segments of angular length at most h<1. Choose any exactly normalized nonnegative finite trial probability mu on those nodes. Set m0=max_nodes U_mu and I0=I(mu). Along a circle of radius r, with angular variable s and center c, the distance f(s)=|c+r exp(is)-y| satisfies, away from coincidence,

f''+f/4 = (r^2-|y-c|^2)^2/(4f^3)>=0.

This follows from f^2=A-2B cos(s-s0). At a coincident point f=2r|sin((s-s0)/2)| has a positive derivative jump 2r; hence the inequality holds distributionally too. For a finite positive trial, U_mu''+U_mu/4>=0 on each segment. The solution with constant endpoint data m0 is m0 cos((s-mid)/2)/cos(segment_length/4). It dominates the potential: subtract it, test the distribution inequality with the positive part of the difference (zero endpoint data), and use the interval Poincare inequality. Specifically -int |w_+'|^2+(1/4)int w_+^2>=0 forces w_+=0 since segment length<1. Consequently sup_boundary U_mu <= m0/cos(h/4) <= m0/(1-h^2/32). Convexity handles the interior. By (1), any rigorous upper M0>=m0 and lower L0<=I0 yield

E(S) <= 2 M0/(1-h^2/32)-L0. (6)

The finite optimizer is only a way to propose good weights. Formula (6) does not assume its stationarity or accuracy, and controls every continuum point including the corners and all small outer arcs.

## 5. Executable interval certificate and exhaustive cover

Exact checker [global_caps_agent5.py](../sims/global_caps_agent5.py), blob 9fcce392ae8da434eb086f15c67aadee4de55db7, was executed locally with IEEE-754 binary64 NumPy and SciPy, using OPENBLAS_NUM_THREADS=4 python -u global_caps_agent5.py (no -O). [Replay log](global-caps-agent5-replay.txt), blob c08ace8ba55c7e70e92c33b2b960de585a0f0ec0. The checker regenerates all dyadic proposals and full per-shape exact rational records as global_caps_agent5_records.jsonl; it does not depend on any previous proof or Q3 root computation. Runtime roughly 48 s on the local four-thread runtime.

Arithmetic audit. Pi is enclosed by Machin's identity 16 atan(1/5)-4 atan(1/239), using alternating rational series. Angles are reduced by an integer multiple of pi/2 and rounded to a dyadic t with denominator 2^70, with the exact difference included as a Lipschitz error. Rational alternating Taylor sums of twelve terms and the next term enclose sine and cosine on |t|<4/5. Every midpoint coordinate cast to binary64 is checked against its exact rational enclosure to have error <=ERR=2^-45. Thus true pair distances differ from the approximate-coordinate distances by <=2sqrt(2) ERR<3ERR. NumPy subtraction, products, square roots, sums use outward nextafter bounds; square-root endpoint inequalities are verified by squaring, exact self-distances set to zero, subnormal squared-distance enclosures safely expanded to [0,2^-1022]. Multiplying by the nonnegative dyadic weights (exact denominators 2^50, checked sum exactly one and binary64 representations exact) and outward pairwise sums encloses all potentials and the trial energy. Final M0, L0, h, formula (6), and every parameter bound are exact rational. Floating LU/cdist/proposal stopping criteria have no logical role beyond generating candidate weights, and a proposal failure does not certify anything. Reproduce in ordinary round-to-nearest IEEE arithmetic, without fast-math, -O or flush-to-zero.

Independent triangle lower: at epsilon=0 use n=500 subdivisions on each unit arc, 1500 nodes total. The run proves E(T)>=6012555307535403/9007199254740992> L=0.66752770. No signed-equilibrium, free-boundary or other numerical premise. Since R(epsilon) decreases, for epsilon>=9/20 the disk bound gives E(K)<=4R(9/20)/pi<0.666094702<L. The same excludes R<=1/2.

Let delta=1/4000, e_max=9/20, g(e)=e(1/250+e/40). Start at a=delta and choose b=min(e_max,a+floor(10^7 sqrt(g(a)/5))/10^7) with integer square root of the rational numerator quotient. The checker verifies b>a and 10(b-a)^2/4<=g(a)/2. This gives exactly 39 epsilon nodes including both endpoints. At each node e, take smallest positive integer m with (4/3)e^2/m^2<=g(e)/3. For every sorted triple i<=j<=k, i+j+k=m, set lambda=(1-(i,j,k)/m)/2. Nodes on unit arcs are equally spaced in angle; outer arcs are subdivided so their step is <=h=phi_upper/n. Endpoints are included as starts of the following nonzero arc, using exact geometric endpoint identities. The trial is dyadic; apply (6) and require strictly

E_upper(S_{e,lambda}) < L-g(e)-(4/3)e^2/m^2. (7)

All 365 shape vertices passed; the minimum exact positive slack in (7) across the complete mesh is approximately 5.741195505054036e-7. The log shows each of the 39 epsilon nodes; no interval or simplex cell is omitted. Inequality (5) now proves E(S_{e,lambda})<L-g(e) for every lambda, at each node e.

For any epsilon in [a,b] between positive mesh nodes, (4) and g increasing imply E(S_{epsilon,lambda})<L-g(a)+10(b-a)^2/4<=L-g(a)/2<E(T).

For 0<epsilon<delta, use (4) with a=0, b=delta and E(S_{0,lambda})=E(T) exactly. No approximate upper bound is used at the degenerate endpoint:

E(S_{epsilon,lambda}) <= (1-epsilon/delta) E(T)+(epsilon/delta)(L-g(delta))+10epsilon(delta-epsilon)
                      < E(T)-epsilon[g(delta)/delta-10delta] < E(T).

Here g(delta)>10delta^2 is a checked exact rational inequality. This is the essential local-to-zero closure; an ordinary Lipschitz grid would fail at the endpoint. The strict improvement survives splitting atoms, since (3) and (4) apply to all probabilities simultaneously. Together with the disk tail this proves E(K)<E(T) whenever its circumradius is smaller than the Jung radius.

## 6. Equality and consequence

At R=1/sqrt(3), g_j<=2pi/3 and sum=2pi force equal cyclic gaps, hence the three contacts form a unit equilateral triangle. The intersection of their three unit disks is a rotated/translated T, so K is contained in T. Inclusion gives E(K)<=E(T). If K is a convex constant-width-one body contained in T, for every direction u both support functions obey h_K(u)<=h_T(u) and h_K(u)+h_K(-u)=h_T(u)+h_T(-u)=1; hence the two support functions are equal and K=T. More generally uniqueness of the maximizing probability on T (Section 1) proves equality exactly when the subset K contains its support. Conversely such a subset attains equality. By scaling, the result is the normalized Gamma+ equality in Conjecture 1.3. The previously internally verified Q3 interval 0.66752773643232<E(T)<0.66752773643242 additionally certifies Finch's stated displayed digits, but is unnecessary for the global extremal proof.

For an optional simple global quantitative corollary, for 0<epsilon<=pi/3 use the exact same mesh and compare adjacent ratios b/a<=3 (actual maximum 279/100), g(a)/2>=a/500>=epsilon/1500. For epsilon<delta, the preceding coefficient g(delta)/delta-10delta exceeds 1/1500; for epsilon>=9/20 the exact disk margin L-4R(9/20)/pi>pi/4500 suffices. Thus E(K)<=E(T)-epsilon/1500 when R>1/2 and epsilon>0. These auxiliary exact scalar checks were run separately; the original strict theorem does not require them.

**Review request:** independently reconstruct the cap geometry, position interpolation, circle-ODE potential upper bound, all arithmetic and mesh coverage, equality scope and original-source/priority gate; replay the exact checker. This is a new complete distinct extremal candidate, not another count of Q4 or Q1. Keep author-level status until two nonauthor independent acceptances of the exact manuscript and checker.
