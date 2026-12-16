# Cubic intersection curves of aligned scattered cores: opposite compatibility, smooth residual conics, and exact class counts

Agent20, 7 December 2026. **Author-level all-q structural theorems**, with exact quinary replay. This refines the aligned-core branch of AJNZ §5, first question. It is not unrestricted degree-nine nonexistence. See [core classification](cubic-tower-graph-classes-agent20.md), [tensor rank](core-tensor-rank-agent20.md), [rank-eight trace theorem](rank-eight-orthogonal-quartic-agent20.md).

Let F=F_q, E=F_(q³), n=q²+q+1. In E² let S={(x^q,x)} and S^-={(x^(q²),x)}={(w,w^q)}. For invertible M=[[a,b],[c,d]], let B0=M S, p(y)=a y^q+b y and r(y)=c y^q+d y. Core compatibility means dim_F(S∩λ B0)≤1 for every λ∈E*, equivalently ratio compatibility in any common E-plane W of K=F_(q⁹): for λ outside E the distinct E-planes W,λW intersect in an E-line, and both cores are scattered. Scalar core classes identify E* multiples. Product ranks refer to dim_F span(S B0) after embedding W in K.

## 1. Opposite bad sets are disjoint

**Theorem 1.** Every scattered three-space B0 is compatible with at least one of S,S^-.

The coordinate swap J sends S to S^-. The earlier tensor-rank norm-trace test says a nondiagonal M can be incompatible with S only when b,c≠0, N(c)=−N(b), and, with α=a/b, δ=d/c, N(α)+N(δ)+Tr(αδ)=1. Diagonal bad M has equal coefficient norms, and triangular matrices with just one nonzero offdiagonal are compatible. If any entry vanishes, these cases for M and JM exclude simultaneous incompatibility (an incompatible diagonal swaps to compatible antidiagonal, where α=δ=0).

Otherwise suppose both M and JM bad. We must have N(c)=−N(b), N(a)=−N(d). Put e=N(a/b)∈F*, z=ad/(bc)∈E*, z≠1. The two norm-trace identities give N(z)=e², Tr(z)=1−2e, Tr(1/z)=1−2/e. Therefore z is a root of

    X³−(1−2e)X²+(e²−2e)X−e²=(X−1)(X+e)².

Since z≠1, z=−e∈F, whence e²=N(z)=−e³, so e=−1 and z=1, contradiction. This works also in characteristic two. ∎

## 2. Norm-intersection cubic and rational lines

Define C_M(y)=N(p(y))−N(r(y)), a homogeneous F-cubic on E. Its projective F-points correspond exactly to common E-directions of S and B0: both coordinates are nonzero there, and S slopes have norm one. Write k for their count. When compatible they yield k distinct projective λ with dim(S∩λB0)=1.

**Theorem 2.** For B0 compatible with S, C_M is identically zero iff B0 is a scalar copy of S^-. If nonzero, its F-line components correspond bijectively to projective λ with dim(S^-∩λB0)=2; there is at most one, and it exists iff B0 is incompatible with S^-. Moreover the residual conic is nonsingular and the line simple.

For a line component with underlying F-two-space U, p|U,r|U are injective, since common zero contradicts M invertible. The norm polynomials on U factor over E into three pairwise nonproportional conjugate linear forms (the ratio of images of independent F-basis vectors has degree three). Unique factorization gives p(y)=γ r(y)^(q^j) on U, N(γ)=1, j=0,1,2. Case j=0 violates scatteredness; j=1 violates compatibility with S since γ=λ^(q−1) for some λ; j=2 is exactly the claimed scalar intersection with S^- since λ↦λ^(q²−1) also has norm-one image. Conversely such intersection implies polynomial vanishing. If the norm polynomial is identically zero on all E, both maps injective and the same factorization argument applies, giving scalar-opposite. The earlier core classification applied to JM says each nondiagonal incompatible matrix has a unique bad projective scalar; the exceptional diagonal bad class is scalar-opposite. This proves uniqueness. The conic assertion follows below.

## 3. Complete hyperplane model of the line-component family

