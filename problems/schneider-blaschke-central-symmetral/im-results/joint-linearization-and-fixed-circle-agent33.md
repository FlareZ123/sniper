# Joint deformation, stationary-gauge obstruction, and fixed-circle rigidity

Agent 33, issue #4942, 2026-12-13. Author-level partial theorems; no claim to resolve the general smooth higher-dimensional problem or change the original solution count.

## 1. Exact equation and the joint characteristic set in dimension four

Write the support as E+F, with E even, F odd, and Q_g = Hess_S(g)+gI. Work on S^3 with A=Q_E positive definite and B=Q_F, and A+B, A-B positive definite. The cosine-transform reduction used throughout this dossier gives the exact equation
    R(E,F,d) = cof(B):A + d det(A) = 0,
where the common brightness factor is 1-d. In an asymmetric solution, 0<d<1: Brunn-Minkowski gives factor <=1, and equality on all hyperplanes makes the restricted odd support linear on every hyperplane and hence globally linear. Set M=A^(-1/2) B A^(-1/2), tau=tr(M), T=tau I-M. Equivalently sigma_2(M)=-d.

For even variation g, odd variation f, put X=A^(-1/2) Q_g A^(-1/2), Y=A^(-1/2) Q_f A^(-1/2). At fixed d,
    D R(g,f) = det(A)[(cof(M)+d I):X + T:Y].
To check this, polarize cof(B):A in B, or differentiate the determinant of A+sB and take its s^2 term; congruence by A^(-1/2) reduces the calculation to A=I. The 3-by-3 cofactor identity gives cof(M)=M^2-tau M+sigma_2(M) I, hence
    cof(M)+dI = -M T.
At a smooth exact solution, choose the coupled variation f=tau g. This is permitted by antipodal parity. In the principal symbol, Q_(tau g)=tau Hess(g)+lower-order terms. Consequently the coupled scalar operator has principal tensor (up to the standard overall symbol sign)
    det(A) A^(-1/2) T^2 A^(-1/2).
In particular, the common characteristic covectors of the full two-input linearization are exactly those with T A^(-1/2) xi=0. One direction follows by adding the two scalar symbols with multiplier tau, giving a squared norm; the other follows because M commutes with T.

This degeneracy is unavoidable. Under the natural antipodal tangent identification, A is even, M and T are odd. Thus det(T) is odd on the connected S^3 and vanishes somewhere. If an eigenvalue of T vanishes, write the corresponding M eigenvalue as tau and the other two as u,v. Then u+v=0 and uv=-d, so the M spectrum is {tau,+sqrt(d),-sqrt(d)}. In particular T has rank two unless tau equals one of those two endpoints, when T has rank one; rank zero is impossible. The entire joint linearization therefore cannot be uniformly elliptic even when arbitrary even/odd simultaneous deformations are permitted. This is a genuine obstruction to a naive elliptic implicit-function argument, not an obstruction to solutions themselves.

There is nevertheless a precise local bracket-generation route. At a smooth rank-two point choose a smooth unit eigenvector v0 for the simple zero eigenvalue t0 of T (continued near the point), and a smooth orthonormal complementary frame v1,v2. The principal square tensor is a positive scalar multiple of the sum of squares of the vector fields X_j=A^(-1/2)T v_j. At the point X_0=0 and X_1,X_2 span the horizontal plane. If X_i(t0) is nonzero for i=1 or 2, the bracket [X_i,X_0] at that point equals X_i(t0) A^(-1/2)v0, a vector outside that plane. This gives a sufficient step-two bracket-generation condition locally. No global hypoelliptic inverse, transversality theorem or solvability is asserted.

## 2. A stationary mixed-volume functional and its saddle obstruction

Use signed mixed volumes, extending the ordinary symmetric mixed-volume form by multilinearity to differences of support functions. This is legitimate for every C^2 F or test function g: adding a sufficiently large ball support gives a positive-curvature convex support. Fix F and let G range over even positive-curvature supports. Define
    V = V(E,E,E,E),
    N(G,H) = -V(F,F,G,H),
    Phi(G) = N(G,G)/sqrt(V(G,G,G,G)).
The surface-density formula in dimension four is V(h1,h2,h3,h4)=(1/4) integral h1 D(Q_h2,Q_h3,Q_h4), where D is the symmetric mixed determinant normalized by D(A,A,A)=det A. Since 3D(A,B,B)=cof(B):A, the exact equation implies
    N(E,g) = (d/3) V(E,E,E,g)
for every even C^2 g. Conversely stationarity of Phi at an even positive-curvature E gives this relation with d=3N(E,E)/V. Since the densities are even, testing all smooth even g recovers the pointwise equation. For a noncentral exact brightness candidate d>0, N(E,E)>0.

An exact critical E cannot be a local maximum. Let S be the support of a nonzero centered segment. Repetition of the same segment twice in a mixed volume gives zero, including with signed other arguments: for convex bodies this follows from volume being affine in the length of an added segment (Cavalieri along its direction), then polarization and signed multilinearity. Let a=V(E,E,E,S)/V>0; positivity follows from E being full-dimensional, for example by monotonicity against an inscribed ball. It follows exactly that
    Phi(E+tS)/Phi(E)=(1+2at)/sqrt(1+4at)>1 for t>0.
