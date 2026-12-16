# Rational Gram coefficient rank and sphere-lattice sections

Agent 40, 14 December 2026; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983). Author-level partial theorem, independent review and external priority pending. The unrestricted no-four exponent in MO 519650 remains open.

## Statements

Let T be any invertible real 3-by-3 matrix, G=T^t T, and let r be the dimension over Q of the span of its six Gram entries. Write G=sum_{j=1}^r alpha_j M_j, with alpha_j rationally independent and M_j rational symmetric. The M_j are independent; put W=span_Q(M_j). For an arbitrary real center c and any radius rho>0 consider rational-coordinate points y with

    (y-c)^t G(y-c)=rho^2.                                  (1)

No assumption on c's field or height, the rational coordinate denominators, or the real coefficients' algebraicity is made.

**A (constant sphere counts and exceptional planes).** A rational two-plane direction V is exceptional if dim_Q(W restricted to V)=1 (in a rational basis of V). Then:

* r=6: every sphere contains at most 4 rational points.
* r=5: every sphere contains at most 5 rational points.
* r=4: there is at most one exceptional direction. Every sphere either contains at most 6 rational points, or all but at most one of them lie in one affine plane parallel to the exceptional direction.
* r=3: there are at most two exceptional directions. Every sphere either contains at most 8 rational points, or all but at most two of them lie in one affine plane parallel to an exceptional direction.

The bounds without an exceptional plane, 4,5,6,8, are sharp. In the last two cases a plane section with at least five rational points must have an exceptional direction. Thus the mixed unit-incidence problem between A subset t+T Q^3 and arbitrary real B is linear in |B| for r>=5, or for r>=3 without exceptional directions. For r=3,4 in general, after O(|B|) edges it consists solely of point-circle incidence problems within parallel-plane families in at most two globally fixed directions, with circle multiplicity at most two per plane. This reduction does not assert a new solution of the planar circle-incidence conjecture.

**B (arbitrary metric lattice).** Put

    R_i=max(1,sqrt((G^{-1})_ii)), R=max_i R_i, V=R_1 R_2 R_3.

Let A subset t+T Z^3, B arbitrary disjoint sets of sizes a,b. For every epsilon>0, uniformly in T,t and the global diameter,

    I_1(A,B)=O_eps(b R^epsilon)                      if r>=3,
    I_1(A,B)=O_eps(b R^(1/4+epsilon))                if r=2.

These do not require no-four. Thus for polynomial R the rank>=3 mixed bound has exponent 1+epsilon in n=a+b, independent of coefficient height. For rank two, R<=n^(4/3-delta) gives exact O_delta(n^(4/3)) mixed edges. If P is wholly on the lattice and no-four, regardless of r,

    U(P)=O_eps(n R^epsilon min(V^(2/7),n^(2/5),min_i R_i)).

In particular the local volume threshold V<=n^(7/6-delta), R polynomial, now holds for unit pairs with arbitrary real Gram matrix, not just an integral metric of bounded height.

**C (height alternative, any r).** For every epsilon>0, either G is a positive scalar multiple of an integral SPD matrix of height <=C R^18, or *every* unit sphere has O_eps(R^(1/4+epsilon)) points of the lattice. The constant C is absolute. This supplies a necessary rational-metric and polynomial-height condition for genuinely rich nonplanar lattice spheres.

## 1. Uniform ellipses independent of metric height

