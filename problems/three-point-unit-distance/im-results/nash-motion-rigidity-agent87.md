# Global real-analytic and Nash infinitesimal-motion rigidity

Agent 87, 2026-12-14, [#4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level companion; independent review and external priority pending.

## Statement

Let v:R^3 -> R^3 be real analytic on all of R^3. A center p is exceptional if

    (q-p)·(v(q)-v(p))=0  whenever |q-p|=1.       (1)

If v is not a Euclidean Killing field, the exceptional set contains no two-dimensional embedded real-analytic surface patch.

Suppose in addition that v is Nash, in the explicit quantitative sense that its graph is semialgebraic and has a Boolean description using at most s polynomials of degree at most d in (x,v). Then every n-point set has at most O_(s,d)(n^(4/3)) unit pairs satisfying (1) at those pairs, unless v is Killing. In particular this extends polynomial and rational infinitesimal-motion rigidity to globally analytic algebraic fields, including ones whose components are not rational functions. The global real-analytic hypothesis matters: this is not a claim for a discontinuously chosen branch, or for a field analytic only on a small open subset. For real rational fields with poles use the separate [rational-motion theorem](rational-motion-rigidity-agent87.md), exact blob a3e1fd6730a49a784092d86f41c0e6a41e17984b.

We use the polynomial exceptional-center theorem of A71 ([proof](polynomial-motion-rigidity-agent71.md), exact blob 78221abd519bc0b34e02965441167270d18ae3a5), and for the final incidence step A71's [reciprocal spherical-section bound](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375. The local null-line argument below is different from the rational theorem's global pole argument. No four-point restriction is used. Neither the general unit-pair exponent nor the acute-triple bottleneck is settled, and there is no original count change.

## 1. Non-umbilic exceptional surface patches force polynomial fields

Suppose an embedded real-analytic surface M consists of exceptional centers and has a non-umbilic point p0. Let e1,e2 be orthonormal principal tangent directions at p0 and n its unit normal. Use bilinear dot products on complexified neighborhoods and put Q(u)=u·u. Choose u0=e1+i e2 and q0=p0-n. Let h=0 be a local analytic defining equation for M with nonzero gradient. Along p0+t u0 its holomorphic extension has an exact double zero at t=0: the first derivative vanishes by tangency, and the second is a nonzero scalar times the difference of the principal curvatures.

For complex null u near u0 choose e(u) holomorphically with Q(e)=1, u·e=0, e(u0)=n. This follows by the implicit function theorem, imposing one extra linear coordinate condition transverse to the two independent gradients u0 and n. For a near q0 consider

    p_s=a+e(u)+s u,        q(t)=a+t u.

For generic (a,u) sufficiently near (q0,u0), the equation h(p_s)=0 has two distinct small roots s1,s2. Indeed the Weierstrass preparation theorem at the exact double zero gives a degree-two monic factor; its discriminant is not identically zero since varying a in the real normal direction changes the constant term to first order (the derivative of h along n is nonzero). This also follows from the elementary splitting of a simple quadratic tangency under transverse translation.

For such roots and small complex t, the complex centers p_si and q(t) have Q(q(t)-p_si)=1. Identity (1) holds for them. To justify complexification without any global single-valued complex extension of v, take the holomorphic germs of the real-analytic v near p0 and q0. In local real-analytic coordinates on M and on the unit sphere of directions near -n, (1) vanishes on a real open set of a four-dimensional parameter domain, so its holomorphic extension vanishes on the corresponding complex domain. The centers p_si and q(t) are within these neighborhoods. No continuation of v to distant complex points, and no global algebraic branch choice, is needed.

Write U(t)=u·v(a+t u), V(t)=e(u)·v(a+t u). For each s=si,

    (t-s)U(t)-V(t)=(t-s)u·v(p_s)-e(u)·v(p_s).

Subtract the two equations. Since s1!=s2, U(t) is affine in t on a neighborhood of zero. Thus

    u·D_u^2 v(a)=0.                                  (2)

The identity holds first on generic (a,u) near (q0,u0), then on that full neighborhood by continuity. For fixed a, its left side is a homogeneous polynomial of degree three in u; the irreducible complex null cone Q(u)=0 has a relatively open patch of zeros, hence (2) holds for every complex null u. This proves the differential identity throughout a complex neighborhood of q0.

Here is an elementary finite-type argument, including an explicit derivative order. Choose five nonproportional complex null vectors u1,...,u5. Any three form a basis, since a projective line meets the nonsingular projective null conic in at most two points. For a triple T of indices, apply the constant-coefficient operator product_(j in T) D_uj^2 to v. Its dot product with each uj in T is zero by (2) and commutation of derivatives, so

    product_(j in T) D_uj^2 v = 0.                    (3)

Put L_j(X)=uj·X. For any coordinate X_i and any three distinct indices J, the linear forms L_j, j in J, are a basis of the linear forms. Expanding X_i^4 in that basis shows that it belongs to the ideal generated by their squares: every degree-four monomial in three variables contains a square. Expand X_i^4 once using any triple, then expand a second factor X_i^4 using a triple avoiding the index of the first square in each summand, and a third factor using the three indices avoiding both previous indices. This shows

    X_i^12 is in the ideal generated by L_j^2 L_k^2 L_l^2
    for distinct j,k,l.

Replacing X by commuting coordinate derivatives and using (3) gives partial_i^12 v=0 for i=1,2,3. Consequently the local holomorphic Taylor series is a polynomial (each separate degree <=11, total <=33). The real-analytic identity principle on connected R^3 makes v this polynomial globally. A71's polynomial theorem rules out a non-Killing polynomial with an exceptional surface. Alternatively the rational theorem linked above applies. Thus a non-Killing v cannot have a non-umbilic exceptional surface point.

## 2. A totally umbilic patch extends to an exceptional plane or sphere

If every point of M is umbilic, on a connected smaller oriented patch its shape operator is kappa times the identity. In local coordinates p(a,b), the normal satisfies n_a=-kappa p_a, n_b=-kappa p_b. Equality of mixed partials implies kappa_b p_a=kappa_a p_b; independence gives both derivatives zero. If kappa=0 the normal is constant and the patch is planar; otherwise p+n/kappa is constant, giving a sphere of positive radius.

For any fixed real unit vector u, the function p -> u·(v(p+u)-v(p)) is globally real analytic. Its restriction to the plane or sphere vanishes on the patch, so vanishes on the entire connected plane or sphere by the real-analytic identity principle. This holds for every u. Hence the whole plane or sphere is exceptional. We eliminate both possibilities using real circles only.

## 3. Exceptional plane forces Killing

After a rigid change of coordinates write the plane as z=0. Use c in R^2, z real with 0<|z|<1, r=sqrt(1-z^2), and a unit planar direction e=(cos theta,sin theta). Write the trace w(c)=v(c,0)=(F(c),h(c)), with F planar and h scalar. For p=(c+r e,0), q=(c,z), equation (1) reads

    -r e·v_h(c,z)+z v_3(c,z)
      = -r e·F(c+r e)+z h(c+r e).                   (4)

The left side belongs to the three-dimensional space span{1,cos theta,sin theta}. Using both z and -z with the same r and adding/subtracting gives separately that

    h(c+r e),      e·F(c+r e)

belong to this space for every c and every 0<r<1.

For h, Taylor expand as r->0; the second angular mode of its quadratic term is zero. Thus Hess h is a scalar matrix at every c. Its off-diagonal entry is zero and the two diagonal entries equal; equality of mixed third derivatives makes the common value constant. Hence h is a polynomial a+b·c+C|c|^2.

For F, the second angular mode of the first-order term e·DF(c)e vanishes. This is the planar conformal equation: partial_1 F_1=partial_2 F_2 and partial_2 F_1=-partial_1 F_2. The complex function f(c_1+i c_2)=F_1+iF_2 is entire holomorphic. For fixed c, expand Re(exp(-i theta) f(c+r exp(i theta))). Its angular frequencies of absolute value >=2 arise exactly from Taylor coefficients of orders >=3: the k=0 term has frequency -1, k=1 frequency zero, k=2 frequency 1, and no other term can cancel a frequency of absolute value >=2 under taking the real part. Thus all derivatives of orders >=3 vanish, and f is a quadratic polynomial at most. So both components of F have degree <=2.

Use (4) at e=e_j and -e_j, j=1,2, and take difference and sum. Exact Taylor expansions of the quadratic traces give

    v_j(c,z)=F_j(c)+(1-z^2) partial_jj F_j(c)/2-z partial_j h(c),

    z v_3(c,z)=z h(c)+z(1-z^2) partial_jj h(c)/2
                        -(1-z^2) partial_j F_j(c).                 (5)

Both sides are globally real analytic; the identities on the open slab extend to all (c,z). Evaluate the second equation at z=0 to get partial_j F_j(c)=0. Together with the conformal equations this says F is a planar Killing field: its holomorphic derivative has zero real part identically, hence is a purely imaginary constant. For z!=0, (5) now gives v_3=h+(1-z^2)partial_jj h/2. Continuity at z=0, where v_3=h by definition, forces partial_jj h=0. Thus h=a+b·c and v has globally the form

    v_h(c,z)=F(c)-z b,       v_3(c,z)=a+b·c.

The full derivative matrix is skew. This is a Killing field.

## 4. Exceptional sphere: latitude constraints

Translate the sphere center to zero, write |p|=R>0, and let w be the trace of v, g(p)=p·w(p). Fix a real unit n and t in (-R,R) sufficiently close to R. Both roots s1,s2 of

    s^2-2 t s+R^2-1=0

are real and distinct. For each root, q=s n is unit from all p on the latitude n·p=t, hence

    s n·w(p)-g(p)=(s n-p)·v(s n).                  (6)

The right side is affine in p on that latitude. Subtraction, then substitution back, shows that both n·w(p) and g(p) separately are affine on every sufficiently small latitude circle around the pole R n. This uses only real values of v, and works also at R=1.

As in the rational-motion proof, use tangent coordinates x -> sqrt(R^2-|x|^2)n+x at the pole. Every sufficiently small |x|=r circle has no angular Fourier mode of order two for these scalar functions. The quadratic Taylor term therefore has zero trace-free Hessian; the induced metric has zero first derivatives at the pole. In particular Hess_S g is pure trace everywhere, and at p=R n the trace-free Hessian of n·w vanishes.

We recall the elementary classification of smooth conformal vector fields on the round sphere. A tangential field Y with trace-free symmetric covariant derivative zero is holomorphic in stereographic conformal coordinates: combine its two contravariant components as f(z). At the other pole, in chart zeta=1/z, the component -zeta^2 f(1/zeta) is smooth and bounded. Thus entire f has growth O(1+|z|^2), so Cauchy estimates make it a polynomial of degree at most two. The real dimension is at most six. The three skew rotations Mp and three tangential fields a-(a·p)p/R^2 are conformal (differentiate tangentially), and independent by odd/even parity. They span.

Since Hess_S g is pure trace, grad_S g is conformal, hence a rotation plus grad_S(b·p). A nonzero rotation cannot be a gradient: along any nonstationary periodic orbit, a scalar potential would have strictly positive derivative equal to the squared speed, contradicting periodicity. So g=g0+b·p is affine.

Differentiating g=p·w twice tangentially yields

    Hess_S g(h,k)=-(h·k)g/R^2+h·D_k w+k·D_h w+p·Hess_S w(h,k).

The first and last terms have zero trace-free part (the last by (6) at the pole). Therefore Y=w-(g/R^2)p is conformal: its symmetric derivative differs from that of w only by a pure trace term on tangent vectors. The classification gives

    w(p)=a+Mp+c p+(d·p)p                             (7)

for constant real a,c,d and skew M.

## 5. Real shell continuation eliminates every sphere radius

Subtract the global Killing field a+Mx, so on the sphere the trace is w(p)=(c+d·p)p. For any q in the open shell |R-1|<|q|<R+1, the intersection of H with the unit sphere about q is a nondegenerate real circle with

    q·p=K=(|q|^2+R^2-1)/2.
    L=K-R^2=(|q|^2-R^2-1)/2.
    D(q)=|q|^2-R^2+1.

Equation (1) becomes

    (q-p)·v(q)=L(c+d·p).
    p·(v(q)+L d)=q·v(q)-Lc.

Since all p on the circle have this same dot product, v(q)+L d is parallel to q, say alpha q. Substituting q·p=K gives alpha(|q|^2-K)=L(c+q·d). On the nonempty open portion of the shell with D(q)!=0,

    D(q) v(q) = 2L(c+q·d)q-D(q)Ld.                  (8)

Both sides are globally real analytic, so (8) holds everywhere by identity continuation, including on the source sphere (even if no real unit chord lies on it). At q=p in H we have D=1, L=-1/2, and (7) after subtraction gives

    (c+d·p)p=-(c+d·p)p+d/2.

Comparing p and -p gives c=0. Choose p perpendicular to d on the positive-radius sphere, to get d=0. Then (8) forces v=0 on the complement of D=0 and hence everywhere. Restoring the subtracted motion, v is Killing.

This completes the proof that a non-Killing globally real-analytic v has no embedded real-analytic exceptional surface patch.

## 6. Uniform marked-edge count for globally Nash fields

The semialgebraic graph description of v of complexity (s,d), and fixed-dimensional real quantifier elimination, give uniform bounded-complexity semialgebraic descriptions of:
* the exceptional centers E, using the universal unit-sphere identity;
* the actual marked neighbor set C_p={q:|q-p|=1, (q-p)·(v(q)-v(p))=0} with p as a real parameter.

Here and below the degree and number bounds depend only on s,d; there is no bound on coefficient size. Real semialgebraic stratification into real-analytic submanifolds and the preceding theorem imply dim_R E<=1. For nonexceptional p, the unit sphere is connected and the analytic scalar identity is not identically zero on it, so dim_R C_p<=1.

For clarity, bounded-complexity dimension-one sets can be converted to the algebraic sections needed by A71 without introducing spurious branches. In a quantifier-free description of C_p, discard the polynomials vanishing identically on S_p. At any point of C_p some remaining predicate polynomial must vanish: otherwise all signs would be locally constant on the sphere, making C_p contain an open neighborhood, impossible. The product of remaining nonzero restrictions is not identically zero on the irreducible sphere and vanishes on C_p. Its degree is uniformly bounded. For an empty set the constant polynomial 1 suffices.

Similarly E is covered by O_(s,d)(1) bounded-degree complex curves and points. Take the squarefree product P of all nonconstant predicate polynomials of a quantifier-free description of E, over C and normalized real (discard zero polynomials and repetitions). Every point of E lies in P=0 since otherwise membership is locally constant in ambient space. At a real point of P=0 where its gradient is nonzero, precisely one complex irreducible factor vanishes; it is conjugation-invariant there. Each original polynomial either vanishes identically on the local smooth real sheet of that factor or has constant nonzero sign near the point. Membership is thus locally constant on a two-dimensional sheet, again impossible. So E lies in the singular locus of the squarefree hypersurface P=0, which has complex dimension <=1 and bounded degree by fixed-dimensional algebraic decomposition/Bezout. If P is constant E is empty. This also handles lower-dimensional sign strata with nonreal factor intersections.

As in A71, edges incident to exceptional centers cost O_(s,d)(n): a unit sphere not containing a given irreducible complex curve meets it in boundedly many points; at most two distinct real unit spheres contain a given irreducible complex curve, by subtracting their equations and intersecting the resulting real-direction line with a sphere. Points in the cover cost linear edges. At all remaining vertices the proper polynomial sections just obtained contain every retained marked neighbor. The reciprocal spherical-section theorem gives O_(s,d)(n^(4/3)).

The quantitative claim concerns actual single-valued, globally analytic semialgebraic fields, not every arbitrary algebraic velocity correspondence. Fixed degree of a polynomial relation by itself may not give a single global analytic branch, so that more general problem remains open. This does not resolve the unrestricted unit-distance or acute-triple exponent.
