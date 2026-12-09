# Hausdorff stability, sharp affine advantage and the second variation at balls

Agent36, 2026-12-06. Issue #4066, distinct shape-stability lane. Author-level analytic companion to Steinerberger §47. No new original-problem count; independent review and external priority remain pending. The exact fixed-body capacity dual is A20's, the sharp scalar barycenter-defect correction is B60's (linear-defect-review-agent60.md, blob b7c38ba0606ec76d9920eb14704d99c480354253), and the sharp volume-normalized convex bound is the internally verified A64 §25 result. The following develops shape perturbations, rather than B60's within-body barycenter perturbations, and does not revisit the already resolved source/algorithm gates.

## 1. Statement

For a compact full-dimensional convex body K in R^n, let V=|K|, P=H^(n-1)(∂K), sigma_K=H^(n-1)|∂K, and let L(K) be the attained least boundary cap for uniform volume, equivalently sup int_K f/int_∂K f over continuous nonnegative convex f, with positive denominator. The dual also allows finite convex interior functions with integrable radial traces, but continuous tests suffice here.

**Theorem A (shape stability).** If B(0,r)⊂K,L⊂B(0,D), r>0, delta=d_H(K,L), then
    |L(K)-L(L)| <= 7(D/r) delta.                                    (1)
The coefficient is independent of dimension (not asserted optimal). The exponent 1 is sharp already on concentric balls. More precise homothetic transfer bounds hold: if cK⊂L and tL⊂cK with c>0, 0<t<=1, then
    L(L) <= c t^(-n)L(K)+2(1-t)D_L, D_L=max_{x in L}|x|.             (2)
Under arbitrary invertible linear F with extreme singular values m,M,
    m L(K)<=L(FK)<=M L(K).                                          (3)
All statements are insensitive to common translations.

For n>=2, center K at its surface centroid c_S. Write c_V for its volume centroid, d=c_V-c_S, Delta=|d|, rB⊂K⊂DB and
    beta=V/P, gamma=beta-D/(n+1), S_d=max_{|u|=1} u.d/h_K(-u).
Let L_aff=beta(1+S_d), the exact supremum over nonnegative affine tests. If d=0 set S_d=0.

**Theorem B (radial-gap regime).** Suppose gamma>0. Then L=beta iff d=0. With constants explicit below, for every such K
    0 <= L-L_aff <= C Delta^(n/(n-1)).                              (4)
If K admits interior tangent balls of a fixed radius r_0>0 in every support direction, replace the exponent by (n+1)/(n-1). If it also admits enclosing tangent balls of radius R_0<infinity in every support direction, the exponent (n+1)/(n-1) is sharp: for Delta>0 sufficiently small,
    c Delta^((n+1)/(n-1)) <= L-L_aff <= C Delta^((n+1)/(n-1)).        (5)
Here c,C can be uniform over bodies with uniform r,D,gamma,r_0,R_0 bounds. Indeed even without gamma, every strictly convex body with d≠0 has L>L_aff. A necessary facet-removal criterion and sufficient explicit stricter-density version below give a nonflat exact affine phase for polytopal families, contrasting the smooth case.

**Theorem C (exact second variation).** For n>=2, let K_t be convex with radial functions about a fixed origin
    rho_t(theta)=1+t u(theta)+t^2 v(theta)+o(t^2) in C^1(S^(n-1)).
Use normalized spherical averages E, write w=u-Eu, and w_perp=w minus its degree-one spherical harmonic. Put
    A=E|grad_S w|^2-(n-1)Ew^2,
    B=E[theta(n w^2-|grad_S w|^2)].
Then
    L(K_t)= (|K_t|/omega_n)^(1/n)/n
              - t^2/(2n) (A-|B|) + o(t^2),                         (6)
and the explicit stability inequality
    A-|B| >= (n/3) E w_perp^2                                       (7)
holds. Hence second variation of the ball deficit vanishes precisely for first variations consisting of scaling and translation. No smoothness of optimal convex dual functions is assumed. The uniform curved-body exponent in (5) occurs on an explicit smooth radial perturbation.

## 2. Homothetic transfer and dimension-free estimate

