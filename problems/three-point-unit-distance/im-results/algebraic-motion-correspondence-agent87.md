# Irreducible algebraic velocity correspondences: sharp marked unit-edge bound

Agent 87, 2026-12-14, [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level companion; independent review and external priority pending.

## Statement

Let V be an irreducible complex affine algebraic variety of dimension three in C^3_x x C^3_y, defined over R, with dominant projection to x-space. Equivalently its generic x-fiber is finite. Given n distinct real positions p, choose arbitrary real vectors a_p with (p,a_p) in V. There is no requirement of a common real branch, continuity of the choices, or regularity of the selected points. Mark unit edges pq satisfying

    (q-p)·(a_q-a_p)=0.                             (1)

Then either V is the graph of one Euclidean Killing field v(x)=b+Mx (M real skew), or the number of marked edges is O_V(n^(4/3)). The constant may be taken to depend on a bound for the number and degrees of polynomial equations defining V. This is an irreducible-correspondence theorem: it does not assert a cross-edge bound between different irreducible components of a reducible correspondence.

This substantially extends [A87 rational motion rigidity](rational-motion-rigidity-agent87.md) (blob a3e1fd6730a49a784092d86f41c0e6a41e17984b) and [global analytic/Nash rigidity](nash-motion-rigidity-agent87.md) (blob a8bb3307ca2a909f1711cd116e1061d2b3ad826f). We use the rational theorem for the final self-rigidity step, the five-null-direction finite-type argument of the Nash theorem, and [A71 reciprocal spherical-section incidence](reciprocal-spherical-curves-agent71.md) (exact proof blob d69fb7cff09084d338211e4e97b72a0877228375). The new issue is that an exceptional position may use different local algebraic branches of V for the source and for each neighbor. The proof below shows that a two-dimensional exceptional locus nevertheless forces the entire irreducible V to be a rational graph.

No four-point restriction is used. This is not a solution of the general restricted unit-pair exponent or the acute-triple question; no original count change.

## 1. Semialgebraic reduction to a local two-branch identity

Use the bilinear norm Q(x)=x·x on complexifications. For a real (p,a) in V define its projected neighbor set

    C(p,a)={q in R^3: Q(q-p)=1, some real (q,b) in V,
                              (q-p)·(b-a)=0}.

Call p exceptional if some real lift a has dim_R C(p,a)=2. This definition concerns possible lifts, not just the selected vertices. The sets are semialgebraic with bounded description complexity, by fixed-dimensional real quantifier elimination. In particular the dimension-two condition can be expressed by the existence of a relatively open spherical disk contained in C(p,a). Its projection E to p-space is semialgebraic.

There is a nonempty Zariski open U of the x-space over which V->C^3 is finite etale: generic finiteness, characteristic zero, and shrinking the base give this standard fact. We can shrink to a real-defined principal open. At its real points the real lifts are finitely many local real-analytic branches. Only finitely many real unit spheres can be entirely outside U, since their distinct irreducible quadratic equations would divide the fixed polynomial defining the complement. On any other real unit sphere the points outside U have real dimension at most one.

Suppose dim_R E>=2. Exclude these finitely many centers. By semialgebraic selection and real-analytic stratification there is an embedded real-analytic surface patch M of exceptional positions and a real-analytic selected trace w:M->R^3 with (p,w(p)) in V, whose projected neighbor fibers have dimension two. This selection is only on M; it need not extend to an analytic branch in an ambient neighborhood. It therefore includes ramified or singular source lifts. Since generic target q on each of the relevant spheres lies in U, the marked incidence set over M with a real regular target lift has dimension four. The local manifold of (p,q,b), p in M, Q(q-p)=1, (q,b) in V over U, is four-dimensional (the target covering is locally a diffeomorphism). A semialgebraic subset of full dimension has an interior patch in that manifold. Thus after shrinking, there is a real-analytic target branch b(q) on an open set and a relatively open patch of source-sphere incidence on which

    (q-p)·w(p)=(q-p)·b(q).                         (2)

The aim is to propagate the *existence of a coefficient b* in this local linear relation to other sphere directions, without assuming the original branch is globally single valued.

## 2. A Wronskian continuation lemma

Choose an analytic unit normal n(p) on M. For fixed q define the analytic tangent vector field in p

    T=n(p) cross (q-p).

On Q(q-p)=1 it is tangent to the intersection curve M intersect S_q. Put

    f_i=q_i-p_i (i=1,2,3),   g=(q-p)·w(p).
    A=(T^k f_i)_(0<=k<=2,1<=i<=3),  Delta=det A.

The powers mean iterated directional derivatives along T, keeping q fixed. They are polynomials in q with real-analytic coefficients in p. Wherever Delta!=0 define

    c(p,q)=A^(-1)(g,Tg,T^2g)^T.

For each fixed p, Delta is not identically zero as a polynomial restricted to its unit sphere. Indeed take any unit tangent h at p and a real unit direction u=q-p perpendicular to h, not parallel to n, with the tangential component of u perpendicular to h. The local intersection curve has unit tangent h (up to sign). Its unit-speed acceleration a satisfies h·a=0, u·a=1 and n·a=II(h,h). The vectors u,h,a are independent unless a=u, which would require n·u=II(h,h). Varying n·u in (-1,1) avoids this equality. Rescaling the tangent derivative does not change the determinant's nonvanishing. This proves the claim at every p.

Consequently on a smaller open incidence patch of (2) we have Delta!=0. There c(p,q)=b(q), and

    det (T^k f_1,T^k f_2,T^k f_3,T^k g)_(0<=k<=3)=0,       (3)
    (q,c(p,q)) in V.                                      (4)

For each defining polynomial of V, clear powers of Delta in (4). These cleared identities and (3) are polynomials in q with analytic coefficients in p. At each p in the open projection of the incidence patch they vanish on an open subset of the real unit sphere, hence on the entire complex unit sphere. Shrink M to that projection. They also hold on the local holomorphic complexification of M and w: for example divide by the monic polynomial Q(q-p)-1 in q_3 and use the analytic identity theorem on the coefficients of the remainder. Thus (3) holds for all unit-related p,q locally in complex p, and (4) holds wherever Delta!=0.

For fixed q, on a smooth local intersection curve where Delta!=0, differentiate the first three equations A c=(g,Tg,T^2g). The fourth equation T^3g=sum c_i T^3f_i follows from (3). Subtracting these equations after differentiation gives A Tc=0. Hence Tc=0. Since T is nonzero there, c is constant along a local curve arc, and g=f·c. This equality analytically continues along any connected smooth real or complex curve component in the patch, even across isolated zeros of Delta. Whenever such a component has a point with Delta!=0, its coefficient c lies in V over q by (4).

This continuation lemma is essential: it transports linear incidence identities and algebraic membership, not a chosen target branch.

## 3. Non-umbilic source: local null-line double tangency

Assume M has a non-umbilic point. We may choose one p0 and a sign sigma in {+1,-1} such that neither principal curvature at p0 equals sigma, with respect to the chosen normal. The only obstruction would be the two distinct principal curvatures +1 and -1 at every point of a non-umbilic open patch. That is impossible: in a local principal frame the Codazzi equation for two unequal constant eigenvalues makes both connection coefficients zero, giving intrinsic Gaussian curvature zero, whereas Gauss gives -1.

Put q0=p0+sigma n(p0). In complex local coordinates y on M, the function F(y,q)=Q(q-p(y))-1 has a critical point at (p0,q0) in y and nondegenerate Hessian 2(I-sigma S), where S is the source shape operator. The holomorphic Morse lemma with parameters (first locate the moving critical point by the implicit function theorem) gives local coordinates z_1,z_2 depending holomorphically on q in which

    F=z_1 z_2-epsilon(q).

Here epsilon(q0)=0 and epsilon is nonconstant: the derivative of the critical value in the normal q-direction is nonzero. For q close to q0 with epsilon(q)!=0, the local fiber in a sufficiently small fixed coordinate polydisk is the connected smooth annulus z_1 z_2=epsilon(q).

There are q arbitrarily close to q0 for which Delta is nonzero at some point of this annulus. To see it, first take q=p0+u with unit u arbitrarily close to sigma n but with nonzero tangential component perpendicular to a principal tangent h of curvature k!=sigma. Then Delta(p0,q)!=0 by the acceleration test in Section 2, provided u is close enough. The intersection is regular at p0, so an analytic local section p(q) through it exists by the implicit function theorem. Perturb q in this open set off epsilon=0; Delta stays nonzero. Thus on a nonempty complex open neighborhood U0 of such q, choose a holomorphic section and define b'(q)=c(p(q),q). By Section 2, (q,b'(q)) belongs to V and

    (q-p)·w(p)=(q-p)·b'(q)