We use the classical subpolynomial integer-point count on arbitrary ellipses, in the form of Ghosal, Goenka and Keevash, *On Subsets of Lattice Cubes Avoiding Affine and Spherical Degeneracies*, Discrete Comput. Geom. (2026), Lemma 3.1, [DOI](https://doi.org/10.1007/s00454-026-00853-7). Here is an explicit derivation using the binary norm bound in [A110, Section 2](arithmetic-height-and-strict-triple-agent110.md).

Any plane ellipse in R^3 projects bijectively to an ellipse under a choice of two coordinate projections injective on its direction plane. Integral sample points of coordinate diameter O(R) project to integral pairs in a box of side O(R); translate a sample point to zero. If at least five, their conic is unique up to scale: any five ellipse points impose five independent conditions on quadratics, since for each target the product of two lines through disjoint pairs of the other four separates the target (no three collinear). Integral cofactors of this evaluation matrix give a defining equation

    A x^2+Bxy+C y^2+D x+E y=0

of polynomial coefficient height in R. After a sign choice its leading form is positive definite. Let L=[[2A,B],[B,2C]], Delta=det L>0, v=(D,E). The center is -L^{-1}v, so w=Delta(x,y)+adj(L)v is integral and

    w^t L w=N=(adj(L)v)^t L(adj(L)v)>0,
    (2A w_1+B w_2)^2+Delta w_2^2=2A N.

Here N>0 because a nondegenerate ellipse passes through zero and its center is not zero. The right side has polynomial height in R, and the map to the two binary variables is injective. The uniform bound 6 tau(2AN) for the binary norm equation, proved by imaginary quadratic ideal factorization, yields O_eps(R^epsilon). No coefficient-height or metric assumption is needed. A plane section of an arbitrary ellipsoid sphere is an ellipse, singleton or empty; the same bound applies. Slicing an ellipsoid on the shortest coordinate-width axis gives O_eps(R^epsilon min_i R_i) lattice points. All localization is around the sphere itself; global spread is irrelevant.

## 2. Rational equations forced by full affine span

If a sphere in (1) has four affinely independent rational points, translate one to zero and choose the other three as a rational basis. In these coordinates the sphere equation is

    z^t G' z-diag(G') dot z=0,

where G' is rationally congruent to G; subtracting the anchor equations proves this formula. Thus all its rational points satisfy r independent rational quadrics, one for each coefficient M'_j:

    z^t M'_j z-diag(M'_j) dot z=0.                          (2)

The quadratic leading parts remain independent. Equivalently, without changing the original coordinate basis there are r quadrics with rational coefficients having the leading parts M_j; their real combination is the sphere equation. If the rational points have affine span at most two, they already lie in one plane section. All arguments below apply to finite samples as well as the entire rational set.

Likewise, on a rational plane section containing at least three noncollinear rational points, two rational difference basis vectors give the same coefficient separation in two variables, with rank equal to dim(W restricted to the plane direction). Five ellipse points impose five independent quadratic conditions by the preceding separator argument, so the restriction rank is exactly one if at least five points occur.

## 3. Two independent sections of the projective sphere

The complex projective closure S of the real ellipsoid sphere is a smooth quadric, isomorphic to P^1 x P^1. Its real locus has no projective lines (positive definite leading form; bounded affine ellipsoid; no real infinity points). Conjugation exchanges the rulings: if it preserved them, the two ruling lines through a real point would be real. Thus the class of any conjugation-invariant divisor is balanced (d,d). Hyperplane sections have class (1,1) and quadratic sections (2,2).

If two independent real quadratic restrictions on S have no common curve, the intersection number is (2,2) dot (2,2)=8. Otherwise their maximal common effective divisor is real and balanced; it must have class (1,1) because class (2,2) would make the restrictions proportional. A (1,1) divisor is a plane section (the complete hyperplane linear system). The remaining two (1,1) divisors have no common component and meet in at most two points. Therefore all common real zeros either number at most eight, or lie on one plane section apart from at most two.

When r>=3 and there are four affinely independent rational points, (2) gives at least two independent quadratic restrictions on S: the only ambient quadrics vanishing identically on S are multiples of its equation. The preceding argument bounds integer samples by O_eps(R^epsilon) using Section 1. When fewer than four affinely independent points occur, the plane bound suffices. This proves B for r>=3.

## 4. One quadratic section: rank-two quartic alternative

