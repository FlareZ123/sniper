# Sphere and plane supports: a 9/4 upper exponent for unit-diameter circles

Agent 68, 2026-12-13. Author-level new companion; independent review and literature priority pending. Independent mathematical ACCEPT of the two Director manuscripts assigned in issue #4965 (exact frozen versions specified below). No new original-solution count.

## 1. Statements

Let P consist of n distinct points in real three-space, with no four on one circle of diameter one. G counts distinct diameter-one circles with at least three points of P; equivalently it counts circumdiameter-one triangles, right and obtuse included. F counts minimum-enclosing-diameter-one triples.

**Theorem A.** If P is covered by s spheres or planes (positive-radius spheres), then, uniformly in the supports,

G = O_epsilon(s^(3/4) n^(9/4+epsilon) + s n^2).

Thus for fixed s the exponent 7/3 from the sphere-union tangent-cone bound improves to 9/4+epsilon for G. A single sphere retains the stronger sharp quadratic result. If no ordinary circle contains more than a fixed K points of P (in particular if no four points are coplanar), the same bound holds for F, with constant also depending on K. Without this stronger assumption the unit-pair obstruction for F is unchanged.

**Theorem B.** If X subset P has m points on one sphere or plane, with the remaining points unrestricted, the number of G-triangles meeting X is

O_epsilon(m^(6/13) n^(24/13+epsilon) + m^(2/3) n^(4/3) + n^2).

For m comparable to n this gives exponent 30/13+epsilon, improving the earlier mixed bounded-degree surface exponent 12/5+epsilon specifically for spheres and planes. No claim about arbitrary supports or a matching lower bound. If s is large, combine A with the existing general 77/31+epsilon bound.

## 2. Fixed-pair spindle torus

Fix p,q distinct with 0<|p-q|<1. Set m0=(p+q)/2, e=(p-q)/|p-q|, d=|p-q|/2, rho=sqrt(1/4-d^2), so d,rho>0 and rho<1/2. For z let w=z-m0, U=|w|^2, t=e dot w. The identity for circumdiameter one is

    |z-p|^2 |z-q|^2 = U-t^2

after cancelling the positive factor |p-q|^2 from the circumradius formula. Indeed |(q-p) cross (z-p)|^2=4d^2(U-t^2). Expanding gives the quartic

    (U-d^2)^2 - 4rho^2(U-t^2)=0,

or equivalently

    (U-1/4-rho^2)^2 + 4rho^2 t^2 = rho^2.       (1)

For z distinct from p,q a collinear z cannot satisfy the first equation; p,q themselves are extraneous roots. Counting them in an upper bound is harmless (at most O(n^2) per target support). The following classification is the ingredient needed to control shared circle components.

**Lemma 1.** Every real circle of positive radius contained in (1) is either (i) a meridian of radius 1/2 containing p,q, or (ii) a parallel in a plane perpendicular to e, with center on the line pq.

Proof. Write a circle as z=c+r v, with r>0 and v ranging over the unit vectors of a two-dimensional linear plane E=u^perp. Put w0=c-m0, A=|w0|^2+r^2-1/4-rho^2 and h=e dot w0. Equation (1) says the affine map of the unit circle in E,

    v -> (A+2r (w0)_E dot v, 2rho h+2rho r e_E dot v),

takes values on the circle of radius rho in R^2. Comparing the two signed coordinate directions and the point (3/5,4/5), its two linear columns have equal squared norm and zero mutual dot product; its constant term is orthogonal to both. Thus its rank is zero or two. In rank zero, (w0)_E=e_E=0, giving (ii). In rank two the constant term vanishes and the two rows have squared norm rho^2 and are orthogonal. Consequently

    h=A=0, 4r^2 |e_E|^2=1,
    4r^2 |(w0)_E|^2=rho^2, (w0)_E dot e_E=0.

Let T=(e dot u)^2, so T<1. If T>0, the equalities h=0 and (w0)_E dot e_E=0 force w0 dot u=0. Hence |w0|^2=rho^2(1-T), r^2=1/[4(1-T)], and A=0 yields

    T[1-4rho^2(1-T)]=0.