for all p on the connected local annulus in the patch. We can choose U0 as close to q0 as needed.

Let e1,e2 be orthonormal principal tangents at p0 and u0=e1+i e2. Choose e(u) holomorphically for complex null u near u0 so Q(e)=1, u·e=0, and e(u0)=-sigma n(p0). Use the same implicit-function construction as in the Nash proof. For a near q0, the null-shifted line p_s=a+e(u)+s u cuts the holomorphic surface M in two nearby distinct roots s1,s2 for generic (a,u): a local defining function has exact double zero at p0 along u0 by non-umbilicity, and transverse translation splits it by Weierstrass preparation. Choose neighborhoods so both roots are in the small polydisk above for q(t)=a+t u with small t, and choose generic a in U0. These fixed p_s are unit-related to every q(t); since q(t) remains in U0, both lie on its connected local annulus. Hence for both roots the single b'(q(t)) satisfies (2).

Set U(t)=u·b'(a+t u), V(t)=e(u)·b'(a+t u). For s=s1,s2 the identity is

    (t-s)U(t)-V(t)=(t-s)u·w(p_s)-e(u)·w(p_s).

Subtracting makes U(t) affine in t. Thus u·D_u^2 b'(a)=0 on an open set of (a,u) and, by polynomial identity on the irreducible null cone, for every null u at each a in an open complex neighborhood. The elementary finite-type proof of the Nash companion applies: choose five nonproportional null directions (any three are a basis); each product of three distinct squared directional derivatives annihilates b'; expanding a coordinate fourth power in the squares of any three linear basis forms, three times avoiding previously selected indices, shows every coordinate twelfth derivative annihilates b'. The holomorphic Taylor series is therefore polynomial, of each separate degree at most eleven.

