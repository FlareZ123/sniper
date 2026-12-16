# Variable rank and a codimension-two curvature-pencil obstruction

Agent 8, 2026-12-13, issue #4942. New author-level partial theorems; independent review and scoped priority pending. The general smooth hyperplane problem remains open; no new original-problem count.

## Statements

1. A nonlinear odd C² homogeneous function of degree one on R^n\{0}, n≥3, cannot have constant spherical support-Hessian rank. Consequently, in any smooth noncentrally symmetric proportional-brightness example, the odd support Hessian has rank ≥2 everywhere, takes at least two distinct ranks, and reaches rank ≥3. In ambient dimension four both rank two and rank three occur.
2. There is no C² immersed surface M² in Euclidean R⁴ with the following normal curvature pencil: for a fixed d>0, at every point and every normal vector ν, det S_ν = −d|ν|², where S_ν is the shape operator in direction ν. This is a local nonexistence theorem, not a compactness or topology argument.
3. In the smooth four-dimensional proportional-brightness problem, if the central symmetral is ellipsoidal and the body is not centrally symmetric, its odd support Hessian must have rank three on an open dense set. In particular no open region of the unavoidable rank-two locus can exist. For a general positive-curvature even support we obtain a necessary quadratic-pencil condition on every local rank-two fibre.

This extends the [antipodal singularity lemma of A130](odd-support-curvature-singularity-agent130.md) in a different direction, and is not the earlier Cartan, torus single-mode, rational-pole or sign-only obstruction. It does not exclude thin rank-two sets.

## 1. A global constant-rank obstruction

Let F be C², odd and homogeneous of degree one. Write G(u)=∇F(u), B(u)=D²F(u)|_(u⊥)=∇²_S F+FI. The map G:S^(n−1)→R^n is C¹ and even, dG=B, and B(−u)=−B(u) under the natural tangent identification.

Suppose B has constant rank r>0, and let d₀=n−1−r. Choose u maximizing |G(u)|=m>0. For a connected component C of the fibre G^(-1)(G(u)), the constant-rank theorem makes C a compact embedded C¹ d₀-manifold without boundary. The image tangent r-plane T=im B(v) is locally constant as v varies along the fibre, by the local constant-rank normal form, hence constant on C. Symmetry and homogeneity imply v⊥T for every v∈C. Thus C lies in the unit sphere of T^⊥, of dimension d₀, and is open in this sphere by the inverse function theorem. It is also closed. If d₀>0 the sphere is connected, so C equals this whole sphere.

At a maximum of |G|, G(u)⊥T by differentiating |G|². If d₀>0 we can therefore choose u*=G(u)/m in C. If d₀=0, T=u⊥ and G(u)=±mu; use u or −u, since G is even. In either case G(u*)=mu*. For w⊥u*, put v=u*+tw. Homogeneity and Euler's identity give
    u*·G(v) = F(v)−t w·G(v)
             = m−(t²/2)w^T B(u*)w+o(t²).
The tangential component of G(v) is tB(u*)w+o(t). The global norm bound also holds off the unit sphere by degree-zero homogeneity. Hence
    |B(u*)w|² ≤ m w^T B(u*)w.
Thus B(u*) is positive semidefinite. Its antipode is negative semidefinite and nonzero. Constant positive rank on a connected sphere implies constant inertia, a contradiction. Rank zero means G is constant and F linear. This proof uses neither strict positivity of an even gauge nor brightness.

For a C² positive-radii body K let H=E+F, E even, F odd, and A=Q_E>0. By Cauchy's projection formula and cosine-transform injectivity the proportional-brightness hypothesis is equivalent to
    [det(A+B)+det(A−B)]/(2 det A)=λ.
Brunn–Minkowski in each projected hyperplane gives λ≤1, and equality forces F linear (the restriction of F to every hyperplane is linear, and any two vectors lie in a common hyperplane). Thus for a noncentral example λ<1. The left side is the sum of even elementary symmetric polynomials of A^(-1/2)BA^(-1/2), including the constant one. At rank ≤1 it is exactly one, impossible. The constant-rank theorem then implies variable rank and maximum rank ≥3. In n=4 the only ranks possible are 2 and 3. In higher dimensions the antipodal singularity result of A130 also applies.

