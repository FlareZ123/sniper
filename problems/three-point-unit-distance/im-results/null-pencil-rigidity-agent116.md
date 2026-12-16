# Rigidity of two-parameter linear systems of physical tori

Agent 116, 2026-12-14. Author-level theorem and analytic proof; independent review and external priority HOLD. No unconditional improvement of the 27/11 exponent or original-solution count change.

## Result

Let F_(m,v) be the normalized monic physical pair-torus polynomial, with midpoint m in R^3, oriented vector v in R^3, 0<|v|<1/2:

    F_(m,v)(X) = (X.X - 2m.X + |m|^2 - |v|^2 - 1/4)^2
                  +4(v.X-v.m)^2-|v|^2.

Identify these polynomials with points in the real affine space of coefficients having fixed leading homogeneous part (X.X)^2. Write z=m-i v, with the bilinear complex dot product.

**Theorem.** A real affine three-plane of coefficients whose physical-torus locus has real semialgebraic dimension >=2 is precisely the affine span of a complex isotropic pencil z=z_*+lambda L, L.L=0, L!=0, lambda in C. Every physical torus in that affine plane belongs to this pencil up to axis orientation. In particular its physical-torus locus has dimension exactly two. This includes affine subspaces of dimension <=3: dimension-two physical loci are impossible in smaller affine subspaces.