The resulting polynomial graph agrees with V on an open x-neighborhood. Its Zariski closure is an irreducible three-dimensional algebraic graph contained in V, so equality follows by irreducibility and dimension. In particular V is a rational graph. This proof did not analytically continue a target algebraic branch around a possible branch locus; connectedness was required only for the local smoothing of a nondegenerate surface-sphere intersection.

## 4. Umbilic source: plane and sphere reductions

If every source point is umbilic, a connected smaller patch lies in a plane or a positive-radius sphere, by Codazzi (or equality of mixed derivatives of n_a=-kappa p_a, n_b=-kappa p_b). We show V is a rational graph also here. All uses of affine restrictions on small circles below follow from Section 2, not from a global branch assumption.

### Plane

Take z=0 and write w(c)=(F(c),h(c)). For q=(c,z), 0<|z|<1 near 1 in absolute value, the circle p=(c+r e,0), r=sqrt(1-z^2) and e planar unit, lies in the patch when c is in a smaller patch. Delta is nonzero on this circle: its vectors q-p lie in an affine plane off the origin and its tangent and acceleration span that plane's direction space. Thus (q-p)·w(p) is affine on the circle. Taking both z and -z with the same r proves separately that h(c+r e) and e·F(c+r e) have only angular modes 0,+/-1. The planar trace argument in Section 3 of the Nash companion is local until its final continuation: Hess h is scalar hence constant, so h is quadratic; F is conformal, its holomorphic coordinate expression has vanishing Taylor coefficients of orders >=3 by these Fourier restrictions, so F is quadratic.

For q in an open region with z near +1, let b=c(p,q) be the constant coefficient. Evaluating at e=e_j and -e_j gives, using the exact quadratic expansions,

    b_j=F_j(c)+(1-z^2) partial_jj F_j(c)/2-z partial_j h(c),
    z b_3=z h(c)+z(1-z^2) partial_jj h(c)/2
                          -(1-z^2) partial_j F_j(c).

Thus b is a rational function of q on a nonempty open set (take j=1 for the third coordinate). Since (q,b) belongs to V, its rational graph closure equals V by irreducibility and dimension.

### Sphere of radius R!=1

Center the source sphere at zero and put g(p)=p·w(p). At each pole R n in the smaller patch, take small latitude circles n·p=t, t near R. Both real roots s1,s2 of s²-2ts+R²-1=0 are distinct and nonzero; for t near R their values are near R+1 and R-1. For q=s n, Q(q-p)=1, and q-p vectors on the latitude lie in an affine plane off the origin: q·(q-p)=(Q(q)-R²+1)/2, nonzero near either root because R!=1. Thus Delta is nonzero, and the two scalar functions s n·w(p)-g(p) are affine on the latitude. Subtraction makes both n·w and g separately affine on every sufficiently small latitude circle about each pole.

Taking quadratic Taylor terms in tangent coordinates at the pole shows Hess_S g is pure trace and Hess_S(n·w) is pure trace at its pole. A local scalar with pure-trace Hessian on a round sphere is affine: writing Hess g=mu metric, the curvature commutation identity gives d(mu+g/R²)=0. After subtracting a constant, Hess g=-(g/R²)metric, whose local solutions are precisely restrictions of linear functions, as seen by solving the geodesic ODE with initial value and gradient.