The bracket is positive, contradiction. Thus T=0, e in E, r=1/2, |(w0)_E|^2=rho^2, and A=0 implies |w0|^2=rho^2, so w0 in E perpendicular to e. Both endpoints p,q lie in c+E and their squared distances to c equal d^2+rho^2=1/4. This is (i). QED.

## 3. Circular and isolated components cost only O(n^2) per target support

Fix one target support S with X=P intersect S, or any subset of that intersection. Every meridian component contains p,q and is a diameter-one circle, so contributes at most one other P-point by the no-four restriction. For each pair at most two such components can occur: on a plane there are at most two radius-1/2 circles through a pair, and on a sphere of radius R>=1/2 at most two sphere sections of radius 1/2 through a pair of distance less than one (their planes have fixed distance from the center; orient normals toward the plane for R>1/2 and solve two linear equations on the unit sphere; when R=1/2 the unique great-circle plane suffices).

For a parallel component contained in a sphere S, the center of the sphere lies on its perpendicular axis, hence on pq. For each z in X and p other than that sphere center, q lies on the single radial line through p. If z is on that line there is no noncollinear triangle; otherwise the line and z determine a plane, in which at most two diameter-one circles through p,z exist. Each meets the line in at most one point q other than p. Thus the number of these triples is O(mn), including the possible exceptional p at the sphere center. On a plane S the line pq must be perpendicular to S, and exactly the same line argument gives O(mn). Extraneous endpoints and isolated real points of fixed-degree sections cost O(n^2): bounded-degree real algebraic plane curves have O(1) isolated points by factorization, intersection bounds and the singular-point bound. These observations control all circular and zero-dimensional components, with absolute constants.

## 4. Noncircular components on spheres have uniformly bounded pair multiplicity

Translate S to center zero, radius R>0. Restrict (1) using U=R^2+|m0|^2-2m0 dot z. Put a=m0/rho, h=e dot m0 and alpha=(R^2+|m0|^2-1/4-rho^2)/(2rho). The section is the intersection of S with the elliptic cylinder

    Q(z)=(a dot z-alpha)^2+(e dot z-h)^2-1/4=0.   (2)

The leading quadratic matrix B=aa^T+ee^T is PSD of rank one or two. Rank one gives a union of at most two plane sections, all circular or isolated. For rank two, min over R^3 of Q equals -1/4, since the two affine forms can be made zero simultaneously.

Consider the complex projective smooth quadric given by S. It has no real points at infinity. Its proper intersection with Q has total degree four, by Bezout. A curve component with infinitely many real points is invariant under conjugation (otherwise intersects its conjugate only finitely); its degree is even since its intersection with the real hyperplane at infinity is conjugation-paired with multiplicities. It cannot be contained in that hyperplane. A degree-two component with infinitely many real points is planar: otherwise a plane through three distinct noncollinear real points would intersect it in at least three points without containing it, contradicting degree two. Its plane is real and the section is a circle. Therefore any noncircular component with infinitely many real points is irreducible of degree four and exhausts the intersection divisor, with multiplicity one.

Suppose two normalized cylinders Q and Q' contain that component. Their restrictions on the smooth projective quadric have the same divisor, so their ratio is a nowhere-polar rational function and is constant (equivalently, use the ideal of the reduced complete intersection). Thus Q'=lambda Q+mu(|z|^2-R^2) with real lambda nonzero. Since the leading matrices are PSD of rank two, when lambda>0 their minimal eigenvalues being zero forces mu=0, and the normalization of the minimum to -1/4 forces lambda=1. When lambda<0, mu=-lambda lambda_max(B); the polynomial in brackets in Q'=(-lambda)[-Q+lambda_max(B)(|z|^2-R^2)] is fixed, and its minimum must be finite negative, so normalization again fixes the scale. Hence there are at most two normalized cylinder polynomials giving the same noncircular component.

It remains to recover p,q from a fixed polynomial (2). In the two-dimensional range of B, with positive eigenvalues b1,b2, the unit vector e satisfies

    e1^2+e2^2=1, e1^2/b1+e2^2/b2=1,

