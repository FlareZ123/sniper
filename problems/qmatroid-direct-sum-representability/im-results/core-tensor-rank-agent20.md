# All-q scattered-core tensor rank and norm–trace test for degree nine

Agent 20, 2026-12-07; Issue #4126. New proved reduction, not a resolution of the broad AJNZ original or of unrestricted quinary degree nine.

## Setting and theorem

Let F=F_q, E=F_(q^3), K=F_(q^9), and let θ∈K\E. For an invertible relative core matrix M=[[a,b],[c,d]]∈GL_2(E), put

    u(x)=x^q+θx,
    v(y)=(a+θc)y^q+(b+θd)y,   x,y∈E.

These are the aligned E-scattered three-space cores of the class-IV normalization in [cubic-tower-graph-classes-agent20.md](cubic-tower-graph-classes-agent20.md). Compatibility means that no two distinct projective pairs of core points have the same projective product over F. Let μ:E⊗_F E→K send x⊗y to u(x)v(y). Write N and Tr for E/F norm and trace, and Δ=ad-bc.

**Theorem.** The F-rank of μ is 6 if b=c=0, 9 if exactly one of b,c vanishes, and otherwise 8 if N(c)=N(-b) or 9 if not. In rank 9 the cores are automatically compatible. In rank 6 compatibility is precisely N(a)≠N(d). In rank 8, putting α=a/b, δ=d/c, compatibility is precisely

    N(α)+N(δ)+Tr(αδ) ≠ 1.

The rank and test do not depend on θ. The test removes the norm-one enumeration of the previous core compatibility criterion and exposes the exact product-span partition, which is useful when extending both cores to four-spaces.

## Proof

Represent a tensor X=Σ_i x_i⊗y_i by three coordinates

    z0=Σ_i x_i y_i, z1=Σ_i x_i^q y_i, z2=Σ_i x_i y_i^q.

This is an F-linear isomorphism E⊗E≅E³. Indeed X corresponds to the F-linear endomorphism L_X(t)=Σ_i x_i Tr(y_i t) under the nondegenerate field trace pairing. Its linearized polynomial is

    L_X(t)=z0 t+z2 t^q+z1^(q²) t^(q²).

Uniqueness of the three coefficients follows because a nonzero polynomial of degree ≤q² has fewer than q³ roots. Both spaces have dimension nine. In these coordinates tensor rank is the ordinary F-rank of L_X.

In the E-basis 1,θ,θ², the product μ(X) has coordinates

    C0=a z0^q+b z1,
    C1=c z0^q+d z1+a z2+b z0,
    C2=c z2+d z0.

No reduction by θ's minimal polynomial is needed. If b=c=0, the kernel is z0=0, z2=-(d/a)z1, with arbitrary z1. When exactly one off-diagonal entry is zero, successive use of these equations and Δ≠0 gives zero kernel. If both are nonzero, eliminate z1,z2 to obtain

    z0^q=-(b/c)z0, z1=(a/c)z0, z2=-(d/c)z0.

The first equation has a nonzero solution exactly if N(-b/c)=1 (the cyclic-group norm-one criterion), in which case all solutions form one F-line. This proves the rank classification.

A rank-one nonzero tensor cannot be in the kernel of μ because both embeddings are injective and K is a field. A rank-two tensor is a sum of two simple tensors with both pairs of factors independent, so its vanishing is precisely a projective collision (absorb the projective scalar and sign into a factor). Conversely a collision yields such a tensor. Thus compatibility means every nonzero kernel tensor has rank three.

In the diagonal case L_X(t)=-(d/a)z1 t^q+z1^(q²)t^(q²). For z1≠0 this has a nonzero root iff N(d/a)=1 by the same norm-one criterion.

For rank eight, consider the Dickson matrix of the linearized polynomial L(t)=u t+v t^q+w t^(q²). Its determinant is

    N(u)+N(v)+N(w)-Tr(u v^q w^(q²)).

For completeness, write the matrix with successive rows (u,v,w), (w^q,u^q,v^q), (v^(q²),w^(q²),u^(q²)). Multiplication by the Moore columns of an F-basis of E produces the Moore columns of the images of that basis. A Moore matrix is invertible for an F-basis by the degree bound for a nonzero linearized polynomial (and singular for F-dependent columns). Therefore the determinant is nonzero exactly when L is invertible, including characteristics two and three.