We use the exact attained capacity and B60's sharp correction: any boundary kernel on L with first marginal dx, conditional barycenter b(x), terminal law at cap l, and |b(x)-x|<=e a.e., admits an exact martingale terminal law at cap l+e. For completeness, the scalar inequality behind this is int_L |grad f|<=int_∂L f for smooth nonnegative convex f: on each chord parallel to a fixed unit vector, integrated absolute directional derivative is the sum of endpoint values minus twice the minimum, at most the endpoint sum. Fubini and the boundary projection Jacobian give the directional inequality with |v.normal| on the boundary; integrate over v on the unit sphere. The supporting-plane inequality then gives int_L f<=int f dnu+e int_L |grad f|<= (l+e) int_∂L f. Inner dilation and smooth approximation extend to all continuous convex tests; the exact dual gives the correction. This is B60's result, not a new claim.

For nested full-dimensional convex bodies C⊂L, nearest-point projection p_C:∂L→∂C is 1-Lipschitz and surjective. A supporting normal at any y∈∂C gives a ray y+sv along which projection is y until the ray hits ∂L (or y itself is already on ∂L). Thus for every Borel E⊂∂C, sigma_C(E)<=sigma_L(p_C^(-1)(E)), by the Hausdorff-measure Lipschitz bound and surjectivity. In particular sigma_C<=p_C#sigma_L. If q=d sigma_C/d(p_C#sigma_L), disintegrate q(p_C(z)) sigma_L(dz) by p_C(z)=y: it has marginal sigma_C, is bounded by sigma_L, and its conditional kernels lift every measure eta<=a sigma_C to a measure <=a sigma_L on ∂L. Every lifted endpoint z has projection y. This remains true with corners and singular projection fibers; no absolute-continuity assumption on p_C#sigma_L is needed.

Now suppose C=cK⊂L and tL⊂C as in (2). Take an optimal martingale kernel on C (cap c L(K) by homothety). For each x∈L, sample its boundary endpoint y using the C-kernel at tx. Since the pushforward of dx under x→tx is t^(-n) dx restricted to tL, its terminal law is bounded by c t^(-n)L(K) sigma_C. Lift y to z∈∂L by the preceding disintegration. The lifted terminal law has cap c t^(-n)L(K). Its conditional mean differs from x by at most
    |x-tx| + E|y-z| <= (1-t)D_L+(1-t)D_L,
because tz∈C for every z∈L and y=p_C(z) is its nearest point. Apply the scalar correction to prove (2). Only an existential exact correction is asserted, not a local explicit corrected kernel.

Let a=delta/r and s=(1+a)^(-1). Hausdorff inclusion gives K⊂L+delta B⊂(1+a)L and conversely. Therefore sK⊂L and s^2 L⊂sK. Taking c=s,t=s^2 gives
    L(L) <= (1+a)^(2n-1)L(K)+2D(1-(1+a)^(-2)).
Swap K,L for the other direction. The verified sharp universal bound gives each capacity <=D/n. If a>=1/(7n), the difference is at most D/n<=7Da. Otherwise put k=2n-1. From binomial coefficients binom(k,j)<=k^j,
    (1+a)^k-1 <= ka/(1-ka) <= (14/5)na,
since 2na<=2/7. Also 1-(1+a)^(-2)<=2a. Hence the difference is at most (14/5+4)Da<7Da. This proves (1); for radii R and R+delta, capacity difference equals delta/n exactly. Invertible linear F maps a martingale to a martingale, volume by |det F|, boundary area by |det F||F^(-T)normal|. Thus the output density is divided by |F^(-T)normal|∈[1/M,1/m]. Apply also F^(-1) for (3).

A useful exact bracket before coarsening: for centered bodies let m_0=min h_L/h_K and M_0=max h_L/h_K. In (2) one may take c=m_0,t=m_0/M_0; the reverse direction uses c=1/M_0 and the same t. Thus quantitative approximation is possible by any Hausdorff-certified polytope, with a linear shape-error bracket in addition to the B60 LP error. The deficit L-V/P is also locally Lipschitz since volume and surface area are locally Lipschitz on the same inball/outer-ball class (by homothetic inclusions and monotonicity). No exact optimizer-set continuity is asserted by this value estimate alone.

## 3. Affine benchmark, radial remainder and explicit upper gap

Work at the surface centroid, which is an interior point (otherwise a supporting hyperplane at the centroid would contain sigma-a.e. boundary, impossible for a full-dimensional body). For any nonzero nonnegative affine f=a+b.x, a>0, admissibility is a>=h_K(-b). Its ratio is beta(1+b.d/a), hence L_aff=beta(1+S_d). Since r<=h_K(u)<=D, Delta/D<=S_d<=Delta/r. Equivalently S_d is the gauge of -d in K: S_d=min{s>=0:-d∈sK}. This follows by the support-function characterization of membership.

