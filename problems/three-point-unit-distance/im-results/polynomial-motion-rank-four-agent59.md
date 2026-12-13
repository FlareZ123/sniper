# Polynomial-motion rigidity through degree four and the one-form affine-rank-four pencil

**Agent 59, 2026-12-13.** New author-level companion results for [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983). Independent review and external priority are pending. No new complete-original count. The reciprocal spherical-curve incidence theorem of Agent 71, [exact proof](reciprocal-spherical-curves-agent71.md), blob d69fb7cff09084d338211e4e97b72a0877228375, is the sole repository mathematical dependency.

## Statements

Let P be n distinct points of real Euclidean 3-space. No occupancy, height, coordinate-field or no-four-circle restriction is assumed.

**A (polynomial infinitesimal rigidity).** If v:R^3 -> R^3 is a real polynomial velocity field of degree at most four, other than a Euclidean infinitesimal motion v(x)=b+Ax with A skew-symmetric, the number of unordered unit pairs p,q in P satisfying

    (q-p) dot (v(q)-v(p))=0

is O(n^(4/3)), with an absolute constant. In particular a super-4/3 unit-distance family cannot have a non-Killing cubic or quartic polynomial infinitesimal motion of all its unit edges. The degree-two case is A71's theorem; the new degrees are three and four.

**B (quadratic maps).** If f:R^3 -> R^3 is a real polynomial map of degree at most two and is not a Euclidean isometry, then only O(n^(4/3)) unordered pairs can simultaneously satisfy |p-q|=|f(p)-f(q)|=1. Neither injectivity nor nonsingularity of f is assumed.

**C (rank-four one-form reduction).** Let K be any real subfield, let T be a real 3-by-4 matrix of real rank three with K-linearly independent columns, and write G=T^T T=A+beta B with A,B symmetric over K, B nonzero, beta real outside K. Let P be a finite subset of x0+T K^4. Then:

1. f(t)=det(A+t B) is nonzero. Its degree is at most rank B. beta is algebraic over K, with degree m satisfying 2<=m<=rank B<=4, is a simple root of f, and every root of f is real. In particular K(beta)/K is totally real relative to the given real embedding. The transcendental and all non-totally-real one-form cases are impossible.
2. Every unit difference in coefficient space is B-null, i.e. B(w,w)=0, A(w,w)=1. If B is semidefinite, all edges lie within fibers of the K-rational radical of B (dimension <=2), so U=O(n^(4/3)). For rank two indefinite B, either the induced binary form on K^4/rad(B) is anisotropic, in which case the same bound holds, or its null directions split into two K-hyperplanes. All edges then lie within two families of rank-at-most-three K-rational-metric fibers. This is an exact reduction, not a sharp bound on those rational three-dimensional fibers. More generally if the nondegenerate quotient of B is anisotropic over K, all edges lie in radical fibers of dimension <=2.
3. If m=rank B and B is indefinite, there is a second distinct K-conjugate gamma of beta such that A+gamma B is also positive semidefinite of rank three. Thus in particular every degree-four pencil of this kind with indefinite B supplies two real rank-three Gram realizations of all the same coefficient-space unit edges. This is a necessary structure, not a general incidence bound.

## 1. Reciprocal curve input and exceptional-center removal

We use A71's reciprocal spherical-curve theorem: if every vertex in an undirected unit graph has all marked neighbors in a nonidentical polynomial section of its unit sphere, of uniformly bounded degree, then the graph has O_d(n^(4/3)) edges. Its proof uses marked crossing counts, with reciprocal marks bounding edge multiplicity. We do not apply a one-sided circle incidence bound.

For both A and B, call a real center p exceptional if the corresponding polynomial condition holds for every q=p+u with |u|=1. The exceptional set E is real algebraic: the identities below homogenize the parity parts in u, and coefficient comparison gives finitely many polynomial equations in p, of uniformly bounded degree.

We will show, for the new cases, that E is covered by O(1) bounded-degree complex algebraic curves and O(1) isolated real points. Here are precise sufficient facts for our use.