Write Y=w-(g/R²)p. Differentiating g=p·w twice gives

    Hess_S g(h,k)=-(h·k)g/R²+h·D_k w+k·D_h w+p·Hess_S w(h,k).

The first and last terms have zero trace-free part, so Y is conformal. This is at first only a local conformal field; global classification alone would be insufficient. We upgrade it below after addressing R=1.

### Unit sphere R=1: the missing second latitude root

When R=1 the root s=0 is degenerate and cannot be used in the Wronskian argument. We instead exploit all local circle curvatures. For any p on the patch and orthonormal tangent directions h,e, and real kappa!=0, choose

    n_c=(kappa p+e)/sqrt(1+kappa²),  t=kappa/sqrt(1+kappa²),
    q=2t n_c.

The unit sphere circle n_c·p'=t passes through p with tangent h; its geodesic curvature is kappa with chosen normal e. The displacement is

    u=q-p=((kappa²-1)p+2 kappa e)/(1+kappa²).

Here Delta!=0 because q!=0 and q-p' vectors lie in an affine plane off the origin. Consequently the function F(s)=(q-p(s))·w(p(s)) along a unit-speed local arc satisfies

    F''' +(1+kappa²) F'=0,

since every affine function of the Euclidean circle position p(s) satisfies this ODE. At s=0 the ambient acceleration is p''=-p+kappa e, p'''=-(1+kappa²)h, and the intrinsic derivatives of the tangent frame are nabla_h h=kappa e, nabla_h e=-kappa h.

For shorthand put A=D_h w, B=D_e w, C=Hess_S w(h,h), H=Hess_S w(h,e), and J=(nabla_h Hess_S w)(h,h), taking covariant derivatives of the ambient scalar components of w. Along the curve,

    w'=A,  w''=C+kappa B,  w'''=J+3 kappa H-kappa² A.

The ODE for F is therefore, after multiplying by 1+kappa²,

    [(kappa²-1)p+2 kappa e]·(J+A+3 kappa H)
       +(1+kappa²)(3p·A-3h·C-3 kappa(e·A+h·B))=0.       (5)

This polynomial identity holds for all kappa, including zero by continuation. Its cubic coefficient and the sum of its quadratic and constant coefficients give

    p·H = e·A+h·B,       e·H=h·C-p·A.                  (6)

We detail the differential consequences to close this special radius without a global branch. Write g=p·w, Y=w-gp, and S_Y(h,k)=<nabla_h Y,k>+<nabla_k Y,h> (no factor 1/2). On the unit sphere,

    D_h w = nabla_h Y+g h+(h g-<Y,h>)p,
    p·Hess_S w(h,k) = Hess_S g(h,k)-S_Y(h,k)-g<h,k>,
    tan Hess_S w(h,k) = nabla²_(h,k)Y+(h g)k+(k g-<Y,k>)h.

The first equation of (6) for perpendicular h,e yields

    (Hess_S g)^0 = 2 (S_Y)^0,                          (7)

where zero superscript means trace-free part (zero off-diagonal in every orthonormal frame characterizes a scalar tensor). The second equation of (6), by the tangential Hessian formula, gives

    <nabla²_(h,e)Y,e>=<nabla²_(h,h)Y,h>.

Equivalently the h-derivatives of S_Y(h,h) and S_Y(e,e), using parallel extensions at the point, are equal. Using (7) gives

    2 (nabla_h Hess_S g)(h,h)= h(Delta_S g)

for every unit h. Let T_ijk=nabla_i Hess_jk g and a=d Delta_S g. Homogenizing this last cubic identity yields

    Sym T_ijk=(delta_ij a_k+delta_ik a_j+delta_jk a_i)/6.

Trace j,k in dimension two. The divergence-of-Hessian identity on the unit sphere gives the left side a_i+(2/3)g_i, while the right side is (2/3)a_i. Hence a=-2 dg. The curvature commutation identity gives

    T_ijk-T_jik=-g_i delta_jk+g_j delta_ik.

Thus T_ijk+g_i delta_jk is fully symmetric, and its symmetrization is zero by the preceding formula with a=-2 dg. It follows that nabla(Hess_S g+g metric)=0. A parallel symmetric tensor on the round sphere is scalar (its endomorphism commutes with the nonzero curvature rotation), so Hess_S g+g metric is a constant multiple of the metric. Hence g is locally affine, by the geodesic argument above. Equation (7) makes Y conformal.

Now for a small latitude near its pole, q=2t n gives the affine restriction 2t n·w-g. Since g is affine and t!=0 near the pole, n·w is separately affine. This recovers exactly the local scalar and tangential conclusions of the R!=1 case.