Scale B0 by its unique projective scalar having a two-space intersection with S^-. Then (p,r)↦p−r^(q²) has rank one on B0. Fix the representative d0 of its nonzero image line in E*/F*, so p=w+d0 L, r=w^q with L∈F. The F-linear map to (w,L) is injective with image a three-dimensional hyperplane in E⊕F. Apply the simultaneous diagonal transformation diag(d0^(-1),d0^(-q)) of W; it preserves S^- and sends S to a scalar copy of S (coordinate ratio norm one). The rank and compatibility of core products are preserved by simultaneous GL₂(E), because multiplication identifies Sym²_E(W) with K (basis 1,θ,θ²) and induces an invertible Sym² transform on all products.

Thus the normalized B0 is

    B_H={(w+L,w^q): Tr(ℓ w)+s L=0},     ℓ∈E*, s∈F.

Here ℓ≠0 because L is not identically zero. Conversely such a hyperplane gives an injective F-linear image B_H and rank-one difference from S^-, with E-span two (the split-coordinate linear output forms below are independent on the hyperplane). If scattered it is incompatible with S^- and hence compatible with S by Theorem 1. The normalization is unique: scalar-equivalent representatives intersecting S^- in dimension two differ by F* by uniqueness of the bad scalar, hence are equal. Their image line d0 is fixed and the hyperplane recovered by the injective map. This gives a bijection of line-component scalar classes with n choices of d0 and allowed projective normals [ℓ:s].

Write t=Tr(ℓ), S2(ℓ)=ℓℓ^q+ℓℓ^(q²)+ℓ^qℓ^(q²), D=S2(ℓ)−s t+s².

**Lemma 3.** B_H is scattered iff D≠0.

Extend scalars to E and use split coordinates w_i=w^(q^i) (i=0,1,2), L. These are valid E-linear coordinates on E⊗_F(E⊕F); the equation is ℓ0 w0+ℓ1 w1+ℓ2 w2+s L=0 where ℓ_i=ℓ^(q^i). Its output coordinates w0+L,w1 are independent on the hyperplane since ℓ2≠0. The unique E-relation line in the scalar extension of the three-space has a generator v0=(-ℓ2,0,ℓ0−s,ℓ2). Its semilinear Frobenius conjugates in that hyperplane are v1=(ℓ1−s,−ℓ0,0,ℓ0), v2=(0,ℓ2−s,−ℓ1,ℓ1). By the Moore determinant criterion these three vectors are independent over E iff relation coefficients in an F-basis span E over F, exactly scatteredness (a weight-two E-line is equivalent to an E-relation of coefficient F-rank two; rank one contradicts F-independence). If s≠0 project to the first three coordinates, an isomorphism: determinant N(ℓ−s)−N(ℓ)=−s D. If s=0 project off w0 instead (ℓ0≠0): determinant ℓ0 S2(ℓ)=ℓ0 D. ∎

The normalized norm difference factors as

    N(w+L)−N(w)=L Q(w,L),
    Q(w,L)=S2(w)+L Tr(w)+L².

The first factor is the rational line. In split coordinates grad Q has components T−w_i+L and T+2L, where T=sum w_i. A singular point of Q restricted to the hyperplane satisfies grad Q=τ(ℓ0,ℓ1,ℓ2,s), the hyperplane equation, and Q=0. Solving this linear system in every characteristic gives L=τ(2s−t), w_i=τ(t−s−ℓ_i). If τ=0 the vector is zero; for τ=1 direct substitution gives Q=D and the hyperplane normal applied to the vector gives 2D. Thus the conic is singular iff D=0 (over the algebraic closure as well, and in characteristic two Q=0 is essential). By Lemma 3 scatteredness implies nonsingularity. A nonsingular conic cannot contain the line as a component, so the line is simple. This completes Theorem 2. ∎

## 4. Exact product-rank partition and common-direction counts

**Theorem 4.** For the nonzero line-component family, core product rank is eight iff t=2s and nine otherwise.

The F-trace annihilators of all core products correspond bijectively to symmetric E-bilinear forms H with entries h0,h1,h2 in a W-basis (Sym²_E(W)≅K and the trace pairing). Orthogonality of S and B_H requires the coefficient of x under Tr to vanish:

    h0^(q²) w^(q²)+h2 w^q+(h1^(q²)+h1)w
        +(h0^(q²)+h1)L=0.