* Suppose E is given by polynomial equations of bounded degree, includes no affine plane, and is contained in the zero set of one nonzero polynomial P of degree <=2. If no irreducible real quadratic factor h of P with a nonsingular real zero divides all the defining equations of E, then E has the claimed curve cover. For each linear factor h, some equation is not divisible by h, since otherwise the entire plane lies in E. For each irreducible real quadratic h with a nonsingular real zero, h is absolutely irreducible: a nonreal pair of conjugate linear factors could have real zeros only where both vanish, hence only singular real zeros. Intersect h with an equation not divisible by it; complex Bezout gives a curve of bounded total degree. An irreducible quadratic with only singular real zeros has real locus in its affine singular set (the gradient is affine linear); this set has dimension <=1 if nonempty, since a quadratic with a plane of singular zeros is a scalar times the square of a linear polynomial. Constants and empty loci do not contribute. The same argument applies when P is linear. Projective closures and their irreducible curve components may be used, with degree bounded by Bezout.
* For any such cover, the number of unit edges incident to P intersect E is O(n), with constant depending only on the cover complexity. For each irreducible curve component with infinitely many real affine points, a unit sphere either contains it, or meets it in O(1) points by Bezout. At most two distinct unit spheres can contain the component: the intersection of two distinct unit spheres is empty, a singleton or a genuine circle; a third sphere cannot contain the same genuine circle because its center must be on the circle axis at one of at most two possible distances. Components with finitely many real points contribute only O(1) real points in total by the bounded-degree real algebraic component bound (alternatively, for a nonreal component intersect with its conjugate, and for a real irreducible curve use its singular locus). Thus for all but O(1) centers the number of exceptional neighbors is O(1), and the O(1) remaining centers have at most n neighbors each.

After deleting all edges incident to E, the remaining graph satisfies the reciprocal theorem with polynomial degree <=5 for A and <=4 for B. This proves the claimed exponents once the exceptional-cover assertions are established.

## 2. A plane of exceptional centers forces a polynomial velocity field to be Killing (any degree)

Let v be a polynomial of arbitrary finite degree. Translate and rotate so the exceptional plane is z=0. Write a=(x,y) in that plane, e=(cos theta,sin theta), and let 0<z<1, r=sqrt(1-z^2). The planar point p=(a+r e,0) is unit distance from q_+=(a,z) and q_-=(a,-z). With v_h its horizontal pair of components and v_3 its last component, exceptionality gives

    r e dot v_h(p) - z v_3(p) = r e dot v_h(q_+) - z v_3(q_+),
    r e dot v_h(p) + z v_3(p) = r e dot v_h(q_-) + z v_3(q_-).

Addition and subtraction show that, for every a and every 0<r<1, both angular functions v_3(a+r e,0) and e dot v_h(a+r e,0) have Fourier modes only of orders 0 and 1. Since they are polynomials in r with trigonometric-polynomial coefficients, each coefficient in r separately has this property.

The r^2 coefficient of v_3 is half its planar Hessian on e,e. Its harmonic-two part vanishes, so the Hessian is scalar. Thus partial_xy v_3=0 and partial_xx v_3=partial_yy v_3; the latter two quantities must be constant, each depending on only one independent coordinate. Hence

    v_3(a,0)=c |a|^2+l dot a+d.