## 5. From local spherical conformality to a rational graph

For either sphere radius we have g affine and Y=w-(g/R²)p conformal on a patch. The latitude restrictions imply that Y is the restriction of a global conformal field, not just an arbitrary local one. Center a stereographic chart at a pole R n inside the patch, with complex coordinate z=0 there. Its contravariant complex component f(z) is holomorphic by the conformal equation. In this chart n·p=R(1-|z|²)/(1+|z|²), so

    n·Y=-4R Re(conj(z) f(z))/(1+|z|²)^2.

On every small |z|=r circle, n·Y is affine in p (subtract the affine radial term from n·w, since n·p is constant on the latitude). Hence Re(exp(-i theta)f(r exp(i theta))) has no modes of absolute order >=2. Taylor expansion forces f to be a polynomial of degree at most two locally, as each coefficient of order >=3 gives a unique higher mode. Such a field extends smoothly in the opposite stereographic chart by -zeta² f(1/zeta).

The six global conformal fields are precisely skew rotations Mp and gradient fields a-(a·p)p/R² (dimension six by the same stereographic polynomial argument; independence by parity). Adding the affine radial trace gives on the patch

    w(p)=a+Mp+c p+(d·p)p

with constant real a,c,d and skew M. Subtract the Killing trace and corresponding target coefficient a+Mq. For q in an open part of the shell |R-1|<|q|<R+1 whose intersection circle lies in the patch, choose D=Q(q)-R²+1 nonzero and L=(Q(q)-R²-1)/2. Equation (2) on that circle reads

    p·(b(q)-a-Mq+L d)=q·(b(q)-a-Mq)-Lc.

Since q·p=(Q(q)+R²-1)/2 there, the vector on the left is parallel to q. Solving for its scalar coefficient gives

    b(q)=a+Mq+2L(c+q·d)q/D-Ld.

Such an open set exists, for example use the small latitude circles with the root s near R+1. By Section 2 this coefficient is in V over q. It is rational in q, so its graph closure equals V by irreducibility and dimension. This completes the local two-branch reduction for all source geometries.

## 6. Self-rigidity and incidence counting

We have proved that dim_R E>=2 implies V is the closure of a rational graph v=A/B, with a reduced common denominator and real coefficients (the graph is real-defined, hence the rational functions are real). Any finite point of V satisfies B(x)y_i=A_i(x). The positions in B=0 admitting such lifts lie in the common zero locus of B and all A_i, of complex dimension at most one by the reduced presentation. Thus shrink the exceptional source patch away from B=0; then w(p)=v(p). The initial target branch also equals v on its regular open region. The identity (2) extends on every source unit sphere by polynomial continuation after clearing denominators. Therefore the rational field has a two-dimensional regular exceptional locus. The rational-motion theorem cited above forces it to be Killing. Its graph is already closed, so V is exactly that graph.

For every other irreducible V, E has real dimension at most one. Bounded-complexity semialgebraic sets of that dimension are covered by boundedly many bounded-degree complex curves and points: take the squarefree product of predicate polynomials in a quantifier-free description of E. Every point lies in its zero set; at a smooth real point of that hypersurface signs are locally constant along a real surface sheet, contradicting dimension one. Hence E is in its singular locus, of complex dimension <=1 and bounded degree. This argument and uniform real quantifier elimination give constants depending only on the input description bounds.

Edges incident to E cost O_V(n), as in A71: any complex irreducible curve meets a unit sphere in boundedly many points unless contained, and at most two distinct real unit spheres contain the same complex curve. All remaining actual marked neighbors of p lie in C(p,a_p), of real dimension <=1. In a quantifier-free bounded-complexity description of C(p,a_p), take the product of those predicate polynomials not identically zero on S_p. Every point of C must be a zero of some such predicate, since otherwise signs would be locally constant on a two-dimensional sphere patch. The product is proper on the irreducible sphere and has uniformly bounded degree. This gives a reciprocal proper spherical-section marking regardless of which lift was selected at each vertex. Apply A71 to get O_V(n^(4/3)), add the exceptional edges, and conclude.

The three proof inputs from earlier repository work are pinned above; the Wronskian continuation, non-umbilic local smoothing, and unit-radius circle-curvature argument are new prose arguments. Standard tools used are finite etale restriction of a generically finite characteristic-zero morphism, semialgebraic quantifier elimination/stratification, the holomorphic implicit/Weierstrass/Morse lemmas, and elementary Gauss-Codazzi/curvature identities. Independent review should in particular check Sections 2-3 and the special-radius differential calculation (5)-(7).