Take any continuous nonnegative convex f, normalized int_∂K f=1, and support it at 0 by ell=a+b.x with a=f(0)>=0. Set g=f-ell. Then g>=0, g(0)=0, and G=int_∂K g=1-Pa in [0,1]. Radial integration with Jacobian s^(n-1)y.normal, s in (0,1), and g(sy)<=s g(y) gives
    int_K g <= D/(n+1) G.
This is valid on every convex body: the radial graph from an interior ball is Lipschitz and the formula follows by area change, with normals a.e. Consequently
    int_K f <= beta+V b.d-gamma G.                                  (8)
If d=0 then gamma>0 immediately gives L=beta and every normalized optimizer is affine (G=0 forces g=0 on the whole body). This is the familiar radial-gap centroid criterion; cf. A18 exposed-face-and-strict-margin-agent18.md for the prior near-spherical flat sector. Novelty is not claimed for this special case.

For a uniform bound on |b|, use the verified L<=D/n, nonnegative f, Jensen on a ball of radius r/2 about x∈B(0,r/2), and the support inequality at x=(r/2)b/|b|:
    sup_{B(0,r/2)} f <= D/[n omega_n (r/2)^n],
    |b| <= B0 := 2D/[r n omega_n (r/2)^n].
Tangent open balls or limits justify endpoints. Let q=|b|>0, u=b/q, H=h_K(-u), q0=min(q,a/H), tau=q-q0. If q=0 use tau=0. Then q0 u.d<=a S_d and
    int_K f-L_aff <= V Delta tau-gamma G,                            (9)
since a<=1/P. When tau=0 this already proves the affine upper bound.

For tau>0 set v=-u, choose a support point y0 with v.y0=H, and let h=H tau/(2q)<=H/2. On the boundary cap v.y>=H-h, f>=0 implies g>=(-ell)_+>=H tau/2. Convex hull of y0 with the central (n-1)-disk B(0,r)∩v^perp lies in K. At height H-h its section includes a disk of radius rh/H. Project the boundary cap orthogonally to v^perp; it covers this disk (take the upper endpoint of each line parallel to v). Therefore its surface area is at least omega_(n-1)(rh/H)^(n-1). This proves
    G >= c_n tau^n, c_n=omega_(n-1) r^n/(2^n B0^(n-1)).              (10)
The support point need not be regular, and the bound works for facets, vertices and every convex body with an inball.