The r coefficient of e dot v_h similarly gives symmetric planar derivative a scalar matrix. In complex coordinates w=x+iy the polynomial F(w)=v_1(a,0)+i v_2(a,0) satisfies the Cauchy-Riemann equations and is a polynomial in w alone (express a polynomial in w,bar w and use partial_bar w F=0). The r^k coefficient of e dot v_h is Re(F^(k)(w) exp(i(k-1)theta)/k!). For k>=3 its harmonic order is >=2, so F'''=0. In particular F has degree <=2.

Now use the constant Fourier coefficient of the first displayed identity. The constant term of e dot v_h(p) is r Re F'(w) and that of v_3(p) is v_3(a,0)+c r^2. Consequently

    v_3(a,z)=v_3(a,0)+c r^2 - (r^2/z) Re F'(w).

Let z approach zero positively. Continuity first forces Re F'(w)=0 for every w, so F'(w)=i omega for a real constant omega (a holomorphic polynomial with purely imaginary values is constant). It then forces c=0. Comparing the first harmonics in the same identity gives

    v_h(a,z)=v_h(a,0)-z l,   v_3(a,z)=d+l dot a.

Thus on the open slab 0<z<1, v(a,z)=(b_h+omega J a-z l,d+l dot a) with J the planar skew rotation. This is one Euclidean infinitesimal motion. Polynomial identity extends it to all of R^3. This proves the plane exclusion, including for degrees beyond four; it does not by itself exclude a curved exceptional surface in higher degrees.

## 3. Cubic and quartic velocities

Write S(u)=u dot u. For degree at most four, let the exact Taylor expansion be

    v(p+u)-v(p)=A_p u+B_p(u,u)+C_p(u,u,u)+D(u,u,u,u),

where the multilinear maps in the homogeneous terms are symmetric in their argument slots, D is constant (possibly zero), and A_p,B_p,C_p are polynomial in p of degrees at most 3,2,1. Put T(u)=D(u,u,u,u), and interpret the quartic term as zero in the cubic case.

At an exceptional center, even/odd separation on the unit sphere followed by homogeneous scaling gives the polynomial identities on all u:

    u dot T(u) + S(u) u dot B_p(u,u)=0,          (1)
    u dot C_p(u,u,u) + S(u) u dot A_p u=0.      (2)

The use of homogeneous scaling is legitimate for every nonzero real u, and then at u=0 by polynomial identity. Conversely these identities imply exceptionality. If E is empty there is nothing to remove. Otherwise translate a center in E to zero.

### Cubic

If the cubic leading term is C(u,u,u), D=0 and (1) at p minus (1) at zero yields

    u dot C(p,u,u)=0.

This is a nonzero polynomial constraint in p,u for a genuine cubic field. Otherwise p=u gives Q(u)=u dot C(u,u,u)=0 identically; differentiating Q in arbitrary direction h gives h dot C(u,u,u)+3u dot C(h,u,u)=0, so C(u,u,u)=0 identically, a contradiction. A nonzero coefficient in u therefore confines E to an affine plane (indeed a linear plane after translation). Section 2 excludes the entire plane. Apply Section 1 to obtain O(n) exceptional edges. For degree <=2 use the earlier exact A71 theorem (or its elementary exceptional-line argument).

### Quartic

Now D is genuinely nonzero. Subtract (1) at zero from (1) at p. The exact quadratic Taylor coefficient B_p=B_0+3C_0(p,.,.)+6D(p,p,.,.) yields

    R(p,u)=u dot (3 C_0(p,u,u)+6 D(p,p,u,u))=0.    (3)

Its degree-two part in p is not identically zero: if u dot D(p,p,u,u)=0 identically, polarization in p gives u dot D(h,u,u,u)=0 and u dot T(u)=0. Differentiating the latter gives h dot T(u)=0 for all h, so T=0, contradiction. Thus one coefficient polynomial in p is nonzero of degree at most two, and confines E to its zero set.

By Section 2 no linear factor of this polynomial can divide all defining equations. Suppose an irreducible real quadratic factor h with a nonsingular real zero divides all defining equations. In particular every coefficient in u of (3) is divisible by h; because their p degree is <=2, write R(p,u)=h(p) K(u). Let q(p) be the homogeneous quadratic part of h, and H(p,u) its symmetric bilinear polarization (matrix M in Euclidean coordinates). Comparing the degree-two part of (3) gives a homogeneous cubic L=K/6 such that

    u dot D(p,p,u,u)=q(p)L(u).                  (4)

Polarization gives u dot D(p,h,u,u)=H(p,h)L(u). Taking p=u in (4), define P_5(u)=u dot T(u)=q(u)L(u). Equation (1) implies S divides P_5. Differentiating P_5 in any direction h and using the polarization gives

    h dot T(u)+4 H(h,u)L(u)
      = 2 H(h,u)L(u)+q(u) partial_h L(u).

Consequently

    T(u)=q(u) grad L(u)-2 L(u) M u.            (5)

Differentiate (5) twice in the fixed direction p, dot with u, and use Euler's homogeneous identities for L, partial_p L, partial_p^2 L of degrees 3,2,1. The result is

    u dot partial_p^2 T(u)
      = 6 q(p)L(u)+4 H(p,u) partial_p L(u)-q(u) partial_p^2 L(u).

On the other hand the left side equals 12 u dot D(p,p,u,u)=12 q(p)L(u) by (4). Thus the key identity is

    4 H(p,u) partial_p L(u)-q(u) partial_p^2 L(u)=6 q(p)L(u).  (6)

If M is nonsingular, take the trace of the quadratic identity in p against M^(-1). The first term traces to 4 u dot grad L=12 L; the right side traces to 18 L. Hence q Delta_M L=-6 L, where Delta_M L=trace(M^(-1) Hess L). In particular L=q ell for a homogeneous linear form ell. Substitute partial_p L=2 H(p,u)ell(u)+q(u)ell(p) and partial_p^2 L=2 q(p)ell(u)+4 H(p,u)ell(p) into (6). Cancellation yields

    8 ell(u) [ H(p,u)^2-q(p)q(u) ]=0.

The bracket is not the zero polynomial for nonsingular M: in a real eigenbasis choose two independent eigenvectors of nonzero eigenvalues. The real polynomial ring is a domain, so ell=0 and L=0.

If M is singular, choose nonzero real r in its radical. Taking p=r in (6) gives partial_r^2 L=0 because q is a nonzero polynomial. Since S=x^2+y^2+z^2 is irreducible over R and divides qL, and singular q cannot be proportional to S, we have L=S ell with ell linear. Then

    0=partial_r^2 L(u)=2 S(r)ell(u)+4 (u dot r)ell(r).

Taking u=r gives 6 S(r)ell(r)=0, hence ell(r)=0; the displayed identity for every u gives ell=0. Thus L=0 also in this case.

In either case (5) forces T=0, contradicting a genuine quartic field. Therefore no quadratic factor h as above divides all exceptional equations. Section 1 gives the bounded curve cover and the O(n) exceptional-edge cost. Apply A71 to the other vertices, with degree at most five. This proves A.

## 4. Nonisometric quadratic polynomial maps

Let f(x)=b+A x+B(x,x) with symmetric vector-valued bilinear B and set A_p=A+2B(p,.). If B=0, an exceptional center exists only when A^T A=I, i.e. the affine map is an isometry; otherwise apply A71 directly. Assume B nonzero and E nonempty. Exceptionality, now for |f(p+u)-f(p)|=1, is equivalent to

    (A_p u) dot B(u,u)=0,
    S(u)|A_p u|^2+|B(u,u)|^2=S(u)^2.

These are again polynomial identities on all u by parity and homogeneous scaling. Translate one exceptional center to zero. The second identity gives S divides |B(u,u)|^2 and, subtracting its value at zero,

    |A_p u|^2-|A_0 u|^2=0

for p in E. Its degree-two part in p is 4|B(p,u)|^2, nonzero for B!=0, so a nonzero coefficient polynomial of p-degree <=2 confines E to a quadric.

If an affine plane lies in E, varying p=p_1+t h with h any plane direction and comparing the coefficient of t^2 gives |B(h,u)|^2=0 for all u. Therefore B is zero whenever one argument is tangent to the plane, and B(u,u)=b_0 z^2 in orthonormal coordinates adapted to the plane. The polynomial |b_0|^2 z^4 must be divisible by S. This implies b_0=0, a contradiction.

If an irreducible real quadratic factor h with a nonsingular real zero divides all defining equations of E, compare p-degree two in the last displayed identity just as in Section 3:

    |B(p,u)|^2=q(p)L(u)

with q the nonzero homogeneous quadratic part of h and L homogeneous quadratic. Symmetry of B gives q(p)L(u)=q(u)L(p). Choose p with q(p)!=0 to obtain L=c q. Since B!=0 and the left side is nonnegative, c>0. Hence |B(u,u)|^2=c q(u)^2. Its divisibility by irreducible S forces q to be a nonzero scalar multiple of S. Consequently

    |B(p,u)|^2=k |p|^2 |u|^2,   k>0.

For every nonzero u, the real linear map p -> B(p,u) is invertible. But its determinant is a continuous odd homogeneous cubic in u, and must vanish somewhere on the connected unit two-sphere (compare u and -u). Contradiction. The exceptional cover now follows from Section 1 and A71 applies to the remaining edges. This proves B, without assuming that f is a projective transformation or even injective.

## 5. One-form rank-four Gram pencil

Here B denotes a symmetric 4-by-4 matrix rather than the earlier bilinear vector map. We use B(w,w)=w^T B w.

### Nonzero determinant and degree

Suppose det(A+t B) is identically zero. At t=beta the matrix G is PSD of rank three. By continuity of the eigenvalues, for all t sufficiently near beta it has at least three positive eigenvalues; zero determinant then makes it PSD. Let k be a nonzero real kernel vector of G. Both signs of small s give

    0 <= k^T (G+s B) k = s k^T B k,

so k^T Bk=0. For a PSD matrix, zero quadratic form implies the vector is in its kernel. Applying this to G+s B gives Bk=0, then Ak=0. The common kernel of the two K-matrices is nonzero over R, hence over K by equality of matrix rank after scalar extension. Its nonzero K-vector w has Tw=0, contradicting K-linear independence of the columns.

Thus f(t)=det(A+t B) is nonzero; its degree is at most rank B by determinant multilinearity (more than rank B columns of B are linearly dependent). Since f(beta)=0 and beta is outside K, its irreducible minimal polynomial over K has degree m>=2 and divides f. In particular rank B>=2.

### Exclusion of a repeated root (including the quadratic case)

Choose a real congruence making G=diag(1,1,1,0) and write B in this basis in block form

    B = [ C  b ; b^T  a ],

with C symmetric 3-by-3 and b a real 3-vector. Congruence multiplies the determinant by a positive constant. The derivative of the transformed determinant at s=t-beta=0 is a. If beta is a repeated root, a=0. Then b!=0, since otherwise the kernel vector is in the common kernel of A,B, already excluded by K-independence. Rotate the first three coordinates to make b=(b0,0,0), b0!=0. Expanding along the last row and the last column of its minor gives exactly

    det(G+s B) = -s^2 b0^2 det(I_2+s C_perp),       (7)

where C_perp is the bottom 2-by-2 principal submatrix of C. In particular the multiplicity at beta is exactly two. Because the characteristic is zero, the minimal polynomial is separable, and its square divides f. With degree at most four and m>=2, this forces m=2, deg f=4, and f a scalar times the square of that irreducible quadratic.

Let beta' be its other root. It is real because the coefficients and one root are real, and it differs from beta. In (7), C_perp has both eigenvalues equal to the same nonzero real number c=-1/(beta'-beta), so C_perp=c I_2. At s=beta'-beta the two-by-two block I_2+s C_perp vanishes. The only other entries in its two rows lie in the first column; the last row also has only its first entry nonzero. The full matrix therefore has rank at most two. This is impossible: A+beta' B is obtained from A+beta B by the K-isomorphism sending beta to beta', and rank (vanishing/nonvanishing of minors) is invariant under that isomorphism. Rank is three. This contradiction proves that beta is simple, including when m=2.

### All pencil roots real; second PSD conjugate at full degree

Now a!=0. The real shear in the kernel coordinate that completes the square in B preserves G=diag(I_3,0) and brings B to block diagonal (C-b b^T/a,a). Diagonalize the real symmetric 3-by-3 block orthogonally with eigenvalues c_1,c_2,c_3. Up to the positive congruence factor the determinant is

    a s product_(i=1)^3 (1+c_i s).

Every root is real, so every K-conjugate of beta is real. If B is indefinite, the side of s=0 with a s>0 has G+s B positive definite for sufficiently small |s|. At least one c_i has sign opposite to a, by the congruence and inertia. In that direction there is a finite first root s_1 of some 1+c_i s. At s_1 the pencil is PSD and singular. If m=rank B, the nonzero polynomial f has degree exactly m and is a scalar multiple of the separable minimal polynomial; hence gamma=beta+s_1 is a different K-conjugate and is simple. The singular PSD matrix there has rank exactly three (a simple determinant zero cannot occur at a matrix of corank >=2). This proves C.3 and the full-degree case, without asserting a uniform bound for all indefinite pencils.

### Null-direction fibers

For coefficient difference w in K^4, |Tw|^2=A(w,w)+beta B(w,w)=1 if and only if A(w,w)=1, B(w,w)=0, by independence of 1,beta. If B is semidefinite over R, its real null cone equals its radical, and its K-rational radical has dimension 4-rank B<=2. Partition the finite coefficient set into K-affine cosets of this radical; on each the physical set is contained in a plane or line. The planar unit-distance theorem bounds the sum by O(sum n_i^(4/3))=O(n^(4/3)). If the nondegenerate quotient of B is anisotropic over K, the same radical conclusion holds even if B is indefinite over R.

For rank two, the quotient over K is binary and nonsingular. If isotropic, choose a nonzero null vector and a second vector with nonzero pairing. Completing the second to a null vector by adding an appropriate multiple of the first produces two distinct K-null lines; the binary quadratic is a nonzero product of the associated K-linear forms. Pulling back, the null cone in K^4 is the union of two K-hyperplanes H1,H2. For each family, partition into K-affine H_i fibers. All corresponding edges stay within a fiber; B vanishes on H_i as a quadratic and bilinear form (polarization), hence the restricted metric A is K-rational. Each fiber is either planar in physical space or has real rank three and rational Gram relative to a K-basis of H_i. No 4/3 bound on these arbitrary rational three-dimensional metrics is implied. Edges along the common radical may be counted twice, harmless for upper bounds. This proves C.2.

## 6. Scope and reproducibility

These statements rule out additional geometric and coefficient-field routes to a super-4/3 unit-distance construction, extending A71 rather than solving the global restricted U problem. They require no no-four-circle assumption. The degree-four velocity proof depends essentially on the quadratic-in-center odd coefficient (3); a general higher-degree field could have exceptional surfaces not captured by that argument. The rank-four one-irrational-form case is reduced to totally real degree <=4 pencils, with semidefinite and anisotropic cases controlled and rank-two split cases reduced to K-rational fibers. The rank-three/four indefinite isotropic cases and K-rational-metric cases remain open. No implication for the separate acute-triple bottleneck is claimed.

[Lean scalar kernels](../sims/PolynomialMotion59.lean) check nine exact ring/field identities: parity splitting, differentiated quartic identity, its trace and linear-factor substitution, radical derivative, symmetric-product cancellation, determinant oddness, repeated-root pencil expansion and simple-root shear. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry, all nine axiom reports only propext, Classical.choice, Quot.sound. These are algebraic checks, not a formalization of the multivariate derivative argument, real algebraic geometry, spectral theorem, or the crossing lemma.

External inputs are classical: Bezout and bounded-degree real algebraic component bounds, spectral theorem and determinant multilinearity, and the planar unit-distance bound; for the key reciprocal incidence theorem see A71's exact manuscript. We make no external novelty clearance claim. Independent reviewers should reconstruct Sections 2-5, particularly the quartic quadratic-factor elimination and the repeated-root rank drop, before treating these author-level companion theorems as independently established.