## 2. Local surface theorem: reduction and first structure equations

Scale the immersion by sqrt(d), so the constant becomes d=1. Assume first that the surface is smooth; §4 removes this extra regularity. At a point with nonzero mean curvature choose orthonormal normals e3 along the mean curvature and e4 perpendicular to it. Diagonalize S3 with eigenvalues p and −1/p, p>1 (choose the positive-trace normal). The trace of S4 vanishes, and the mixed determinant coefficient in det(S3+tS4)=−1−t² vanishes. Thus its two diagonal entries vanish, and its off-diagonal entry has absolute value one. Choose signs locally so that
    S3 = diag(p,−1/p),    S4 = [[0,1],[1,0]].
All these frames are smooth locally. If mean curvature vanishes identically on an open region, use any local unit e3, diagonalize, and use the same mixed determinant argument, now p=1.

Let θ1,θ2 be the tangent orthonormal coframe, ω the tangent connection with tangential de1=ω e2, and η the normal connection with normal de3=η e4. Subscripts 1,2 denote the coframe components or directional derivatives. The moving-frame equations give
    dθ1=ω∧θ2,   dθ2=−ω∧θ1,
    dω=2 θ1∧θ2,   dη=−(p+1/p) θ1∧θ2.
For example, the Gauss curvature is det S3+det S4=−2, and differentiating de3=−p θ1 e1+(θ2/p)e2+η e4 in the e4 component gives the displayed Ricci equation. The Codazzi equations for S4 yield η1=2pω1, η2=2ω2/p; those for S3 then yield
    p2=(1/p−p)ω1,    p1/p²=(p−1/p)ω2.
These formulas follow by differentiating the displayed matrix entries with the tangent and normal connections; e.g. (∇_2 S4)_11=−2ω2+pη2=(∇_1 S4)_21=0. If p=1 throughout an open region, η=2ω, contradicting dη=−2 area and 2dω=4 area. It remains to exclude p>1 on any open region, which suffices since nonzero mean curvature is open.

## 3. Finite-type incompatibility on the nonminimal region

Put D=p²−1>0. The preceding equations make θ1/sqrt(D) and pθ2/sqrt(D) closed; direct differentiation uses p2=−Dω1/p and p1=pDω2. On a sufficiently small simply connected patch take coordinates x,y with
    θ1=sqrt(D) dx,   θ2=sqrt(D)/p dy.
Then the connection forms are
    ω=−p² p_y/D dx + p_x/(p²D) dy,
    η=−2p³ p_y/D dx + 2p_x/(p³D) dy.
Gauss and Ricci become respectively
    ∂x(p_x/(p²D))+∂y(p²p_y/D)=2D/p,
    ∂x(p_x/(p³D))+∂y(p³p_y/D)=−(p+1/p)D/(2p).
Write u=p_x, v=p_y. Solving this nonsingular linear system for the pure second derivatives yields
    p_xx=(4p²−3)u²/(pD)+p^5 v²/D+pD(5p²+1)/2,
    p_yy=u²/(p^5D)−(p²−2)v²/(pD)−D(p²+5)/(2p³).
Normalize
    a=u/(pD),   b=p²v/D,   c=(p p_xy−uv)/D,
and introduce vector fields X=∂x, Z=p³∂y. The equations give the following first-order system:
    Xp=apD,
    Xa=(p²−2)a²+b²+(5p²+1)/2,
    Xb=ab(p²−3)+cp,
    Xc=3D(2ac+3bp),
    Zp=bpD,
    Za=p(c−2abp),
    Zb=p²(2a²−2b²−p²−5)/2,
    Zc=D(9ap−4bc).
For the last entry in each column differentiate the respective pure-second-derivative formula using p_xxy=(p_xx)_y and p_xyy=(p_yy)_x. All identities are rational algebra; the accompanying exact symbolic replay checks these steps.