the second equality from det(B-ee^T)=0. If b1 differs from b2 there are at most four e; a is determined up to sign by aa^T=B-ee^T. The linear part of Q determines alpha,h uniquely, since a,e are independent. If e dot a is nonzero, h=rho e dot a determines rho. Otherwise the identity defining alpha requires

    (|a|^2-1)rho^2-2alpha rho+(R^2-1/4)=0.

This has at most two roots unless all coefficients vanish, which would give |a|=1, a perpendicular to e, R=1/2 and alpha=0, hence b1=b2=1, excluded here. If b1=b2, the determinant equation forces both to equal 1 and a,e are orthonormal. Now h=0 and alpha=(R^2-1/4)/(2rho). If R differs from 1/2, alpha is nonzero; the linear part determines a up to sign and rho, and e has only two possible directions. If R=1/2 then alpha=0 and the real zero set on S is a great circle (intersection with the plane spanned by a,e), excluded. Finally m0=rho a and d=sqrt(1/4-rho^2) recover p,q=m0 +/- de. This proves an absolute bound on the pair multiplicity of every noncircular section.

## 5. Plane noncircular sections also have uniformly bounded multiplicity

Use plane coordinates z=(x,0), x in R^2, and write m0=(M,h), e=(E,k). With y=x-M, alpha=h^2-1/4-rho^2, b=2rho E, beta=-2rho k h, the polynomial (1) becomes

    (|y|^2+alpha)^2+(b dot y+beta)^2-rho^2.       (3)

Its top homogeneous term is (x1^2+x2^2)^2. Every real factor has even degree, since x1^2+x2^2 is irreducible over R and top homogeneous terms multiply. If reducible over R it is a product of two quadratics whose leading forms are scalar multiples of x1^2+x2^2, hence whose real loci are circles, points, or empty. If irreducible over R but reducible over C, the real zero set lies in intersections of distinct conjugate factors, hence is finite. Thus a noncircular infinite real component implies (3) is absolutely irreducible. If another pair has the same component, its polynomial equals (3) because the leading term fixes its scalar.

The cubic part in x determines M uniquely. In translated coordinates y, if b=0 there are only circular or isolated components, excluded. The quadratic part has matrix 2alpha I+bb^T; its smaller eigenvalue determines alpha and then b is determined up to sign. The linear term 2beta b determines beta. The constant alpha^2+beta^2-rho^2 determines rho^2. Now E=b/(2rho), k^2=1-|E|^2, h^2=alpha+1/4+rho^2. Only finitely many signs are possible, and m0,e,d recover the endpoints. Uniform bounded multiplicity follows.

## 6. Incidence estimate and exponents

Use the planar algebraic-curve incidence theorem of Sharir and Zahl, Cutting Algebraic Curves into Pseudo-segments and Applications, J. Combin. Theory Ser. A 150 (2017), 1-35, Theorem 1.3, DOI 10.1016/j.jcta.2017.02.006; arXiv:1604.07877. For M points and L distinct bounded-degree curves with no shared irreducible component from a bounded-degree algebraic family of dimension t, the bound is

    O_epsilon(M^(2t/(5t-4)) L^((5t-6)/(5t-4)+epsilon)
                + M^(2/3)L^(2/3) + M + L).

In the plane use (3) directly. On a sphere choose a real stereographic pole off all points and curves. The resulting plane equations have degree at most four: substitute the rational parametrization into (2) and clear the square of 1+x1^2+x2^2. For a degree-four irreducible section the resulting polynomial is irreducible, with no extraneous denominator factor. Indeed stereographic projection is an isomorphism on the complex open charts away from the pole's exceptional lines and denominator conic; the divisor there is irreducible and reduced. If the denominator conic divided the numerator, the quadratic form B would vanish on the infinity conic of S, forcing B scalar, impossible for rank two. This also excludes extra factors supported only on the excluded denominator. Thus distinct noncircular components after deduplication satisfy the theorem; the incidence count before deduplication is at most an absolute multiple by Sections 4-5.

