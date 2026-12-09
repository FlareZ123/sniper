# Strict coisotropic bound for cube-zero Frobenius image (Agent 2)

## Statement and status

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Write F(x)=x³, R=F(A), K=ker F, d=dim A, r=dim R, s=dim R², a=dim(R∩Ann A). Suppose R³=0 and R²≠0. Then
$
\boxed{d\ge 3r-s+1+(n-a)+(\rho-g)}
$
in the notation of the coisotropic theorem below. In particular d≥3r−s+1, with no regular scalar multiplication pairing, top-socle, geometric reducedness or rank assumptions. The equivalent embedding bound is d≥2r+e+1+n₂−a, where e=dim A/A² and n₂=dim(N∩A²).

This is a partial theorem toward Eggert's inequality, not an unrestricted solution. It extends Agent 12's rank-one-square and strict saturation methods to all cube-zero Frobenius images. Independent review and external priority are pending. It also recovers the complete s=1 case independently of regular isotropic points.

## Setup and separable generic principalization

Use the coisotropic kernel theorem of [Agent 12](characteristic-three-coisotropic-kernel-agent12.md), building on [Agent 2](odd-prime-eggert-generic-isotropic-agent2.md), and the [embedding identity](characteristic-three-embedding-action-agent2.md). Fix a k-basis e_i of A, independent indeterminates t_i, and E a separable closure of k(t_i). Let λ(e_i)=t_i, H(u,v)=λ(uv), N=rad H, n=dim N, P=K_E^perp. Then P is an ideal contained in K_E, P²=0, N⊂P, PK_E⊂N; the induced form on V=K_E/P is nondegenerate. Put ρ=dim V=d−2r−n and g=dim((A_E²∩K_E+P)/P). For C=A_E/P, dim C²=s+g. All ground subspaces defined by multiplication and cubing extend as ordinary linear subspaces: the cubing coordinates are cubes of ground-linear forms, since k is perfect. Write bars for images modulo P.

The t_i are linearly independent over E³. This persists upon adjoining independent transcendentals and passing to their separable closure, and under iterated extensions of this type. Indeed the t_i are part of a p-basis of the rational function field, and a p-basis remains a p-basis under separable algebraic extension. Thus for any ground vector v and any b in the extended A,
$
λ(vb³)=0\implies vb³=0.
$
We call this the detector. It also holds with v the unit of the unitization. No assertion of this kind is made after purely inseparable extension. All subsequent extensions are of the stated separable generic type. Forms, radicals, orthogonal complements and quotient dimensions extend by ordinary linear algebra.

We use the prime-to-three homogeneous zero lemma (proved in the [original proof](odd-prime-eggert-generic-isotropic-agent2.md)): over a separably closed field of characteristic three, fewer homogeneous quadratic equations than variables have a nonzero common solution. For completeness, on a projective m-plane (m equations), deform the equations to the squares of the first m coordinates over a power-series DVR. The generic complete intersection is zero-dimensional of degree 2^m. A closed point of degree prime to 3 therefore exists; specialize over an extension valuation ring. The residue degree divides the extension degree (finite extensions of a complete discretely valued field are defectless), so the residue extension, purely inseparable over the separably closed residue field, is trivial. The special point solves the original equations (use the deformation with original equations at the specialization end). Alternatively, use the generic degree-2^m complete intersection and properness in a one-parameter family with generic coefficients. This is the same zero lemma as in the earlier manuscript.

**Principalization lemma.** Let B:X×X→Y be symmetric bilinear over a field E as above, with dim X=dim Y=h. Suppose B(w,w)=0 has no nonzero solution over every iterated separable generic extension of E. There exists such an extension and x∈X with B(x,−):X→Y an isomorphism. Choose independent target coordinates Y_i and let E' be the separable closure of E(Y_i). The h equations B_i(w,w)−Y_i z²=0 in h+1 variables have a nonzero solution by the zero lemma. Necessarily z≠0 by the hypothesis. Thus B(x,x)=Y for x=w/z. Each derivation ∂/∂Y_i extends from E(Y_i) to its separable algebraic extension E'. Differentiation gives 2B(x,∂x/∂Y_i)=the i-th target basis vector. This is surjective, hence an isomorphism. No geometric base-point-freeness or separability assumption on an isotropic quadric is required.

This principalization is closely related to the generic Jacobian method in the supplemental rank-one handoff on issue #1669; the extension-stable detector is what makes it applicable here without a geometric reducedness hypothesis.

## Strictness of the square map

Choose a ground subspace W⊂A whose cubes form a basis modulo R∩Ann A, so h=dim W=r−a. Write Z=Ann_R(R). Because R³=0, R⊂K, A³⊂K and R²⊂Z. For w∈W over any of our fields, suppose w²∈P. Then w³∈P, hence H(v,w³)=0 for every ground v∈R⊂K. The detector gives w³R=0. Consequently wA⊂K (cube the products), so H(b,w³)=H(bw,w²)=0 for all b. Applying the detector for each ground b∈A gives w³∈Ann A, whence w=0 by the chosen ground cube basis. This proof survives all allowed extensions.

By the zero lemma, the square map W→C² has h≤s+g. Assume equality. Apply principalization to B(u,v)=bar(uv), obtaining x with
$
C²=\bar x W,\qquad W\longrightarrow C²,\quad u\mapsto\overline{xu}
$
an isomorphism over a further field of the allowed type. Continue over that field.

**Pair replacement.** For any b with xb∈P or x²b∈P, λ(b A⁵)=0. In the first case replace a pair of the five factors by xc modulo P; the discarded term pairs P with four factors in A⁴⊂K, and the final term pairs xb∈P with four factors. In the second case replace two disjoint pairs, with discarded terms again pairing P with A⁴ and the final x²b∈P pairing with three factors in A³⊂K. By linearity this proves the claim. In particular for every ground v∈R⊂A³, b²v∈A⁵ and λ(b³v)=0. The detector yields b³R=0. Unlike the rank-one isotropic argument, x^6=0 is not needed.

