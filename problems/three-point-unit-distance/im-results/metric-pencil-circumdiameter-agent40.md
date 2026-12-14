# Quadratic circumdiameter bound from a shared metric-pencil rational function

Agent 40, 14 December 2026; [Director task #4983](https://github.com/FlareZ123/sniper/issues/4983) and MO 519650. Author-level partial theorem, independent review and external priority pending; no claim to the unrestricted sharp exponent or new original count.

## Statements

Let P=t+T S, where S is a finite n-point subset of Q^3, T invertible real, and G=T^t T. Assume no four points of P lie on a circle of diameter one. Write H for the nonright circumdiameter-one triangles and F for all minimum-enclosing-diameter-one triples.

Write G=sum_{j=1}^r alpha_j M_j, with rationally independent real coefficients alpha_j and rational symmetric independent matrices M_j. Assume r>=2 and that the homogeneous degree-five monomials in the alpha_j are linearly independent over Q. In rank two this holds if the ratio theta=alpha_2/alpha_1 is transcendental or has algebraic degree at least six. There is no bound on individual coordinate denominators, metric coefficient height or global diameter.

**Theorem A.** Under these assumptions,

    H=O(n^2), U=O(n^(4/3)), F=O(n^(7/3)).

The constants are absolute. Thus the conjectured global restricted F upper exponent is attained as an upper bound on this entire irrational-affine-rational subclass, not just on a bounded-mesh lattice. We do not assert a matching lower bound within the subclass. Acute and obtuse nonright circumdiameter-one triangles are both controlled.

The key is the following real-geometric result, which does not require rational coordinates.

**Theorem B (shared pencil function).** Let M,N be two positive definite real symmetric 3-by-3 matrices, not proportional, and for each noncollinear triangle in coordinate space let D_T(s) be its squared circumdiameter in metric M+sN, a rational function. Fix any collection of triangles on n vertices whose functions D_T(s) are all identical and which are not right triangles in both M and N. Suppose some physical positive definite metric (not necessarily in the pencil) gives all the selected triangles circumdiameter one and no four vertices on a diameter-one circle. Then the collection has O(n^2) triangles.

The proof below allows repeated eigenvalues and all factor cancellations. It uses no arithmetic or genericity assumptions in B.

## 1. Circumdiameter function and its roots

For a triangle with side displacement vectors u,v,w=v-u, put

    A(s)=u^t(M+sN)u, B(s)=v^t(M+sN)v,
    C(s)=u^t(M+sN)v, E(s)=w^t(M+sN)w.

The circumradius formula gives

    D_T(s)=A(s) B(s) E(s)/(A(s)B(s)-C(s)^2).                (1)

The denominator is positive wherever the metric is positive definite. Numerator degree three, denominator degree two. Make an invertible linear change so M=I and N is a real symmetric positive definite matrix L. In the triangle direction plane V choose an orthonormal basis. Its compressed matrix L_V has eigenvalues beta<=gamma, positive. Thus the denominator is a positive constant times

    (1+beta s)(1+gamma s).

Each side squared norm is its M squared norm times (1+lambda_side s), where lambda_side is its Rayleigh quotient for L. Every side quotient lies in [beta,gamma]. If beta<gamma, a factor corresponding to beta or gamma cancels from the denominator if and only if a side is an eigenvector of the compressed matrix with that eigenvalue (equality case of the Rayleigh quotient). Since the three side lines of a nondegenerate triangle are distinct, at most one side can be an eigenvector for each of the two eigenvalues.

If both factors cancel with beta<gamma, two sides are perpendicular in M and also in N, so the triangle is right for both metrics. This is excluded in B. If beta=gamma the metric compression is scalar, the numerator has three copies of the common factor and the denominator two; the reduced circumdiameter function is linear. Therefore every permitted triangle with pole-free common function must lie in a plane V with L_V scalar. Every triangle with a pole has distinct beta,gamma, and each pole determines a fixed compression eigenvalue kappa>0 via s=-1/kappa. All poles are simple, and there are at most two.

## 2. At most two isotropic plane directions

If L_V=kappa I then the symmetric form L-kappa I vanishes identically as a bilinear form on the 2-plane V. If kappa is not an eigenvalue, its nonsingular bilinear form has no totally isotropic two-dimensional subspace in dimension three: V would be contained in its orthogonal complement of dimension one. If kappa is a simple eigenvalue, the radical is a line and the quotient by it is a nondegenerate binary form. A totally isotropic two-plane must contain the radical; its image is an isotropic quotient line. Such a line exists only for indefinite binary signature and there are exactly two. This requires the middle eigenvalue. If kappa is a repeated eigenvalue (multiplicity two), the remaining form has rank one, and its radical is the unique eligible two-plane. L is nonscalar, so altogether there are at most two plane directions with scalar compression.

When the common function is pole-free, all triangles lie in affine planes of these directions. In any fixed direction, an unordered pair of vertices is in a unique affine plane parallel to the direction if it is in such a plane at all. In that plane there are at most two diameter-one circles in the physical metric through the pair: apply the physical linear map, then the usual planar fixed-radius circle construction from a chord. By no-four, each such circle yields at most one selected third vertex. Count by pairs and the at most two directions to get O(n^2).

## 3. A pole that is not a repeated global eigenvalue

Suppose the shared rational function has a pole at -1/kappa and kappa is not a repeated eigenvalue of L. Every triangle plane V has kappa as a compression eigenvalue. With a Euclidean unit normal n to V in M-orthonormal coordinates,

    det((L-kappa I)|_V)=n^t adj(L-kappa I)n=0.              (2)

This is the principal cofactor identity in an orthonormal frame.

If kappa is not a global eigenvalue, the adjugate in (2) is nonsingular. For any fixed nonzero side vector v, normals of planes containing it lie in the two-dimensional space v^perp. The quadratic restriction of (2) is not identically zero there, because a nonsingular symmetric bilinear form in dimension three has no two-dimensional totally isotropic space. A nonzero binary quadratic has at most two real projective zero directions. Thus each side determines at most two eligible triangle plane directions, uniformly in v.

If kappa is a simple global eigenvalue, the adjugate has rank one along its eigenvector e. Equation (2) says n perpendicular to e, i.e. V contains e. A side not parallel to e determines the eligible plane uniquely as span(v,e). Every nondegenerate triangle has such a side; charge each to one of them.

In both cases charge each triangle to an eligible side pair. The pair determines at most two affine planes, and in each at most two physical diameter-one circles, hence at most one third point per circle by no-four. This proves O(n^2).

## 4. Sole pole at a repeated eigenvalue

The only remaining case is L with eigenvalues lambda,lambda,mu, lambda!=mu, and the sole pole corresponding to repeated lambda. Write

    L=lambda I+(mu-lambda)e e^t

for a unit vector e along the simple axis. If V is any triangle plane not contained in e^perp, its compression eigenvalues are lambda and

    gamma=lambda+(mu-lambda)|proj_V e|^2 !=lambda.

The eigendirection for gamma is proj_V e, whether gamma is larger or smaller than lambda. The scalar compression plane e^perp would give no pole and so is excluded. Since only lambda remains a pole, the factor for gamma must cancel. By Section 1 at least one side v is parallel to proj_V e.

If v is not parallel to e, then the line in V perpendicular to v is also perpendicular to e, because v is along the projection of e to V. Hence

    V=span(v, v cross e).

This determines the plane uniquely from that side. If v is parallel to e, the plane contains e and is determined by any other side not parallel to e. Charge each triangle to a side of one of these two types. For a fixed side pair there are at most two eligible directions (one for each type), hence at most four circles through it as before. This completes B. The argument includes repeated eigenvalue cancellation and does not rely on two distinct poles or simple spectrum.

## 5. Arithmetic equality forces common function

In the rational coordinates of A, for each triangle the numerator P_T(alpha) of (1) is a homogeneous cubic in the coefficients alpha_j with rational coefficients, and its denominator Q_T(alpha) homogeneous quadratic. The actual denominator is positive. If two triangles have circumdiameter one physically, then

    P_T(alpha) Q_S(alpha)-P_S(alpha) Q_T(alpha)=0.

This is a homogeneous degree-five rational polynomial. By the assumed monomial independence it vanishes identically as a polynomial, not just at the physical coefficients. Thus the squared circumdiameter is one common rational function on the full coefficient space wherever the matrices are positive definite. (In rank two this is exactly the cross-multiplication degree-at-most-five argument for a ratio of degree >=6.)

The real coefficient span contains the positive definite actual G and has dimension >=2. There are two independent rational-coefficient positive definite members M,N of this span, because positive definiteness is open and rational coefficient tuples are dense. Choose M to avoid all orthogonality equalities of adjacent sides of the finitely many selected nonright physical triangles: each equality is a nonzero linear form on the coefficient space, since it is nonzero at G. Avoid a finite union of proper rational hyperplanes while remaining positive definite. Then choose independent N positive definite. This choice handles r>2 where the physical matrix need not be in the resulting pencil. Every selected triangle is not right in M, hence not right for both M,N. Restrict the common multivariate identity to the pencil M+sN; the denominators are nonzero for s>=0, so all triangles share its rational function. B now bounds H=O(n^2) with an absolute constant.

## 6. Unit edges and the minimum enclosing diameter

The unit-pair part uses the prior [A71 reciprocal spherical-curve theorem](reciprocal-spherical-curves-agent71.md), exact blob d69fb7cff09084d338211e4e97b72a0877228375, Sections 1 and 4. For completeness its relevant hypothesis is: if every vertex's marked reciprocal unit neighbors lie in a proper bounded-degree polynomial section of its unit sphere, then there are O_d(n^(4/3)) marked edges, with uniform constant.

Here even ordinary rational linear independence of the alpha_j suffices. If a unit displacement exists, 1 belongs to their rational span, say 1=sum alpha_j c_j. For every rational-coordinate unit displacement u, coefficient separation gives u^t M_j u=c_j. Take a nonzero rational combination L=sum q_j M_j with sum q_j c_j=0 (possible since r>=2 and M_j independent). Then all physical unit displacements w=T u satisfy the second homogeneous quadratic

    w^t T^(-t) L T^(-1) w=0.

This is nonzero and cannot vanish on the entire unit sphere by homogeneity. At every vertex it gives a proper reciprocal degree-two section, so A71 yields U=O(n^(4/3)). This is the known unit metric-pencil part, not claimed new here.

Every triple whose minimum enclosing diameter is one is either nonright acute and circumdiameter one, or has a unit side (right/obtuse/collinear). Hence F<=H+(n-2)U=O(n^(7/3)). This proves A.

## Scope and next directions

The new contribution is the shared circumdiameter rational-function theorem B and the resulting quadratic nonright-triple bound without height assumptions in A. The 4/3 unit estimate is the prior reciprocal criterion. The hypotheses do not cover a single rational proportional Gram form, low algebraic degree coefficient ratios, or arbitrary coordinate ranks greater than three. For r>=3 the degree-five independence condition is invariant under invertible rational changes of coefficient basis; it is stronger than linear independence and explicitly excludes low-degree polynomial relations. No original verified count changes. The proof uses elementary symmetric-form spectral theory, the circumradius identity, midpoint-circle geometry, and the cited incidence criterion; full formalization has not been attempted.