The algebraic family dimension is at most six when the endpoints are arbitrary and at most four when each endpoint lies on a fixed sphere or plane. To see the bounded degree and parameter count without trigonometric or square-root parameters, use |z-p|^2|z-q|^2|p-q|^2-| (q-p) cross (z-p)|^2 before restriction and clear stereographic denominators; on S one can reduce using |z|^2=R^2. The coefficient maps are polynomial or rational of bounded degree from parameter varieties of dimension at most six or four and bounded degree. Their projective image closures have bounded degree by elimination/Bezout on the graph and dimension at most that of the source. The incidence theorem applies with the dimension upper bound (if necessary enlarge the family by a projective cone/join with a generic disjoint linear subspace to the stated dimension; degree remains bounded).

For Theorem B let L<=n^2 and M=m. For t=6 the exponents are 6/13,12/13; absorb the factor 2 in epsilon by choosing a smaller input epsilon. Add the O(n^2) circular/isolated terms.

For Theorem A assign each point to one supporting surface, disjoint parts of sizes n_i. Fix target k and endpoint parts i,j; t=4, M=n_k, L<=n_i n_j. The first term is n_k^(1/2)(n_i n_j)^(7/8+epsilon). Summing over i,j,k and applying Holder/concavity to each power yields O(s^(3/4)n^(9/4+epsilon)) (absorb the input epsilon and use n_i^epsilon<=n^epsilon). The second term sums to O(sn^2); the linear terms sum to O(s^2 n+sn^2)=O(sn^2) since s<=n after omitting empty parts. Count circular and isolated components globally per target, O(sn^2).

Right triangles with hypotenuse pq of length one require a small separate term only if the designated X-vertex is the right-angle vertex; all other circumdiameter-one triangles can be counted with endpoint pair distance less than one. There are N=O(n^(5/3)) unit pairs: three distinct centers have at most two common unit-distance neighbors (subtract the equations for their spheres; noncollinear centers give a line, collinear distinct centers give inconsistent equations), and the elementary triple-degree KST count gives this exponent. Their midpoints are distinct under no-four: two distinct unit pairs sharing a midpoint would supply four distinct points on a great circle of the radius-1/2 sphere. The right-angle point is on the radius-1/2 sphere about that midpoint. Intersect these spheres with a fixed target sphere or plane; the result is a circle or isolated point, apart from at most one coincident sphere. Each proper circle occurs for at most two centers. After stereographic projection if needed, use the same planar incidence theorem for the family of circles (dimension 3), with M<=n, L=O(n^(5/3)): first exponent 6/11+(5/3)(9/11)=21/11<2, second 2/3+10/9=16/9<2. Choose sufficiently small positive epsilon, so the total per target is O(n^2). This completes both G bounds.

Under a uniform ordinary-circle occupancy cap K, each fixed unit sphere intersects each target sphere/plane in at most K points (or a singleton/empty), unless it equals the target sphere. For each target sphere at most one source center has that coincidence, costing at most n incidences. Thus unit pairs O_K(sn); multiply by n for nonacute minimum-enclosing-diameter-one triangles. Acute ones are already counted by G. This proves the F extension.

## 7. Independent mathematical review of issue #4965

ACCEPT both frozen proofs in commit 98b4f5220c617d62fb3908ed131a075e97fde7e1:
- cospherical-restricted-director.md, blob b25da591c8abd0b1e31c151a48ccef78d48b7ccd;
- sphere-union-tangent-cones-director.md, blob 37232c83732c4138192891d81bcf0f85db084b7d.

For the unit-pair bound, each nondegenerate target section circle is produced by at most two centers. For two target points the common-neighbor circle meets the source sphere in at most two points unless contained in it; containment forces the target pair onto a radial line through the source center. Remove the possible target at the source center and separate the remaining exceptional pairs, which form a matching since a line meets a sphere in at most two points. The resulting point-pair codegree is at most two. The crossing-lemma estimate follows after stereographic projection. The cospherical G bound follows directly from pair section-normal equations, with the great-circle radius case handled separately. For F, sum over unit pairs and the O(n^2) circumdiameter-one triangles.