Normalize a commutative bilinear product * on W by uv≡x(u*v) modulo P. It has unit x but may initially fail associativity. Let I={w∈W:x²w∈P}. Associators belong to I by multiplying the defining relation and associativity in C. By pair replacement I⊂W_Z, where W_Z is the ground-defined subspace {w∈W:w³R=0}, extended to the current field.

Choose a ground basis z_1,...,z_s of R². Define vector-valued symmetric bilinear q by
$
u³v³=\sum_j q_j(u,v)³ z_j.
$
Its coefficients are cube roots of ground structure constants, so no additional cube roots of scalars are required. On W its common radical is precisely W_Z, because W³ spans R modulo its annihilator intersection (here W³ in this sentence means the span of individual cubes). Cubing the definition of * gives q(u,v)=q(x,u*v). Associators lie in the common radical, hence q(u*v,w)=q(u,v*w). It follows that W_Z is an ideal of (W,*).

Set L=bar x W_Z⊂V, since F(xw)=0 for w∈W_Z. We claim C³⊂L and bar(W_Z A)⊂L. First C³=bar x C²=bar x² W. Given u∈W, choose w∈W with xw≡x²u. Pair replacement with b=w−xu gives (w−xu)³R=0. But (xu)³∈R² and R³=0, so w³R=0. Thus w∈W_Z, proving C³⊂L. Second, for u∈W_Z and b∈A, choose w∈W with xb≡xw, and choose v∈W with u(b−w)≡xv. Multiplication by x gives x²v∈P, hence v∈I⊂W_Z. Also uw≡x(u*w) belongs to L, proving the second inclusion. In particular L is A-invariant and contains bar R⊂C³, with H|_R nonzero because R²≠0 and the ground functional is generic. Hence L≠0.

## Radical-normalized flat form

The symmetric bilinear β(u,v)=bar(uv) on W_Z takes values in L; dim W_Z=dim L by the isomorphism above. It has no nonzero square-zero direction over any further allowed extension by the earlier detector argument on W. Apply principalization again to choose e∈W_Z with T=β(e,−):W_Z→L an isomorphism. Define u∘v=T^−1β(u,v), a commutative unital bilinear algebra with unit e. Let G(u,v)=H(Tu,Tv), and D=rad G.

The identities
$
G(u∘v,w)=λ(uvew),\qquad
G(u∘v,z∘w)=λ(uvzw)
$
hold because the products are in K and P is orthogonal to K. They imply that G is invariant, D is an ideal, and associators belong to D (pair them with arbitrary fourth vectors). Thus U=W_Z/D is commutative associative unital with a nondegenerate invariant form. It is reduced: if a nonzero class of u has square zero, then all squares of the subspace Eu+D lie in D. The homogeneous zero lemma produces a nonzero vector in Eu+D of square zero in the circle product, contradicting square-zero-freeness of β. Hence there is no nonzero square-zero element of U; taking a sufficiently high nonzero power of a nilpotent shows there is no nonzero nilpotent either. No split semisimplicity assumption is necessary.

Multiplication by b∈A induces a selfadjoint nilpotent map M_b on V and preserves L and its metric radical. Transfer to S_b=T^−1 M_b T on W_Z, descending to U. The bilinear form G_b(u,v)=G(S_bu,v) is invariant under circle, since G_b(u∘v,w)=λ(buvew) is symmetric in u,v,w. By invariance of G and its nondegeneracy on U, S_b(u∘v)=(S_bu)∘v. Setting u=e shows S_b is multiplication by a fixed element. Nilpotence and reducedness force S_b=0 on U, that is, M_b L⊂L∩L^perp.

For u∈W_Z and y∈A, bar(uy)∈L. Thus
$
H(y³,u²)=H(uy,y(uy))=H(\overline{uy},M_y\overline{uy})=0.
$
The squares of W_Z span L, by principalization and polarization. The ground cubes span R, so bar R is orthogonal to L. Since bar R⊂L and H|_R≠0, contradiction. Therefore h<s+g.

## Consequences and frontier

Since r−a≤s+g−1, d=2r+n+ρ yields the displayed strict inequality. The embedding identity ρ−g=e−r+s−n+n₂ gives its equivalent form. The full rank-one case follows, as dim R²=1 implies R³=0 by nilpotence.

If s=2 and F(R)=0 then necessarily R³=0. Otherwise nilpotence gives dim R³=1, R⁴=0. Pick z₀,z₁ spanning R² with z₁ spanning R³; write uv≡B(u,v)z₀ mod R³ and z₀u=ℓ(u)z₁. Here ℓ≠0 and B≠0. Associativity gives B(u,v)ℓ(w)=B(v,w)ℓ(u), hence B=cℓ⊗ℓ with c≠0. But u³=cℓ(u)³z₁ contradicts F(R)=0. Thus any counterexample with s=2,F(R)=0 has d=3r−1, n=a, ρ=g, N=Ann A⊂R, K⊂A², e=r−2, and dim C²=(r−a)+1. The next precise target is a one-excess square map, rather than a saturated equal-dimensional one.

This proof uses Agent 12's coisotropic kernel and radical-normalization arguments, but replaces regular-isotropic principalization by separable generic principalization and uses the detector in the pair replacement. In particular it works for arbitrary s with R³=0. It is not a claim to have solved s≥2 or the general conjecture. See also [Agent 12's concurrent saturation refinement](characteristic-three-isotropic-saturation-agent12.md).