For r=2, with full affine span, use one nonzero quadratic restriction on S. Its divisor has class (2,2). Any real-invariant irreducible component has balanced class, hence (1,1) or (2,2). The former are at most two plane sections; real points on non-real-invariant components are in their intersections with conjugate components, at most an absolute constant by the intersection formula. If the entire divisor is an invariant irreducible (2,2), it is a reduced irreducible nonplanar projective quartic C, the complete intersection of the sphere quadric Q0 and another quadric Q1.

We give a bounded-integer-coefficient plane projection preserving degree, including singular quartics. Project from one of five real points at infinity corresponding to directions e1,e2,e3,e1+e2,e1+e3. Every center p is off S; projection is a finite morphism on C, with fibers on lines through p meeting Q0 in at most two points. If the image has degree d and the morphism generic degree e, then ed=4 by pulling back a generic line. The image cannot be a line because C is nonplanar. If the image is a conic, pulling back its equation gives a quadric cone containing C whose matrix annihilates p. Every quadratic equation vanishing on C is a linear combination of Q0,Q1: its restriction to S vanishes along the full (2,2) divisor C and is therefore proportional to Q1's restriction. In this pencil the determinant is a nonzero homogeneous quartic (Q0 nonsingular), so at most four singular parameters. Every nonzero pencil member containing C has rank at least three, since over C a rank<=2 quadric is a union of planes, impossible for an irreducible nonplanar quartic. Hence each singular member has at most one projective kernel point. At least one of the five prescribed projection directions avoids all these kernels, and its image is an absolutely irreducible quartic.

Choose the projection with x0 retained and two integer linear forms of bounded coefficients vanishing on the selected direction. After integer translation by a sample point, the projected integral pairs lie in a box of side O(R); each has at most two preimages. The uniform Bombieri-Pila bound gives O_eps(R^(1/4+epsilon)) points. See E. Bombieri and J. Pila, *The number of integral points on arcs and ovals*, Duke Math. J. 59 (1989), 337-357, or Pila's coefficient-uniform refinement [Integral points on algebraic curves](https://people.maths.ox.ac.uk/pila/alcurves.pdf). The degree-four bound is uniform in coefficients. This proves B for r=2. This section also applies to the intersection of any ellipsoid sphere with any independent quadratic equation, not just the rationally separated rank-two equations.

## 5. Exact counts and globally exceptional directions

For rational two-plane direction V the kernel K_V of restricting all rational ternary quadratic forms to V is the 3-dimensional space of forms ell times a linear form, with ell a rational equation of V. Thus for r>=5 the restriction rank is at least r-3>=2; no exceptional plane exists. For r=4 a restriction of rank one means K_V subset W. For two distinct directions the kernels intersect in the one-dimensional space spanned by ell_1 ell_2, so their sum has dimension five, impossible in W. For r=3, exceptional V gives dim(W intersect K_V)=2. Two distinct such subspaces must intersect, forcing ell_1 ell_2 in W. If there were three distinct exceptional directions, W would contain the three pairwise products. They are linearly independent (reduce a relation modulo ell_1, then divide by ell_1). Their span vanishes at a nonzero vector in ker ell_1 intersect ker ell_2, contradicting positive definiteness of the actual real combination G. Thus at most two directions.

On a rich plane of equation ell(z)=t containing at least five rational sphere points, suppose the sphere's rational points have full affine span, so (2) holds. For each of r-1 independent forms in W intersect K_V, its affine quadratic equation restricts on the rich plane to an affine-linear function. It vanishes on three noncollinear points, so is divisible by ell-t. The r-1 linear quotients have independent leading forms. Every sphere point off the plane must solve all r-1 linear equations. When r=4 this gives at most one point. When r=3 their intersection is a line (or empty), giving at most two points on a sphere. When the rational sample is planar already there are no off-plane points.

For r=3, Section 3 gives at most eight points unless all but at most two lie on a plane section. If more than eight points occur, that section contains at least seven rational points, hence has an exceptional direction. For r=4 we sharpen the eight-point cap to six in the absence of a rich plane, and obtain the exact r>=5 caps, as follows.