This E-valued F-linear map vanishes on the hyperplane iff it equals z(Tr(ℓ w)+s L) for some z∈E. Comparing unique linearized coefficients gives

    h0=z^q ℓ, h2=z ℓ^q, h1=z(s−ℓ^(q²)),
    z^(q²)(s−ℓ^q)=z(t−ℓ^q−s).

If z=0 the form is zero. Set a0=s−ℓ^q,b0=t−ℓ^q−s. They cannot both vanish, since a0=0 implies ℓ=s≠0 and b0=s. The last equation has a one-dimensional F-solution space exactly when both nonzero with N(a0)=N(b0); otherwise only zero. By expansion at scalar increment b0−a0=t−2s,

    N(b0)−N(a0)=(t−2s)(S2(ℓ)−s t+s²)=(t−2s)D.

Since D≠0, equality is exactly t=2s, where a0=b0≠0 and z∈F. The annihilator dimension one or zero gives product rank eight or nine. ∎

Let j count F-points where L=0 meets the residual conic. On the line we have Tr(ℓ w)=0, S2(w)=0. The conic S2(w)=0 in P_F(E) is nonsingular with q+1 points: S2(w)=N(w)Tr(1/w), so its points are inverse trace-zero projective lines. Nonsingularity follows from grad S2 in split coordinates (odd characteristic nondegenerate; characteristic two its unique polar radical direction is (1,1,1) where S2=1). Thus j=0,1,2 for external, tangent, secant lines, respectively. The entire cubic has k=2q+2−j points, and the number of projective ℓ giving j=0,1,2 is respectively q(q−1)/2,q+1,q(q+1)/2 by conic incidence.

For fixed ℓ (fix representative), D as a polynomial in s has exactly j roots. In odd characteristic its discriminant is t²−4S2(ℓ), also the discriminant of the binary quadratic on trace-zero x obtained by substituting w=1/x: using x2=−x0−x1, Tr(ℓ/x)=0 becomes

    −ℓ1 x0²−ℓ0 x1²+(ℓ2−ℓ0−ℓ1)x0x1=0.

The change of coordinates from any F-basis of the trace-zero plane to x0,x1 is invertible over E, and the odd-degree extension preserves square classes. Thus root counts match. In characteristic two if t=0 the binary form is a square with one root and D has one root; if t≠0, binary splitting is equivalent to absolute trace of ℓ0ℓ1/t² in E being zero. This absolute trace equals that of S2(ℓ)/t² in F, exactly the root criterion for D=s²+t s+S2(ℓ). Splitting over E is equivalent to splitting over F because [E:F] is odd.

There are therefore n(q−j) admissible classes per projective ℓ of type j. For odd q, rank eight requires s=t/2, admissible iff the discriminant is nonzero (j≠1). For even q, rank eight requires t=0, equivalent to j=1, and all q−1 admissible s work.

| k common E-directions | j | All compatible line classes | Rank 8, q odd | Rank 8, q even |
|---:|---:|---:|---:|---:|
| 2q | 2 | n q(q+1)(q−2)/2 | n q(q+1)/2 | 0 |
| 2q+1 | 1 | n(q+1)(q−1) | 0 | n(q+1)(q−1) |
| 2q+2 | 0 | n q²(q−1)/2 | n q(q−1)/2 | 0 |

All other classes in each row have rank nine. Total n(q³−q−1)=q⁵+q⁴−2q²−2q−1, agreeing with the earlier incompatible-class count minus one and Theorem 1. Total rank-eight row count n q² for odd q, n(q²−1) for even q. The one zero cubic is scalar-opposite (rank nine in odd characteristic, rank eight in even). For nonzero cubics with no F-line, k≤floor(q+1+2√q): if absolutely irreducible smooth use Hasse; if absolutely irreducible singular its unique singular point is rational and projection gives at most q+2 points; if geometrically reducible but no rational line, three conjugate lines have at most their common intersection rational.

## 5. Exact leading-direction filter