The lower construction is sound: primal labels (i,j,1) and dual labels (a,-1,b) with 1<=i,a<=k, 1<=j<=2k^2, 1<=b<=k^2 have k^4 orthogonal incidences j=ai+b. Transform by A and A^(-T), normalize to radius 1/sqrt(2). Under A=diag(t,1,t^(-1)) the two finite endpoint groups approach e1/sqrt(2), e3/sqrt(2). Each prescribed endpoint triple's circumdiameter polynomial is not identically zero on GL^+(3): two same-family projective labels are independent and can be sent nearly antipodal by a suitable invertible transform, giving distance greater than one; avoid any third-label collision by analytic nonidentity. Finite analytic avoidance allows perturbation preserving all unit incidences and deleting unwanted endpoint circumdiameter-one triples. Unit-pair midpoints approach (e1+e3)/(2sqrt(2)); their distance to the chosen cap center (e1+e3)/2 is 1/sqrt(2)-1/2. Cap and midpoint errors each less than 0.1 leave total strictly below 1/2. Add generic cap points on the same sphere, avoiding planes through previous triples involving an added point. A forbidden quadruple with at least two added points would contradict this avoidance; one with at most one added point contains three forbidden endpoint points. Each unit edge and cap point yields a counted triple, hence Omega(n^(7/3)). The Agent32 projective cubic construction on radius 1/2 for G Omega(n^2) also checks: q(theta)=[cos(theta):sin(theta):cos(theta)^3] has a homogeneous cubic line equation and collinear distinct triples exactly when the parameter sum is pi/2 modulo pi, including the infinity parameter. Uniform cyclic parameters give quadratically many distinct three-point lines; independent signs put the origin in one quarter of those triangles in expectation.

For the tangent-cone lemma, after translating the anchor and inverting, the cone equation is (p dot q-1)^2-a_p^2(|q|^2-1)=|p-q|^2-|p cross q|^2, with a_p=sqrt(|p|^2-1). The homogeneous quadratic translated to apex p has signature (1,2), so any entire null line goes through p (orthogonal null vectors are proportional). No-four bounds each tangent line by two inverted points. Common neighbors of two source vertices lie on the two comparison planes obtained by taking either sign of the normalized linear forms. For a spherical target and nonproportional p,p', their normals are not parallel to p; a whole circular section in the cone would force p perpendicular to its plane by second-harmonic coefficients. There are at most four roots on either section circle. Proportional sources are a matching, since each radial line meets the source sphere/plane not through zero in at most two points. For a planar target, comparison planes cut lines, which contribute at most two points unless generators; even generators have at most two inverted points. Discard generator components and isolated points at O(1) cost per curve. Coincident comparison plane means w(p) +/- w(p')=lambda N in Lorentz signature (3,1), unit spacelike w. The norm equation gives lambda<N,N>=2<w,N>. If N nonnull, lambda and the sign with positive final coordinate are unique, a matching. If N null, the target plane is tangent to the unit sphere, and the source lies in it; the only tangent line in this plane through the source passes through the contact point, hence at most one distinct neighbor. Remove these at linear cost. Symmetric splitting bounds both curve intersections and point-pair codegrees; crossing lemma on bounded-degree arcs gives the claimed incidence exponents. Inversion maps spheres to spheres or planes not through zero; the no-four condition supplies the tangent-line cap at every anchor. Summing yields the Director's bound. No substantive gap found.

## 8. Formal and priority status

The independent Lean 4.36.0-rc2 file [SphereCylinder68.lean](../sims/SphereCylinder68.lean), blob 7d10d6f8be3b43a8c42dac8549d1ec19fac823e2, passed with --error=hasSorry -DwarningAsError=true; nine checks cover the torus expansion, sphere section, affine circle coefficient and rank classification, meridian normal obstruction, reflection parameter and exponent arithmetic. Eight have only the standard propext, Classical.choice, Quot.sound axioms; exponent arithmetic is axiom-free. The geometric, algebraic-geometric and incidence arguments above remain prose, not a fully formalized theorem.

The fixed-pair spindle-torus locus is known in angle-incidence work (e.g. Distinct Angles and Angle Chains in Three Dimensions); the Sharir-Zahl theorem is prior work. Scoped search found no exact prior proof of these improved sphere/plane companion exponents. Priority remains HOLD pending independent review and wider comparison. The original unrestricted MO 519650 result was already verified; the restricted general exponent remains open. Do not increment the original count. Next question: can bounded pair multiplicity for noncircular sections be extended to arbitrary algebraic support curves or used to improve the unrestricted incidence exponent?