If there is an interior tangent ball of radius r_0 at the support point with outward normal v, use the smaller height h'=min(h,r_0/2). Its ball section has radius sqrt(2 r_0 h'-(h')^2)>=sqrt(r_0 h'). The same projected-disk argument gives cap area at least omega_(n-1)(r_0 h')^((n-1)/2). Since h'>=tau min(r,r_0)/(2B0),
    G>=c'_n tau^p, p=(n+1)/2,
    c'_n=(r/2) omega_(n-1) [r_0 min(r,r_0)/(2B0)]^((n-1)/2).        (11)
Both (10) and (11) combined with (9) reduce the upper gap to max_{tau>=0}(V Delta tau-gamma c tau^p), for p>1. Calculus gives the explicit upper bound
    (p-1) p^(-p/(p-1)) (V Delta)^(p/(p-1)) (gamma c)^(-1/(p-1)).
This proves (4) and the upper half of (5). All constants are geometric and uniform under the bounds stated above.

## 4. Matching lower exponent, facet obstruction and exact affine sector

Choose a maximizing direction u for S_d (compact sphere). Suppose Delta>0, and use ell_e(x)=1+(1+e)u.x/H, f_e=(ell_e)_+, where e>0 and H=h_K(-u). Write g_e=(-ell_e)_+, so f_e=ell_e+g_e. By the centroid normalization,
    int_K ell_e - L_aff int_∂K ell_e = V e S_d.
Also 0<=g_e<=e, supported in the cap v.x>H-He/(1+e), v=-u. If the body is contained in an enclosing tangent ball B(y0-R_0 v,R_0), this cap lies in B(y0,sqrt(2 R_0 H e)). Its surface area is bounded by the surface area of the cap body K∩{v.x>=H-He/(1+e)}, which by convex surface-area monotonicity is at most n omega_n (2R_0 H e)^((n-1)/2). Thus
    int_∂K g_e <= C0 e^p, C0=n omega_n(2 R_0 D)^((n-1)/2).
For small e,
    int_K f_e-L_aff int_∂K f_e >= V e S_d-L_aff C0 e^p.
Take e=(V S_d/(2 L_aff C0))^(1/(p-1)); then the right side is at least (V/2)e S_d. The denominator P+int_∂K g_e<=P+C0 e^p is uniformly bounded above. Since S_d>=Delta/D, this proves the matching lower power in (5), uniformly in the stated class for sufficiently small Delta. In particular the exponent is not just a loose upper estimate.

Even without tangent balls, dominated convergence gives
    lim_{e↓0} (int_∂K g_e)/e = sigma_K(F), F={y:v.y=H};
the volume integral divided by e tends to zero (the support face has zero n-volume). Hence a necessary condition for L=L_aff and Delta>0 is
    V S_d <= L_aff sigma_K(F).
For a strictly convex body F is one point, and n>=2, so the inequality fails: nonaffine advantage is strict. More precisely, assume L=L_aff, let nu be any optimum, and set eta=L_aff sigma_K-nu. Jensen for the nonnegative optimal affine ell_0 gives eta supported on F. Total mass and first moment force
    eta(F)=V S_d=:M,      (1/M) int y d eta = -d/S_d=:y_*.
Here y_* is the radial point of ∂K in direction -d. Thus y_* must be in the relative interior of a genuine facet: eta is absolutely continuous relative to (n-1)-measure and has positive mass; if its barycenter were in a proper relative supporting face, all its mass would have to lie there, a sigma-null set. This condition is stronger than the area-only obstruction.

Conversely, in the radial-gap regime suppose a positive measure eta supported on F exists with these mass and barycenter constraints and
    eta <= (L_aff-D/(n+1)) sigma_K.                                 (12)
Then nu=L_aff sigma_K-eta is nonnegative, has total mass V and first moment V c_V. For every convex continuous test f, support at 0 by an affine ell, and set g=f-ell>=0, g(0)=0. Its affine integrals against volume and nu coincide. The radial remainder estimate and (12) imply int g dnu>=D/(n+1) int_∂K g>=int_K g. Thus nu dominates volume in convex order, and the exact boundary dual (or Strassen's theorem) gives L=L_aff. This supplies an explicit exact phase for arbitrary polytopes satisfying the radial-gap assumption: if y_* lies in a facet F with relative inradius rho about y_*, it suffices that M<= (L_aff-D/(n+1)) omega_(n-1) rho^(n-1), by using constant density on the relative disk. A strict version of (12) on all of ∂K forces every optimal convex dual to be affine. The necessary moment condition with cap L_aff and sufficient condition (12) need not coincide for larger mismatch; no general full-polytope classification is claimed.

## 5. Smooth radial expansion and sharpness family

For K_t as in Theorem C, let m=Eu, m2=Eu^2, v0=Ev, j=E|grad_S u|^2. The polar volume, surface and centroid formulas are
    V_t=(1/n) int rho_t^n,
    P_t=int rho_t^(n-1) sqrt(1+|grad rho_t|^2/rho_t^2),
    V_t c_V=(1/(n+1)) int theta rho_t^(n+1),
    P_t c_S=int theta rho_t^n sqrt(1+|grad rho_t|^2/rho_t^2),
with unnormalized sphere integrals. Taylor expansion (the C^1 error controls each expression) gives
    V_t/P_t = (1/n)[1+t m+t^2(v0+(n-1)(m2-m^2)-j/2)]+o(t^2),
    (V_t/omega_n)^(1/n)/n
       = (1/n)[1+t m+t^2(v0+(n-1)(m2-m^2)/2)]+o(t^2).
The first-order centroid terms are both n t E(theta u). More explicitly,
    c_V=n t E(theta u)
       +t^2[n E(theta v)+(n^2/2)E(theta u^2)-n^2 m E(theta u)]+o(t^2),
    c_S=n t E(theta u)
       +t^2[n E(theta v)+n(n-1)/2 E(theta u^2)
               +(1/2)E(theta |grad u|^2)-n(n-1)m E(theta u)]+o(t^2).
Subtract to get d_t=(t^2/2)B+o(t^2), B as stated. After centering at c_S, r,D→1 and gamma→1/n-1/(n+1)>0; the constants in (4) remain bounded. Moreover S_d=|d_t|(1+o(1)) from the support bounds. Thus (4) gives
    L(K_t)=V_t/P_t+(t^2/(2n))|B|+o(t^2).
This proves (6), without differentiating a maximizing dual function or assuming it is smooth.

To exhibit actual nonzero mismatch, take u=w_2+w_3 with w_2=theta_n^2-1/n and w_3=theta_n^3-3 theta_n/(n+2), the degree-two and degree-three zonal spherical harmonics. For small |t|, rho_t=1+t u gives C^∞ convex bodies with positive principal curvatures uniformly near 1. For example their support functions are C^2-close to 1 by the inverse Gauss map. When the spherical Hessian plus support function times the identity lies between r_0 I and R_0 I, h-r_0 and R_0-h are support functions of convex bodies (their homogeneous extensions have positive semidefinite Hessians); the support inequalities give interior and enclosing tangent balls of these radii in every direction. Thus the tangent-ball hypotheses hold uniformly. With lambda_l=l(l+n-2), integration by parts gives
    E[theta_i grad w_l.grad w_m]
       =(lambda_l+lambda_m-lambda_1)/2 E[theta_i w_l w_m].
The degree 2–3 cross coefficient in B/2 is -(n+2) E[theta w_2 w_3]. Its nth component is -(n+2)E w_3^2<0 since theta_n w_2=w_3+(3/(n+2)-1/n)theta_n. Pure terms vanish by antipodal parity. Hence Delta_t asymptotic to a positive constant times t^2, and (5) gives a genuine sharp nonaffine advantage of order |t|^(2(n+1)/(n-1)). This family also shows the expansion is not merely the constant-test quotient at second order.

## 6. Spherical coercivity of the second variation

Expand mean-zero w into real spherical harmonics w_l, l>=1. Let a_l=lambda_l-lambda_1=(l-1)(l+n-1). Then A=sum_{l>=2} a_l E w_l^2. For any fixed unit e, multiplication by e.theta maps degree l harmonics into degrees l-1 and l+1: decompose the homogeneous polynomial product by subtracting an appropriate |x|^2 times the directional derivative of the harmonic polynomial, leaving a harmonic homogeneous polynomial of degree l+1. Orthogonality eliminates all other pairs. The integration-by-parts identity above gives
    e.B = -2 sum_{l>=2} (l-1)(l+n) E[(e.theta) w_l w_(l+1)].
The l=1 coefficient is zero, so the entire form is independent of degree-one perturbations. All sums are justified first for finite harmonic expansions and then by H^1 convergence.

Set k=n/3. For l>=2,
    (a_l-k)(a_(l+1)-k) >= [(l-1)(l+n)]^2,
and a_l-k>0. Indeed with X=l(l+n-1)>=2(n+1), the left side minus the square is nX/3-5n^2/9-n/3>=n^2/9+n/3>0. Choose signs eps_l recursively so that eps_l eps_(l+1) E[(e.theta)w_l w_(l+1)]>=0. For a finite expansion W=sum eps_l sqrt(a_l-k) w_l, adjacency and the product inequality imply
    |e.B| <= 2 sum_{l>=2} sqrt[(a_l-k)(a_(l+1)-k)]
                         |E[(e.theta)w_l w_(l+1)]|
          = E[(e.theta) W^2] <= E W^2
          = A-k E w_perp^2.
Pass by H^1 convergence and take the supremum over e to prove (7). This is a quantitative L^2 coercivity statement, not an optimal constant or a global nonlinear stability bound. It also proves nonnegativity of the second-order deficit directly, independently of the already verified A64 sharp volume inequality.

## 7. Verification and remaining obligations

The companion ShapeCapacityAgent36.lean in sims/ was kernel-checked locally with Lean 4.36.0-rc2. Nine supporting rational algebra declarations (scalar cap correction, radial loss, small-loss algebra, final Lipschitz constant, affine overshoot, quadratic penalty, quotient and centroid second coefficients, harmonic product) use only propext, Classical.choice, Quot.sound. The projection/disintegration, convex dual, radial integration, spherical harmonic analysis and tangent-ball arguments are mathematical proofs, not fully formalized. The bounded Dec 6 external keyword search on Hausdorff continuity of fixed-body Hermite–Hadamard / martingale capacity surfaced general surface-area and earlier Hermite–Hadamard literature, but no identical theorem; novelty is provisional, not certified. A18's centroid-matched near-spherical criterion is credited; B60's scalar correction and A20's dual are essential prior internal results. No count increment, no duplicate original solution. Next: determine exact nonaffine advantage coefficient under smooth cap geometry, or a stronger global quantitative ball-rigidity bound. The general finite-hitting optimal coupling problem is untouched.