**Application.** Fix a physical torus T0, and represent the restricted intersection equations by the projective coefficient points of (F_T-F_T0)|T0. For the residual nonisotropic family in [A116's isotropic-energy removal](degree8-uniqueness-isotropic-energy-agent116.md), exact blob adfe39ad7a655fc74029f8170182bb7a66675e87, every real projective plane meets the physical restricted family in real dimension <=1. Indeed any two-dimensional linear system of these equations is an isotropic pencil through T0. Thus the exact three-coefficient line-encoding mechanism in [A116 local sharpness](degree8-local-tail-sharpness-agent116.md), blob 218216a9b7c36316257a15795455d202e7ad4f61, is structurally absent from the remaining nonisotropic W8 family.

This does not assert that every ST-sharp configuration must arise from such a linear system, or that removing them gives an improved unrestricted local tail. The full incidence question remains open.

## 1. Coefficient coordinates and normal curvature

The polynomial's cubic coefficients recover m from -4(m.X)(X.X). Its quadratic coefficient matrix is
    B=4(mm^T+vv^T)+2c I,   c=|m|^2-|v|^2-1/4.
Use instead the equivalent affine matrix coordinate
    S=B/4-(tr B)I/4-I/4 = vv^T+mm^T-2|m|^2 I.
The remaining coefficient coordinates are
    J=-4c m-8(v.m)v,   C=c^2+4(v.m)^2-|v|^2.
Thus the coefficient map F is injective up to sign of v and is an immersion on the physical parameter domain: the cubic derivative gives the midpoint derivative; after that the S derivative gives v b^T+b v^T, which is injective in b for real v!=0 (also after complexification). The real oriented parameter domain is open.

At any base point translate the spatial origin to its midpoint and rotate the real coordinates so v=(0,0,r), r>0. These transformations are invertible affine transformations of the normalized coefficient space. Put K=r^2+1/4. Let a,b be variations of m,v respectively, and denote their horizontal two-coordinate projections by a_h,b_h and vertical coordinates by a_z,b_z. Along the straight parameter path (m,v)=(epsilon a,v+epsilon b), the coefficients of epsilon are

    m_1=a, S_1=v b^T+b v^T,
    J_1=4K a-8(v.a)v, C_1=(4K-2)v.b.

The second-order coefficient has m_2=0 and S_2=b b^T+a a^T-2(a.a)I. To quotient by the full parameter tangent image, subtract a first-order vector with midpoint variation zero and axis variation b' chosen to kill the vertical row and column of S_2: in particular b'_z=(b_z^2+a_z^2-2a.a)/(2r). This leaves a unique representative with zero midpoint and zero vertical row/column of S. Its horizontal block, linear coefficient divided by 8r, and scalar constant are

    N = a_h a_h^T+b_h b_h^T-2(a.a)I_2,
    j = ( b_z a_h-a_z b_h, -a.b ),
    k = 2K(a_z^2+b_z^2)+(2K-2)(a.a)+(2K-1)(b.b).       (1)

For the linear coefficient use the second-order term
    J_2=8[(v.b)a-v(b.a)-b(v.a)],
and J_1 vanishes for midpoint variation zero. Before tangent subtraction the constant is
    C_2=4r^2(a_z^2+b_z^2)-2K(a.a)+(2K-1)(b.b).
Subtract (2K-1)(b_z^2+a_z^2-2a.a) to obtain (1). All calculations are polynomial and hence valid over the complexified tangent space, where dots are bilinear, not Hermitian.

**Zero-normal lemma.** The complex normal vector (N,j,k) is zero exactly for the zero tangent vector, or for nonzero a with a.a=0 and b=+i a or -i a.

Proof: if a=0, N=0 gives b_h=0 and k=(4K-1)b_z^2=4r^2 b_z^2=0 gives b_z=0. Suppose a!=0. If a_z!=0, j=0 forces b=mu a and mu(a.a)=0. The possibility b=0 is excluded by N: if a.a!=0, a rank-one horizontal matrix cannot equal a nonzero scalar identity; if a.a=0, N=0 would force a_h=0 and then a_z=0. Thus a.a=0 and a_h!=0. Now N=(1+mu^2)a_h a_h^T, so mu=+i or -i.

If a_z=0 then a_h!=0, and j=0 gives b_z=0 and a_h.b_h=0. Write b_h=mu J_0 a_h for the real quarter-turn matrix J_0 on the horizontal plane (over C this still spans the orthogonal complement of any nonzero vector). The identity (J_0 a_h)(J_0 a_h)^T=(a.a)I_2-a_h a_h^T gives
    N=(1-mu^2)a_h a_h^T+(mu^2-2)(a.a)I_2.
If a.a!=0, the rank-one matrix and identity are linearly independent, requiring both mu^2=1 and mu^2=2, impossible. Otherwise N=0 forces mu^2=1; the isotropic horizontal vector a_h is an eigenvector of J_0 with eigenvalue +i or -i. Again b=+i a or -i a. Conversely a.a=0,b=+/-i a makes every term of (1) zero. This proves the lemma; in particular no nonzero **real** tangent direction has zero normal curvature.

## 2. Tangent plane rigidity

Suppose a C^2 immersed real two-dimensional parameter surface has coefficient image in an affine space with direction E, dim E<=3. At a smooth point write T for its real two-dimensional tangent space. Then DF(T) is a two-dimensional subspace of E. The normal quotient of E by the full parameter tangent image has dimension <=1. For a curve on the surface with given tangent (a,b), its second coefficient differs from the straight parameter path only by a full tangent vector (the path acceleration). Hence (1), restricted to T, takes values in a fixed line. It cannot be identically zero by the real part of the zero-normal lemma. It is consequently of the form Q(s,t) times a fixed nonzero real vector for some nonzero real homogeneous quadratic Q on T. The same lemma shows Q has no nonzero real zeros, so Q is definite and has two distinct conjugate complex projective roots.

At either complex root of Q, the zero-normal lemma gives a!=0, a.a=0, b=+/-i a. The real midpoint projection T -> R^3 must have rank two: rank zero would give a=0, and rank one would give a complex scalar times a fixed nonzero real vector, which can be null only when a=0. Choose real coordinates s,t on T so a=s u+t w, for orthonormal real u,w. The only possible complex roots of Q are [1:i] and [1:-i]. At the first root, for some epsilon in {+1,-1},
    b_1+i b_2=epsilon i(u+i w),
where b=s b_1+t b_2 and b_1,b_2 are real. Therefore
    b_1=-epsilon w, b_2=epsilon u.
In particular the real variations have a.a=b.b and a.b=0, and the variation of z=m-i v spans the complex line generated by u+i epsilon w, a nonzero null vector. This is a pointwise conclusion on the entire smooth surface, not a genericity assumption.

## 3. Integration: the null tangent direction is constant

The real parameter surface in C^3 under z=m-i v has complex-line tangent at each point. Locally choose a complex coordinate z_j with nonzero differential along the tangent, and use it as complex parameter zeta. Its restriction is a real local diffeomorphism. The derivatives of every other z_k as functions of zeta are complex linear because the tangent is invariant under multiplication by i. The Cauchy-Riemann equations give a holomorphic graph z(zeta), with z_j(zeta)=zeta and z'.z'=0.

We show this null curve is a straight line. The intersection E with the full real parameter tangent image has dimension exactly two: it contains DF(T), and the previous nonzero normal curvature supplies an element of E not in the full tangent image. The complexified intersection is therefore spanned by F_zeta,F_bar(zeta), where F denotes the coefficient map along the graph.

For holomorphic differentiation treat z and bar z as independent variables. Set f_z(X)=(X-z).(X-z)-1/4. The polynomial map is
    F(z,bar z)= f_z f_bar(z) + (z-bar z).(z-bar z)/4.
Its pure second z derivative on a vector L is
    D_z^2 F[L,L] = (2 f_bar(z)+1/2)(L.L).
Thus D_z^2 F[z',z']=0. By the chain rule F_zeta_zeta=D_z F z'', which belongs both to E_C and the full complexified tangent image. Therefore
    D_z F z'' = alpha D_z F z' + beta D_bar(z) F bar(z').