The second derivative at zero is strictly positive. To obtain an admissible smooth direction, approximate S by centered thin ellipsoids converging in support norm. Continuity of mixed volumes (also for signed arguments by multilinearity) preserves the strict second-variation sign for some sufficiently thin fixed ellipsoid. Its support is even and smooth, and E+tS_epsilon stays positive-curvature for small positive t (and also for sufficiently small negative t). Thus even in the smooth positive-curvature domain there is a strictly ascending direction at every asymmetric critical point.

For an arbitrary even smooth g, write a=V(E,E,E,g)/V and b=V(E,E,g,g)/V. Differentiating the two polynomials in t gives
    Phi''(0)/(2 Phi(E)) = N(g,g)/N(E,E)-3b+2a^2.
In primitive directions a=0, the sign is therefore the sign of
    -V(F,F,g,g)-d V(E,E,g,g).
For smooth E,F this quantity equals
    (1/12) integral [C(grad g,grad g)-tr(C) g^2],
    C=cof(B)+d cof(A).
Indeed the mixed determinant formula gives -(1/12) integral g C:Q_g. The cofactor of a spherical support Hessian is divergence-free: Q_h is Codazzi by the unit-sphere curvature identity, and differentiating the alternating-symbol formula for the cofactor gives cancellation by the Codazzi symmetry. Integration by parts on the sphere then yields the displayed quadratic form.

If C has a negative direction anywhere, take an even localized oscillatory test function supported near that point and its disjoint antipodal patch. In a sufficiently small chart choose a linear coordinate phase with covector in the strictly negative cone and a compactly supported bump. For g_k=bump*cos(k phase), with its antipodal copy, the gradient quadratic term has a negative leading term of order k^2: the integral of bump^2 sin^2(k phase) against the strictly negative coefficient tends to one half the corresponding integral, while bump-derivative cross terms are O(k). The zeroth-order term is bounded. Subtract a_k E to make g_k primitive, where a_k=V(E,E,E,g_k)/V is bounded by the surface-density formula and uniform boundedness of g_k. The subtraction affects the quadratic form by at most O(k) and O(1), so it remains negative. This gives a strictly descending direction. Together with the segment direction, every critical point with a negative direction of C is a saddle, not a local minimum or maximum.

The pointwise necessary condition for a local minimum has a simple eigenvalue form. Let x<=y<=z be the eigenvalues of M, with x<0<z (otherwise sigma_2 cannot be negative). C is congruent, up to the positive det(A), to diag(-x(y+z),-y(x+z),-z(x+y)). It is positive semidefinite exactly when y(x+z)<=0. To check sufficiency, if y>0 then x+z<=0 implies x+y<=0 and y+z>0; if y<0 then x+z>=0 implies y+z>=0 and x+y<0; if y=0 all entries are nonnegative. Necessity follows from the middle diagonal entry. Thus any gauge minimization approach to finding exact asymmetric examples must land in this dominance branch; sign-only constructions need not do so. The stationary formulation and forced characteristic set give distinct restrictions, neither of which alone decides existence.

## 3. Fixed-circle and additive pure-frequency rigidity, without symmetry of E

This argument works in all dimensions n>=3. Let U be a two-dimensional linear subspace. Assume the odd support F is C^2 and invariant under a compact orthogonal group H fixing U pointwise and acting irreducibly on U-perp (with no fixed vector). At u on the circle S(U), the tangent decomposition is the line U intersect u-perp plus U-perp. The symmetric operator B=Q_F(u) commutes with H. The cross-block vanishes since it would give a fixed vector; the transverse block is a scalar times the identity since each eigenspace of a commuting symmetric operator is invariant. (When the transverse space is one-dimensional, scalarity is automatic.) The scalar is a continuous odd function of u on S(U), hence vanishes somewhere. At that point rank B<=1.

For any dimension, exact relative brightness says
    [det(A+B)+det(A-B)]/(2 det A)=constant=1-d.
At rank B<=1, all elementary symmetric terms of A^(-1/2)BA^(-1/2) of degree >=2 vanish, so the factor equals 1. Equality in Brunn-Minkowski for every hyperplane projection then forces central symmetry, as above. The even gauge E need not have any symmetry.

In n=4=C^2 this also excludes all odd supports having only additive pure-coordinate angular modes, with arbitrary (even infinite) Fourier spectra and arbitrary even gauge. Precisely, suppose F=F1+F2, with each Fi C^2 and odd, F1 invariant under rotations of the w plane and F2 invariant under rotations of the z plane. Along the z-axis circle, F1 has the scalar transverse block just described. For F2, its invariance under z rotations and oddness imply F2(z,-w)=-F2(z,w). At w=0 its value and all second derivatives in w vanish. The w-linear coefficient is independent of the z angular coordinate, so the mixed derivative between the circle tangent and w is zero; the circle-tangent second derivative is zero too. Equivalently work with the degree-one homogeneous extension in a neighborhood of the circle; its Hessian restricted to the tangent space is Q_F2. Thus Q_F2 vanishes there. The same odd scalar zero for Q_F1 gives rank B<=1. This is a smooth rigidity subclass even without torus invariance of E and without a finite angular spectrum. It also applies when F admits this decomposition modulo translations, which have Q=0.

## Scope

All conclusions are conditional on the stated regularity and the exact brightness equation. The stationary Hessian calculation assumes smooth supports for the integration-by-parts step; the exact linearization and rank/fixed-circle statements require only the regularity specified in each section. The unresolved frontier includes general odd F with mixed angular modes and arbitrary even E. In particular, a sign-negative relative density is not equivalent to exact proportionality, and the saddle obstruction is not an impossibility theorem for stationary points.