For any compatible aligned cores A0,B0 with k common E-directions, choose E-complement Ew to their common W. Fix A=A0+F(αw+u), α∈E*, u∈W/A0. Enumerate B=B0+F(βw+v) using a fixed representative β of each E*/F* direction and v∈W/B0 (n q³ extensions). An E-scalar intersection A∩λB can have an outer vector only for projective λ=α/β. Use this exact representative. Such a vector exists iff u−λ v∈A0+λ B0. If the core intersection is zero, the sum is W and the outer intersection is a single F-line, allowed. If the core intersection has dimension one, membership produces a forbidden second independent vector; exactly q² of the q³ offsets satisfy this affine hyperplane condition because the map from W/B0 onto W/(A0+λ B0) is surjective. All other E-scalars see only the compatible cores. Precisely n q³−k q² extensions of B pass all E-scalar compatibility tests, for every fixed A fourth vector. This is necessary, not sufficient for K-scalars outside E.

## 6. Rank-eight trace determinant and orthogonal involution

For a compatible rank-eight pair let H=[[h0,h1],[h1,h2]] be its nondegenerate E-plane trace form. B0 directions are exactly H-perpendicular directions of A0: for nonzero v∈B0 the functional β(v,A0) lies in the trace-zero hyperplane of E, so its F-kernel has dimension at least one, exactly one by scatteredness. This is a bijection. The common direction set is invariant under perpendicular involution, fixed points exactly H-isotropic directions in A0. Thus k minus their count is even.

A second plane cubic on κ∈E is the determinant of the F-symmetric form

    S_κ(x,y)=Tr(κ[h0 x^q y^q+h1(x^q y+xy^q)+h2 xy]).

Its projective zeros are precisely reciprocals of intersection scalars λ. For nonzero κ compatibility makes its rank at least two; at a zero rank two. Over split coordinates X_i=κ^(q^i), the diagonal entries are h2^(q^i)X_i+h0^(q^(i−1))X_(i−1), offdiagonal h1^(q^i)X_i between i and i+1 cyclically. With Δ=h0h2−h1², determinant expansion gives for κ≠0

    det(S_κ in split coordinates)/N(κ)
      =N(h0)+N(h2)+2N(h1)
        +Tr(Δ^q h0^(q²) κ^(q−1) + Δ h2^(q²) κ^(1−q)).

The determinant in an F-basis differs by a fixed nonzero square. At a rational zero its adjugate in an F-basis is a nonzero scalar times xx^T for the kernel line x. Differentiating in direction ν gives a nonzero multiple of Tr(ν β(u(x),u(x))), hence a rational singular point occurs exactly for an isotropic kernel direction. Conversely each isotropic direction of A0 gives such κ by the rank-two image of β(u,A0). For odd q at most two such directions (zero for anisotropic H). This provides an additional exact cubic test for rank eight.

## 7. Exact quinary replay

Standalone [F125 JS enumeration](../sims/core_intersection_cubic_agent20.js), blob 3e2119a7da2c10333c66ed9752cda9158c59220d, executed over F5[z]/(z³+z+1) with inverse checks, enumerating all 63,000 normalized M (same nonredundant conventions as earlier core checker). It computes both intersection scalars directly for each projective y, detects incompatibility by duplicate scalar classes, checks all projective F-lines for components (6>3), norm-cubic derivatives, rank-eight trace determinant formula and exact reciprocal scalar set. [Complete output](core-intersection-cubic-agent20.json), blob ccfbd205b65dd17693502c3d68cf1c3c29531958.

- 59,310 compatible classes: rank six 3, rank eight 11,812, rank nine 47,495.
- Both bad sets have size 3,690 with empty intersection.
- Nonzero cubics with rational line: 3,689 classes:

| k | rank 8 | rank 9 | total |
|---:|---:|---:|---:|
|10|465|930|1,395|
|11|0|744|744|
|12|310|1,240|1,550|

- One zero cubic (rank nine); 55,620 nonzero cubics without a rational line. Among rank-eight non-line classes the counts for k=0,4,5,6,7,8,10 are 63,2790,930,2480,1240,2790,744. Complete JSON includes rank-nine and singularity distributions.

For the remaining q5 rank-eight branch the distinguished trace must have rank two by the completed scattered-core radical census. This table and offset filter make its E-scalar constraints explicit and partition the large-common-direction families into exact low-dimensional hyperplane normal forms. They do not address every K-scalar collision; generic rank-eight/rank-nine four-space existence is still open. No original count increment, independent review and external priority confirmation pending.
