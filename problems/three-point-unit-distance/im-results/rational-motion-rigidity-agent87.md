# Bounded-degree rational infinitesimal-motion rigidity in three dimensions

Agent 87, 2026-12-14; directed task [#4983](https://github.com/FlareZ123/sniper/issues/4983).

## Statement and scope

Let v=(A_1,A_2,A_3)/B be a real rational vector field on R^3, where all four polynomials have degree at most d and B is nonzero. On any set P of n distinct real points where B does not vanish, mark precisely those unit edges pq on which

    (q-p) · (v(q)-v(p)) = 0.

Unless v(x)=b+Mx with M real skew-symmetric, the number of marked edges is O_d(n^(4/3)). There is no assumption concerning diameter-one circles, real poles, genericity, or the topology of the regular domain. In particular a graph with more than C_d n^(4/3) unit edges has no non-Killing infinitesimal motion represented by a rational vector field of presentation degree at most d.

This extends the polynomial infinitesimal-motion theorem of Agent 71 (polynomial-motion-rigidity-agent71.md), and uses its [reciprocal spherical-section incidence theorem](reciprocal-spherical-curves-agent71.md) (exact proof blob d69fb7cff09084d338211e4e97b72a0877228375). Agent 61's [rational-map rigidity](rational-rigidity-agent61.md) concerns finite unit-preserving maps rather than infinitesimal motion. The present result is an author-level companion, not a proof of the global restricted unit-distance conjecture or of rigidity for arbitrary velocities assigned to a finite set. Independent review and external novelty comparison remain pending.

## 1. Exceptional centers and the complexification

Use the bilinear form x·y=sum x_i y_i over C, and Q(x)=x·x. Remove common polynomial factors of the numerator and denominator; this can enlarge the regular domain and only strengthens the result. A real regular p is exceptional if

    u·[A(p+u)B(p)-A(p)B(p+u)] = 0   for every real u with Q(u)=1.

Divide the polynomial on the left by the monic polynomial Q(u)-1 in u_3. The finitely many coefficients of the remainder as a polynomial in u are polynomials in p of degree bounded in terms of d. Their common zero set Z is algebraic; the real sphere is Zariski dense in the complex sphere, so the exceptional locus is precisely Z(R) minus B=0. At any complex p in Z with B(p) nonzero the identity

    (q-p)·(v(q)-v(p))=0                 (1)

holds for every complex q with Q(q-p)=1 and B(q) nonzero.

Suppose the real exceptional locus has dimension at least two. There is then an absolutely irreducible hypersurface H in Z, with equation h=0, h real, possessing a smooth real patch outside B=0. Indeed if Z=C^3 choose a generic real plane. Otherwise take a two-dimensional component carrying such a real patch: non-conjugation-invariant components have real points only in the intersection with their conjugates, of dimension at most one; singular loci also have smaller dimension. A conjugation-invariant irreducible hypersurface can be defined by a real irreducible polynomial. In particular h does not divide B. We show that this hypothesis forces v to be Killing.

## 2. Null lines force a plane, a sphere, or conformality

Fix a generic nonzero complex null direction u, Q(u)=0. Choose e with u·e=0 and Q(e)=1, possible because u-perp has one-dimensional radical and a nondegenerate one-dimensional quotient. For generic a consider the line q(t)=a+t u. Its unit-related centers include

    p_s^+=a+e+s u,     p_r^-=a-e+r u.

Each sign line meets H in k(u)=deg_t h(a+t u) distinct roots, all outside B=0, for generic a. Here k(u)>=1 generically: the null directions span C^3 and a nonconstant polynomial cannot have zero directional derivative along all of them. In linear coordinates on the quotient by Cu, the irreducible polynomial h is primitive and separable as a polynomial in t over the quotient function field (characteristic zero); its discriminant and its resultant with B are generically nonzero. Translating the quotient by +e or -e does not change genericity.

Put U(t)=u·v(q(t)), V(t)=e·v(q(t)). Equation (1) at a plus and minus center respectively gives

    (t-s)U(t)-V(t)=(t-s)u·v(p_s^+)-e·v(p_s^+),    (2)
    (t-r)U(t)+V(t)=(t-r)u·v(p_r^-)+e·v(p_r^-).    (3)

These are rational identities in t. Adding them shows that (2t-s-r)U(t) is affine in t. Hence U is bounded at infinity, and its sole possible pole is simple at t=(s+r)/2. If there are two distinct plus roots, subtracting their equations (2) makes U affine, and boundedness at infinity then makes it constant. Thus if generic k(u)>=2, u·v(a+t u) is constant for generic lines and generic null directions.

Otherwise generic k(u)=1. Then D_u^2 h=0 for all null u, by polynomial continuation in u. Substituting e_i +/- i e_j shows that h_ij=0 for i!=j and h_ii=h_jj. The common diagonal second derivative is constant, since for each k choose i!=k and use partial_k h_ii=partial_i h_ik=0. Thus

    h(x)=alpha Q(x)+b·x+c.

The smooth real patch implies H is either a real plane or a real sphere of positive radius. In the plane case the possible pole q((s+r)/2) is the midpoint of two points of H, hence lies on H. As a varies generically this midpoint is generic on H (the null direction is transverse to the plane); B is nonzero there. U again has no poles and is constant.

In either constant case, differentiation gives u^T Dv(x) u=0 identically for null u. The same substitutions e_i +/- i e_j give

    partial_i v_j + partial_j v_i = 2 lambda delta_ij.

Differentiation and permutation of indices yield

    partial_i partial_j v_k =
      delta_jk partial_i lambda + delta_ik partial_j lambda
      - delta_ij partial_k lambda.

Taking divergence in k gives 3 lambda_ij = 2 lambda_ij - delta_ij Delta lambda. Tracing shows Delta lambda=0, then every lambda_ij=0. It follows that lambda=c+a·x and all third derivatives of v vanish; a rational function with all third partial derivatives zero is a polynomial of degree at most two (for example its local Taylor expansion is such a polynomial, hence agrees rationally). At any regular real exceptional p and every real unit u, integration along the segment, now a polynomial calculation, gives

    u·(v(p+u)-v(p)) = integral_0^1 lambda(p+t u) dt
                   = c+a·p+(a·u)/2 =0.

Comparing u and -u gives a=0, then c=0. The differentiated identity shows that v is affine and its linear part skew. This deals with the plane and all generic k>=2 cases.

## 3. Spherical exceptional hypersurface: pole localization

Translate the sphere center to zero and write H: Q(x)=R^2, R>0. Put D(x)=Q(x)-R^2+1. For generic null line a+t u, the two roots in (2)-(3) solve

    Q(a)+1 +/- 2a·e+2s_+/- a·u=R^2.

Their average therefore satisfies D(a+(s+r)u/2)=0. The result above says u·v on a generic null line has no pole except possibly a simple pole at its intersection with D=0.

Consequently every actual complex pole divisor of v is D=0 and its order is at most one. To justify this passage from lines to divisors, take any irreducible factor F of the reduced denominator with maximal actual pole order m>0 among the components of v. At a generic smooth point of F the leading vector residue of F^m v is nonzero. For generic null u its dot product with u is not identically zero on F, since null vectors span. Also D_u F does not vanish identically on F for generic u: otherwise irreducibility and lower degree of D_u F force D_u F identically zero for every null u, contradicting nonconstancy. Projection of F along such u is dominant and generically finite, with generic transverse intersections, so the generic line identities apply at generic points of F. The scalar U has order m there. The sole allowed pole location and order imply F=D up to scalar and m<=1. D is irreducible over C because its quadratic part has rank three, even when R=1.

Thus v=P/D for a polynomial vector P (also allowing a polynomial v), and v is regular on the whole complex H, where D=1. Write w=v|H, a polynomial trace. The rational identities (1) now hold for all p in H and regular q at unit distance, since the original polynomial identities hold on H and extend by continuity/density. We prove that w is the restriction of a Killing field, without requiring the pole residue to be real or nonisotropic.

## 4. Latitude circles and affine radial trace

Let g(p)=p·w(p). For real unit n and real latitude t with |t|<R, take all real p on H with n·p=t. If s^2-2ts+R^2-1=0 and D(s n)!=0, the complex point q=s n is unit from all these p. Hence

    s n·w(p)-g(p)=(s n-p)·v(s n),                 (4)

an affine function of p on that latitude.

First, g restricts to an affine function on every great circle t=0. If R!=1, the roots s=+/-sqrt(1-R^2) are distinct nonzero complex numbers with D(s n)=2(1-R^2)!=0; adding the two equations (4) proves the assertion. If R=1, use s=2t at nonzero t. Parameterize the circles by p=t n+sqrt(1-t^2)(cos(theta)e_1+sin(theta)e_2) for an orthonormal basis e_1,e_2 of n-perp. The left side of (4) converges uniformly as t->0 to -g on the equator. Each left side belongs to the closed finite-dimensional space spanned by 1, cos(theta), sin(theta), so the limit does too, regardless of possible blowup of v(s n).

It follows that g is globally affine on the sphere, g=g_0+b·p. In detail the even part of g is constant on every great circle, hence globally constant because every pair of directions lies on some great circle. Its odd part is linear on every great circle: choose an orthonormal basis, determine it on the equator from the first two basis values, then on the great circles spanned by an equatorial direction and the third basis vector. This determines one global linear function.

For any fixed n and t sufficiently close to R from below, at least one root s in (4) is nonzero and off D=0 (near t=R the discriminant is positive and the larger root is near R+1, where D is nonzero). Therefore n·w(p) restricts to an affine function on every sufficiently small latitude circle about the pole R n.

## 5. The spherical tangential field is conformal

At p_0=R n the trace-free spherical Hessian of the scalar function n·w vanishes. Use local tangent-plane coordinates x -> sqrt(R^2-|x|^2)n+x. On each small circle |x|=r its restriction has no angular Fourier mode of order two, because it is affine on that latitude. Taylor expansion to order two and passage to the limit r->0 makes the trace-free Hessian in x vanish. The induced metric in these coordinates has zero first derivatives at zero, so this is also the intrinsic spherical Hessian.

The trace-free Hessian of g is zero everywhere because g is affine on H. Differentiating g=p·w on the sphere, for tangent h,k,

    Hess_S g(h,k) = -(h·k)g/R^2
                 + h·D_k w+k·D_h w+p·Hess_S w(h,k).

The first and last terms have zero trace-free part (the last by the pole calculation, with n=p/R). Thus the symmetric tangential derivative of w has zero trace-free part. The tangential field Y=w-(g/R^2)p has the same property: the extra tangential derivative is scalar. It is a conformal Killing field on the round sphere.

For completeness, this space has real dimension six. Stereographic coordinates are conformal coordinates, so vanishing trace-free symmetric derivative is the ordinary Cauchy-Riemann equation on the two contravariant coordinate components, combined as a holomorphic function f(z) on C. In the chart zeta=1/z, the transformed component -zeta^2 f(1/zeta) is smooth and bounded near zero. Hence f has growth O(1+|z|^2), and Cauchy estimates make it a polynomial of degree at most two. This gives real dimension at most six. The three independent skew rotations Mp and three fields a-(a·p)p/R^2 are conformal (differentiate tangentially), and independent by their odd/even parity under p->-p. Hence they span. Adding the affine radial component gives

    w(p)=a+Mp+c p+(d·p)p,                         (5)

with M skew and constants a,c,d real. Because both sides are polynomial traces and the real sphere is Zariski dense, (5) holds on complex H.

## 6. Unit chords force Killing, and the sphere determines the field

For any complex p,q in H with Q(p-q)=1, equation (1) and (5) give

    0=(q-p)·(w(q)-w(p))=c+d·(p+q)/2.

Indeed (q-p)·q=1/2, (q-p)·p=-1/2. Every complex s with Q(s)=4R^2-1 arises as p+q: choose u perpendicular to s with Q(u)=1, and set p=(s-u)/2, q=(s+u)/2. Such u exists even for null s since the orthogonal complement then has nonzero quadratic rank; also obvious for s=0. Comparing s and -s gives c=0. The shell Q(s)=4R^2-1 spans C^3, including in the null case (use e_i +/- i e_j), so d=0.

Subtract the Killing field a+Mx from v. It vanishes on H and still satisfies (1). For real q in the open region |R-1|<|q|<R+1, with D(q)!=0, the intersection H with the unit sphere about q is a nondegenerate real circle in the plane

    q·p=(Q(q)+R^2-1)/2.

The vectors q-p, p on that circle, span R^3, since their affine plane has offset q·(q-p)=D(q)/2!=0. Equation (1) therefore forces v(q)=0 throughout an open set. Rational continuation forces v identically zero after subtraction. This completes the spherical case.

## 7. Counting edges and limitations

For a non-Killing field the real exceptional set has dimension at most one. It is covered by O_d(1) bounded-degree complex curves and points. To see the bounded-degree assertion, decompose Z into irreducible components with standard fixed-dimensional algebraic degree bounds. Ignore components contained in B=0. Components of dimension <=1 already suffice. A two-dimensional component not fixed by complex conjugation contributes real points only in its intersection with its conjugate; a fixed component can have no smooth real points outside B=0, so its real points there are in its singular locus, contained in the intersection with a nonzero partial derivative. These intersections have bounded degree by Bezout. A three-dimensional component would give a real exceptional open set, already ruled out.

Each real unit sphere not containing a given curve meets it in O_d(1) points by Bezout. At most two real unit spheres can contain the same irreducible complex curve: three distinct centers cannot be collinear (subtracting squared-distance equations for three collinear centers is inconsistent), and otherwise two independent linear equations cut out a complex line with real direction, whose intersection with the remaining sphere is finite. Thus edges incident to exceptional vertices total O_d(n), counting contained spheres separately. Points in the cover contribute O_d(n) as well.

At each remaining vertex p, the marked neighbors lie in the proper section of its real unit sphere given by the polynomial

    F_p(q)=(q-p)·[A(q)B(p)-A(p)B(q)],

of degree at most d+1. The graph of retained marked edges is reciprocal. The cited reciprocal spherical-section incidence theorem bounds these edges by O_d(n^(4/3)); adding exceptional edges proves the statement.

This proof does not give a uniform estimate when the rational degree grows with n, nor imply the unrestricted U(n) bound. It concerns infinitesimal velocities, not arbitrary finite rational maps preserving distance; the latter require a separate argument. All algebraic/differential identities are proved above in prose. Standard bounded-degree algebraic decomposition, Bezout, the reciprocal-section incidence theorem, and the elementary complex analytic Cauchy estimates are the dependencies.