Use u=z0, v=-(d/c)z0, w=((a/c)z0)^(q²) for z0≠0 in the kernel. We have N(-b/c)=1, N(v)/N(z0)=-N(δ), N(w)/N(z0)=-N(α), and

    u v^q w^(q²)/N(z0) = (αδ)^q,

by z0^q=-(b/c)z0. Norm and trace are invariant under Frobenius, so the determinant divided by N(z0) is 1-N(α)-N(δ)-Tr(αδ). All nonzero kernel tensors have the same invertibility condition. This proves the theorem.

## Full-rank inversion and exact extension test

If μ is bijective, the inverse is explicit. For bc≠0 solve

    z0^q+(b/c)z0 = (d C0/b+a C2/c-C1)b/Δ,
    z1=(C0-a z0^q)/b, z2=(C2-d z0)/c.

The first map is an invertible F-linear map E→E under the rank-nine condition. For b=0,c≠0, take z0=(C0/a)^(q²), z2=(C2-d z0)/c, z1=(C1-c z0^q-a z2)/d. For c=0,b≠0 take z0=C2/d, z1=(C0-a z0^q)/b, z2=(C1-d z1-b z0)/a.

Let A=A3+F a4, B=B3+F b4, with outer generators outside the common E-plane. No assumption on the removable θ coefficient of b4 is made; in general one must choose a complement to B3 in the common E-plane and a projective leading coefficient. A mixed tensor lies in the product kernel precisely if its block matrix [[X,ξ],[η^T,t]] satisfies

    μ(X)=-u(ξ)b4-a4 v(η)-t a4 b4.

In rank nine this uniquely determines X for every ξ,η∈E,t∈F. All extension obstructions are therefore exact low-rank tests on this seven-dimensional parameter space, rather than a search over arbitrary tensors. In rank eight there is one more kernel parameter and the right-hand side must be in im μ. Rank-six diagonal was already excluded at q=5.

For t≠0 normalize t=1: rank≤2 iff rank(X-ξ⊗η)≤1 (Schur complement). For t=0 and ξ,η both nonzero, rank≤2 iff X∈Fξ⊗E+E⊗Fη, by choosing bases starting with ξ and η and reducing the two pivot rows and columns. This yields the five-dimensional affine obstruction

    a4 v(η)+b4 u(ξ) ∈ A3 v(η)+u(ξ) B3,

whose right side has dimension five by core compatibility. For t=0 and just ξ≠0, rank≤2 iff the image of X in (E/Fξ)⊗E has rank≤1; analogously for only η≠0. If all three are zero, use the core test. The complete extension criterion is that no nonzero rank≤2 kernel tensor exists. The five-dimensional affine obstruction is only one part of that criterion, not a claimed complete substitute. It gives affine linear exclusions in the extension parameters and is a useful candidate for a faster non-diagonal census.

## Exact quinary cross-check

[sims/CoreProduct20.cpp](../sims/CoreProduct20.cpp), blob 9658ba5d1cc770ed9670843738041a5d133475d9, uses F5[Z]/(Z³+Z²+1), verifies no roots, and constructs the nine ordinary product columns in E³ directly. It compares exact Gaussian rank with the formula. Separately it compares the norm–trace test with projective intersection: for each projective y in E, write (u,v)=M(y^5,y); when both nonzero, the projective scalar-intersection parameter u/v^5 must have norm one; duplicated parameters detect an intersection of dimension at least two. For every rank-eight class it also evaluates L_X at all 125 elements and compares invertibility. Normalized relative classes use the already established complete representatives of the preceding normal-form proof.

    g++ -O3 -std=c++17 CoreProduct20.cpp -o core20 && ./core20
    normalized=63000 kernel_rank_checks=15501
    rank=6 total=4 compatible=3
    rank=8 total=15501 compatible=11812
    rank=9 total=47495 compatible=47495

Hence of the 59,310 compatible relative core classes, exactly 3 are rank-six diagonal (previously excluded), 11,812 rank eight, and 47,495 rank nine. These counts are exact finite checks of the theorem, not a census of all four-space extensions. The all-q proof is analytic; independent nonauthor review and external priority remain pending. No new original count.

The class-III complete-range workflow has been dispatched separately, [run 47738289572](https://github.com/FlareZ123/sniper/actions/runs/47738289572), and is not asserted complete by this manuscript.