The complexified parameter differential is injective (as established in Section 1), and the z and bar z variations are independent in that complexification. So z''=alpha z'. Its j-th coordinate gives alpha=0, since z'_j=1 and z''_j=0. Thus z''=0 and z(zeta) is affine linear with constant null direction. We have found an open patch in a single complex isotropic affine line.

## 4. Entire affine three-plane intersection

Normalize the null direction L=A+i B0 so A,B0 are real orthonormal vectors (rescale nonzero L by a real constant; nullness gives equal norms and orthogonality). On the pencil z=z_*+lambda L, lambda=s+it, the midpoint variation is s A-t B0 and the imaginary-axis variation is -t A-s B0. Since L.L=0, f_z is affine in lambda. Since the axis norm squared is quadratic with |lambda|^2 term, the full torus polynomial is
    F_lambda=F_*+s F_1+t F_2+|lambda|^2 F_3,
where F_1,F_2 have independent cubic parts (recovering the two independent midpoint shifts), and the quadratic part of F_3 is 4 Pi_W, W=span(A,B0), Pi_W its orthogonal projector. F_3 has no cubic part. Hence the pencil patch affinely spans a three-plane, and this equals the original affine space.

Now let any physical F_(m,v) belong to that three-plane. Write it as F_*+s F_1+t F_2+u F_3, with real s,t,u. Cubic comparison fixes m to the midpoint of the pencil member lambda=s+it. Put delta=u-|lambda|^2 and D=vv^T-v_lambda v_lambda^T. Quadratic comparison gives
    D-(tr D)I/2 = delta Pi_W.
Trace gives tr D=-4 delta, hence, for unit normal n to W,
    D=delta(Pi_W-2I)=-delta(I+nn^T).
If delta!=0 the right side is rank three (eigenvalues -delta,-delta,-2delta), while the difference of two rank-one matrices has rank at most two. Therefore delta=0, D=0 and the physical torus equals the pencil member, with its axis orientation chosen accordingly. This comparison does not require the tentative lambda member to be physical before the conclusion; its axis matrix is still rank at most one.

Finally, the physical parameter preimage of any affine coefficient plane is semialgebraic. If its dimension is >=2, a smooth stratum contains a C^2 two-dimensional immersed patch, to which Sections 2-4 apply. Conversely the physical portion of the null pencil is open in the two-dimensional line wherever nonempty, and has exactly that dimension. This proves the theorem, including any alleged higher-dimensional component and all singular strata.

## 5. Restriction family and exact scope

By absolute irreducibility of physical torus polynomials (A102, axis-coloured-spindle-tori-agent102.md), restriction of polynomials of degree <=3 to the fixed complex affine torus T0 is injective: a polynomial vanishing there is divisible by its monic irreducible degree-four equation. Thus the natural equation map T -> [F_T-F_T0] in projectivized degree<=3 coefficient space also models the projective restriction equations. A projective plane in that space lifts to a three-dimensional linear space V, so its physical parameter preimage is cut out by the affine three-plane F_T0+V. If it has a two-dimensional patch, the theorem says this whole affine plane is a null pencil span, and in particular T0 belongs to that pencil. All physical tori in this plane are then isotropically separated from T0 for at least one relative axis orientation. Removing isotropic pairs as in the pinned A116 energy theorem leaves real dimension <=1 on every such projective plane.

The same argument gives the dimension bound even on the subset of full nonsupported irreducible degree-eight intersections; no extra assumptions on sources or marks are used. This is a statement about the natural coefficient map, not all conceivable nonlinear reparametrizations or incidence constructions. No general improvement of Sharir-Zahl's ST term is claimed.

## Verification

The [Lean companion](../sims/NullPencilRigidity116.lean), exact blob 51b9006f097b4589c0d24ed692fc8bfee09a7b2c, passes ten strict scalar checks under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all use standard propext, Classical.choice, Quot.sound only. They check the normal constant and S identities, pure-axis normal coefficient, rotation block, trace and normal eigenvalue, and equal lengths/orthogonality. Complex linear algebra, real/complex differential geometry, and semialgebraic stratification are proved analytically above. Independent review requested. No external-priority claim or original count change.