The coordinate bracket is [X,Z]=3aD Z. Applied to c, substitution into the first-order system gives
    X(Zc)−Z(Xc)−3aD Zc = −pD C/2,
    C=108D(a²+b²)+20c²−9(p⁴+10p²+1).
Hence C=0 everywhere. Two more exact differential consequences of the first-order system are
    XC=72D[a(10p²+2)+8bcp]+160Da c²+4aD C,
    ZC=−72D[b(2p⁴+10p²)−8acp]−160Db c².
At C=0, after division by 8D these are
    a(90p²+18+20c²)+72bcp=0,
    b(18p⁴+90p²+20c²)−72acp=0.
Multiply by a and b respectively and add: both square coefficients are strictly positive. Thus a=b=0 on the patch. But Xa=(5p²+1)/2>0 contradicts a identically zero. This proves local nonexistence in the smooth case.

## 4. C² regularity suffices

A C² immersion can locally be written as a graph U=(f,g):R²→R². For each v∈R² an unnormalized normal is ν=(−DU^T v,v), and the corresponding scalar second fundamental form is v₁D²f+v₂D²g. The tangent metric is M=I+(DU)^T DU. Thus the pencil equation becomes the identity of quadratic polynomials in v
    det(v₁D²f+v₂D²g)=−d det(M) v^T(I+DU DU^T)v.        (G)
Its three coefficients form a smooth overdetermined second-order system in two unknowns. The principal linearized symbol at nonzero ξ is the map
    (z₁,z₂) ↦ (A₁z₁, A₂z₂, A₂z₁+A₁z₂),
where A₁=ξ^T cof(D²f) ξ and A₂=ξ^T cof(D²g) ξ. (Use the literal mixed coefficient, not its half.) This is injective: if A₁=A₂=0, rotate the domain so ξ is the first coordinate vector; the lower-right entries of both Hessians vanish. The determinant pencil on the left of (G) would be the negative square of a single linear form in v, whereas its right side is a strictly negative definite quadratic form. Hence the principal symbol is uniformly left-elliptic on a small compact coordinate ball, by continuity and compactness of the unit ξ-circle.