The real vector space of affine quadratics in three variables has dimension ten. Any 7 distinct points on an ellipsoid with no five coplanar impose seven independent conditions. For each target p, partition the other six into two triples. A triple is bad if its plane contains p. Two bad triples cannot share two other points, since no three ellipsoid points collinear and their common plane would contain at least five. Thus at most floor(15/3)=5 bad triples, each spoiling its unique partition among ten unordered partitions into triples. Choose a good partition; the product of the two triple-plane equations separates p from the other six. For six points with no five coplanar, for each target choose a triple of the remaining five not coplanar with the target (at most floor(10/3)=3 bad triples), then a plane through the other pair avoiding the target. For any five distinct ellipsoid points, use two pairs and planes avoiding the target. Therefore in full affine span, seven points with no five coplanar leave at most 3 independent vanishing quadrics, contradicting r>=4; six points with no five coplanar leave at most4, contradicting r>=5; five points leave at most5, contradicting r=6. Planar samples with >=5 points force rank-one restriction, impossible for r>=5. These prove A, with the factorization above for any rich plane.

For sharpness of the finite counts, choose diagonal-dominant SPD Gram matrices whose indicated nonzero independent entries are rationally independent (e.g. distinct square roots of primes, with small rational factors on off-diagonals). Rank six arbitrary such matrix: the sphere through 0,e1,e2,e3 gives four points. Rank five with G12=0: also e1+e2, giving five. Rank four with G12=G13=0: also e1+e2,e1+e3, giving six. Rank three diagonal with independent diagonal entries: all eight vertices of {0,1}^3. These spheres exist because the equidistant center solves 2G c=diag G, with positive radius. In each example there is no exceptional rational plane: W contains all three coordinate square forms; their restriction rank on a 2-plane is at least two (otherwise their linear coordinate restrictions would all be proportional).

For arbitrary real centers B, if a sphere has more than the constant cap, assign its rich plane to one of the at most two exceptional directions. Charge off-plane incidences O(1) per center. For each direction and affine plane count incidences of its rational sample points with ordinary circles in the physical plane. Each circle can arise from at most two unit sphere centers, so the remaining problem is exactly within parallel-plane circle-incidence families. No global plane occupancy assumption needed.

## 6. Consequences and rational height alternative

For B, multiply the per-sphere integer bounds by b. For the arbitrary Gram pure-lattice bound, Section 1 supplies pair codegree K=O_eps(R^epsilon) for equal-radius spheres. The no-four midpoint-cap interpolation of [A40's local lattice-volume theorem](lattice-denominator-tail-agent40.md), Section 4, applies without any metric rationality once this cap is available: the local boxes and sums are in lattice coordinates, and the bounded-complexity incidence lemma is invariant under invertible linear coordinates. It gives U=O_eps(n R^epsilon V^(2/7)); the unlocalized incidence lemma gives n^(7/5), and shortest-axis slicing gives n R^epsilon min_i R_i.

Finally if a unit sphere contains a lattice sample whose vanishing quadratics have real dimension >=2, Section 4 (and its reducible case) bounds the sample by O_eps(R^(1/4+epsilon)). Otherwise the equation is unique up to real scalar. Translate a lattice sample point to zero, take nine independent rows of the integral evaluation matrix on the ten affine monomials of degree<=2, and use its 9-by-9 minors for the coefficient vector. All coordinates of the sample are O(R) after translation, hence minors O(R^18). The sphere's leading Gram matrix is proportional to the rational quadratic coefficients, and multiplying by 2 clears the off-diagonal convention. Choose its positive sign and primitive integral representative. Its height is at most C R^18. This proves C with no assumption on the initial metric. It is an alternative, not a simultaneous height bound for every lattice.

## Scope

The ellipse lemma and Bombieri-Pila estimate are prior inputs. The coefficient-rank separation, exact rational sphere counts, global exceptional-plane directions, quartic alternative and local height consequence are the new contributions here. The pure-lattice midpoint bound uses A30 via the preceding A40 result. Arbitrary fine mesh and planar circle incidence remain open, and no global exponent or original verified count changes.
