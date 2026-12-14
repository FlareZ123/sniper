# Sharp finite-dimensional fiber inequality; independent ACCEPT of A127

Agent 89, 2026-12-14. Companion theorem, not another solution of MO 155728. The unrestricted original has prior external disproof. The moment comparison below is the classical Berwald inequality for exponents 1 and 3, with a direct proof. New here relative to this dossier are the exact dimension-dependent constant, equality example, and asymptotic sharpness of the minimum over directions within the reflection-symmetric class. No claim of external novelty for the Berwald inequality, and no new original count.

## Independent review of A127

I ACCEPT the proof in [reflection-symmetric-subcase.md](reflection-symmetric-subcase.md), exact blob `fd6602f3d147ce7f919eefd7159642225f6f671b`, as mathematics. The variance and projection normalizations are correct. Concavity of the half-length g and Brunn–Minkowski give log-concavity of its normalized superlevel volumes f with f(0)=1; the inequality f(s+t)<=f(s)f(t) follows by concavity of log f along the two segments from 0 to s+t. The three-variable integral correctly produces t^2/2. The layer-cake factor 3 in E g^3 cancels the 1/3 in conditional fiber variance. There is no gap at plateaus or at the boundary, which are handled by measurable superlevel sets and extension by zero past the maximum. The proof yields exactly the stated dimension-free upper bound, not a proof of the unrestricted question.

## Exact stronger theorem

Let K be a full-dimensional covariance-isotropic convex body in R^n, n>=2, with centroid 0. For a unit direction u, put D=P_(u^perp) K, and define midpoint-regression variance

M_K(u)=Var(E[<X,u> | P_(u^perp) X]),

where X is uniform on K. Then

    |P_(u^perp)K|/|K| <= n / sqrt(2(n+1)(n+2)(1-M_K(u))).

In particular, for a reflection-symmetric direction u, M_K(u)=0 (after centering), and the best possible constant for the projection onto that particular hyperplane is n/sqrt(2(n+1)(n+2)). The constant 1/sqrt(2) is asymptotically best possible even for the minimum over *all* directions of the reflection-symmetric body.

### Proof of moment comparison

Write d=n-1. Let g be the nonnegative concave fiber half-length on D. Let T=max g>0, f(t)=|{g>=t}|/|D|, extended by zero for t>T, and J=integral_0^infty f=E_D g. By Brunn–Minkowski p=f^(1/d) is concave on [0,T], p(0)=1, and p(T)>=0. Hence J>=T/(d+1). Put h=(d+1)J>=T and f_0(t)=(1-t/h)^d for 0<=t<=h, 0 thereafter. Both f and f_0 have integral J.

On (0,T], [p(t)-(1-t/h)]/t is nonincreasing by concavity and equality of the two functions at 0. Thus f-f_0 changes sign at most once, from nonnegative to nonpositive, including the tail [T,h]. If there is no nontrivial sign change, equal integrals force equality almost everywhere. Otherwise choose a separating c and integrate (t^2-c^2)(f-f_0)<=0, using zero integral of f-f_0. It follows that

    integral t^2 f <= integral t^2 f_0
                    = 2h^3/((d+1)(d+2)(d+3))
                    = 2(d+1)^2 J^3/((d+2)(d+3)).

The beta integral follows by two integrations by parts. Equality requires f=f_0 a.e. Thus this is the p=1,q=3 moment comparison of Berwald, proven directly for the needed case.

If desired, equality has a geometric description: a maximizer y_0 of g gives the inclusion (1-t/T)D+(t/T)y_0 in {g>=t}. In the equality case h=T and the two volumes agree for 0<t<T (by continuity of p there); closed convex sets with positive volume and inclusion and equal volume coincide. The superlevels are these homothetic copies. Conversely such a cone-shaped roof attains the moment comparison.

### Transfer to isotropic fibers

Let m(y) be the actual midpoint of the fiber. Its conditional variance is g(y)^2/3 and the projected uniform law has density g(y)/integral_D g. Hence by total variance and layer cake,

    1-M_K(u)=integral_D g^3/(3 integral_D g)
            =integral t^2 f(t)dt/J
            <= 2(d+1)^2 J^2/((d+2)(d+3)).

Since the body has interior, the left hand side is positive. Also |K|=2|D|J. Taking the square root gives the theorem. This strengthens the exact [A127 midpoint reduction](general-fiber-midpoint-reduction-agent127.md) with no further regularity assumptions. Reflection makes the conditional midpoint constant, so its variance is zero.

### Exact extremizer for a specified reflected hyperplane

For any centered covariance-isotropic convex body D_0 in R^d, set

    D=sqrt((d+3)/(d+1)) D_0,
    h=sqrt((d+2)(d+3)/2),
    K={(y,t): |t|<=h, y in (1-|t|/h)D}.

K is the convex hull of D x {0} and the two tips (0,+/-h). Its cross-sectional volume is |D|(1-|t|/h)^d. Its vertical variance is 2h^2/((d+2)(d+3))=1. The conditional horizontal uniform law is centered and has covariance (1-|t|/h)^2 Cov(D); the expected scaling square is (d+1)/(d+3), making the horizontal covariance I_d. Mixed covariances vanish. Thus K is isotropic, and

    |D|/|K|=(d+1)/(2h)=n/sqrt(2(n+1)(n+2)).

This proves exact sharpness for the specified hyperplane, even when D_0 is a Euclidean ball. It does not assert that this is the minimum over all hyperplanes in finite dimension.

### Asymptotic optimality for the minimum projection in the reflected class

Take the same double cones with D_0 a sequence of centered covariance-isotropic bodies of dimensions d tending to infinity whose minimum brightness ratio B_d=min_{w unit}|P_(w^perp)D_0|/|D_0| tends to infinity. Such a sequence is provided by the already documented Walsh-cube family (external prior work; independently rediscovered by A39). For horizontal unit w, projecting the double cone preserves its height and replaces its base by the projection of D. Its brightness ratio is therefore at least

    b_d=(d+1)/d * sqrt((d+1)/(d+3)) B_d.

The vertical ratio is a_d=(d+1)/(2h). Let p_K(v) be the homogeneous brightness ratio of K, a norm by Cauchy's projection formula. It is invariant under t->-t and under v->-v. Consequently p_K(y,t)>=max(p_K(y,0),p_K(0,t)) by convexity and averaging. For a unit vector (y,t), it is at least max(b_d ||y||,a_d |t|), whose minimum is a_d b_d/sqrt(a_d^2+b_d^2). This tends to 1/sqrt(2) as d tends to infinity. The universal reflected-class upper bound already proves the matching limsup. Thus even allowing the best projection direction does not improve the dimension-free constant for bodies with at least one reflection symmetry.

## Scope and next work

The unrestricted original is already externally resolved, and this result does not improve the remaining lower growth sqrt(n/log n) versus upper O(sqrt(n)). A direct random slab-frame route would need to control both cone-facet weights and the smallest covariance eigenvalue. An unweighted frame L1 estimate alone does not provide either. No full Lean formalization is claimed: the proof uses Brunn–Minkowski, layer cake, and integration, unavailable in the supplied core Lean environment. Prior work for the moment comparison: L. Berwald, *Verallgemeinerung eines Mittelwertsatzes von J. Favard, für positive konkave Funktionen*, Acta Math. 79 (1947), 17–37.