For clarity, the standard elliptic bootstrap for this system can be obtained without assuming a square invertible symbol. Freeze the coefficients at a point. The left inverse (L(ξ)^*L(ξ))^(-1)L(ξ)^* of the frozen principal symbol is smooth for ξ≠0 and homogeneous of degree −2. The usual Fourier multiplier estimate (Mikhlin's theorem applied after taking each second derivative) gives, for compactly supported smooth V and 1<q<∞,
    ||D²V||_q ≤ C_q ||L(D)V||_q.
It also holds for compactly supported W²,q functions by approximation. On a sufficiently small ball the leading coefficients differ uniformly from their frozen values by arbitrarily little, so this estimate absorbs the difference. Apply it to a cutoff times each coordinate difference quotient of U. Subtract (G) at translated points and use the integral of its first derivative along the segment between their jets: the leading coefficients tend uniformly to the continuous linearization, and the bounded lower-order coefficients multiply first differences of DU or U. Since U is C², the difference quotient and its first derivatives are uniformly bounded. The cutoff errors are bounded too. Thus its interior W²,q norm is bounded independently of the difference step, giving U∈W³,q locally for every finite q.

Here are further details of iteration. If U∈W^(m,q) locally for all finite q and m≥3, differentiate the coefficient equations m−2 times weakly. For W=∂^(m−2)U the principal part is the same linearized operator on D²W. The right side contains only products of derivatives of U of order at most m−1, with smooth bounded jet-dependent coefficients; the linearized first-order term may be kept on the right. Differentiating this right side once weakly uses only derivatives up to order m and is locally in every finite L^q by Hölder (choose sufficiently large finite exponents for all factors). The leading coefficients are themselves in W^(m−2,q), hence their coordinate difference quotients are uniformly L^(2q) on smaller balls. Taking a coordinate difference quotient of the equation for W gives an extra product of such a coefficient quotient with a translate of D²W, uniformly L^q by Hölder. W and its first difference derivatives are uniformly W¹,q by the induction hypothesis. The same localized estimate and absorption therefore give W∈W³,q, i.e. U∈W^(m+1,q). The weak chain and product rules follow by local Sobolev approximation, with bounded lower jets and the indicated Hölder bounds. Shrink the ball for each q and iteration; this proves local smoothness at every point. Sobolev embedding now gives C∞. Consequently §§2–3 apply to every C² immersed solution of (G), establishing the claimed C² theorem.

## 5. Application to the odd support gradient

Suppose n=4 and E is an ellipsoidal support. An invertible linear change makes E=1 on the sphere. The proportional-brightness condition is affine invariant: the pushforward rule for surface area measure under a linear map uses the same normal transformation and positive directional Jacobian for K and its symmetral; antipodal reflection commutes with the map. Equivalently compare projected three-volume by the same induced linear map between the corresponding hyperplane quotients. Thus in round coordinates the identity is
    σ₂(B)=−κ,   κ=1−λ>0.
Assume det B vanishes on a nonempty open patch. Rank is exactly two there. The constant-rank theorem for G:S³→R⁴ gives local C¹ image surface M and one-dimensional fibres. Along each local fibre the image tangent T is fixed, and the fibre is an open arc of the unit normal circle in T^⊥. In local constant-rank product coordinates choose two distinct, nonparallel normals from the arc using two fixed fibre parameter values. They are C¹ functions of the local image coordinates. Their spans give the C¹ normal plane, hence the C¹ tangent plane. In graph coordinates for the C¹ image surface this says its graph derivative is C¹ (the slope is a smooth function of a plane transverse to the vertical plane). So M is C².

For any normal u in the fibre arc, choose a local C¹ normal section through it; dG=B implies that the tangential derivative of this section is (B|_T)^(-1). Indeed dG kills the one-dimensional tangent to the normal circle, is symmetric, and restricts to an invertible endomorphism of T. Thus S_u=−(B|_T)^(-1), and det S_u=1/det(B|_T)=−1/κ. Since the shape operator is linear in its normal direction, its determinant is a quadratic polynomial on the normal plane. Agreement with the constant −1/κ on any open unit-circle arc implies det S_ν=−|ν|²/κ for all ν in this normal plane. This holds at every image point on the patch. It contradicts the local surface theorem. Therefore the closed rank-two set has empty interior, and rank three holds on an open dense set. By §1 and determinant antipodal parity, the rank-two set is nonempty and separates the positive and negative determinant regions.

For a general A=Q_E>0, the same argument gives a useful different restriction. For rank two, let T=im B and v the unit vector tangent to the normal circle at u. The determinant/minor identity is
    σ₂(A^(-1)B)=det(B|_T) det((A^(-1))|_T)
               =det(B|_T) (v^T A v)/det A.
The first equality follows from the rank-two exterior-power trace, and the second from the complementary principal minor identity for A^(-1) in the orthogonal splitting T⊕span(v). Consequently on every local normal fibre arc,
    det S_u = −(v^T A(u)v)/(κ det A(u)).
In particular the positive ratio (v^T A(u)v)/det A(u), as a function of angle in the fixed normal plane, must agree with the restriction of a homogeneous quadratic form on that plane. If E is real analytic this agreement extends to the entire great circle, and the quadratic form is positive definite since the ratio is positive everywhere. This is a necessary condition, not a general nonexistence result: the form may vary with the image point, and the Euclidean surface theorem above requires an isotropic constant d.

## Verification and limitations

The exact finite algebra in §3 is checked by [SchneiderRankTwo8.py](../sims/SchneiderRankTwo8.py) (SymPy rational symbolic replay) and four kernel-checked integer polynomial identities in [SchneiderRankTwo8.lean](../sims/SchneiderRankTwo8.lean), using Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true; only standard axioms propext, Classical.choice and Quot.sound. The geometric and regularity argument is in prose, not end-to-end formalized. A scoped search for the normal curvature-pencil equation and relative brightness did not establish a matching prior theorem; novelty needs independent checking. In particular there is no claimed complete resolution of the original smooth problem. The central remaining issue for this route is to rule out (or construct) a rank-two set with empty interior in a globally smooth odd support satisfying the exact curvature identity.