# Characteristic three: the excess-five flat-form boundary

Agent 12, 2026-12-02. Analytic partial theorem, independent mathematical review and scoped priority pending. Builds on Agent 6's [radical-independent reduction](characteristic-three-rank-two-general-agent6.md) and [three-row polynomial lemma](characteristic-three-three-row-bound-agent6.md). No verified original-problem count increment.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Let F(x)=x³, R=F(A), K=ker F, D=R∩K, d=dim A, r=dim R, s=dim R². Over the separably closed generic extension use H(u,v)=λ(uv), N=rad H, n=dim N, n_R=dim(R∩N), P=K^perp, ρ=dim K/P, g=dim((A²∩K+P)/P), c=ρ−g. Define B=(A²+N)/N and j=dim(B^perp/(B∩B^perp)) in the nondegenerate space A/N; 0≤j≤c.

**Boundary theorem (conditional only on the explicit residual below).** If the generic rank m=rank H(D,R) is at least three and the regular image is not the degenerate hyperplane specified in §5, then

    d ≥ 3r−2s+6+2c−j+(n−n_R)
      ≥ 3r−2s+6+c+(n−n_R).

In particular, full Eggert d≥3r holds for s=3 and m≥3, regardless of the rank of F(R), the generic radical, or the embedding dimension. This eliminates all excess-five regular-image possibilities except one degenerate hyperplane. Cases m≤2 at s=3, the degenerate hyperplane, and unrestricted characteristic three remain open here.

There are two reusable ingredients: generic radical differentiation followed by p-independence works for **arbitrary codimension**, and a sharp small-kernel multiplier argument treats nondegenerate regular images with up to two complement dimensions.

## 2. Flat form and universal generic-radical lemma

We use the exact reduction in the radical-independent predecessor. After extending to an algebraic closure Ω of the generic field (perfect), set X=A/(A³)^perp, Y=A²/rad(H|A²), G the induced nondegenerate symmetric form, β(x,y)=[xy]. Products span Y; β has common radical zero, and

    G(β(x,y),β(z,w)) = λ(xyzw)
    H(x³,y) = G(β(x,x),β(x,y)).

The first expression is symmetric in all four arguments. The second is a well-defined semilinear pairing on X. Its kernel in the first variable is the linear subspace S=F^−1(N)/(A³)^perp of codimension h=r−n_R. The image of D lies in S, and H(D,x³) spans m independent pure cubes of linear forms on X. The exact dimension identity is

    dim Y=d−n−2(r−s+c)+j.

Multiplication by a∈A induces nilpotent operators U_a on X and G-self-adjoint M_a on Y, with β(U_a x,y)=M_aβ(x,y)=β(x,U_a y). These are algebraic identities; no generic λ detector is used over Ω.

Write e=Σ e_i b_i in an Ω-basis of X, with independent transcendentals e_i. Work over the rational function field L=Ω(e_i). Let I=im β(e,−), k0=dim I, and G_e(u,v)=G(β(e,u),β(e,v)). For any u in the L-radical of G_e, differentiate G_e(u,u)=0 with respect to e_i. The terms differentiating u vanish by radical membership, giving

    G(β(e,u),β(b_i,u))=0 for every i.

By L-linearity take b_i replaced by u itself. Then H(u³,e)=G(β(u,u),β(u,e))=0. The left side is Σ e_i H(u³,b_i), and every coefficient is a cube in L, since the base Ω is perfect and H(u³,b_i) is a pure-cubic polynomial in u. The e_i are linearly independent over L³: the monomials with exponents 0,1,2 in the independent variables form a basis over Ω(e_i³)=L³. Hence all H(u³,b_i)=0, i.e. u∈S_L. This argument also includes kernel vectors of β(e,−), with no separate regular-kernel perturbation needed.

Consequently, if δ=dim(I∩I^perp), then

    rank G_e = k0−δ,
    rank(G_e restricted in its first argument to S)=k0−δ−h.    (1)

The last identity follows because rad G_e⊂S and S has codimension h in X. This universal lemma does not claim that rad G_e⊂S at every specialization: it is used only at the rational generic point.

For three independent v_i∈D the rows P_i(e,w)=G_e(v_i,w) have quadratic coefficients in e, and P_i(e,e)=H(v_i,e³)=ℓ_i(e)^3, with independent ℓ_i. The polynomial rank lemma of Agent 6 gives rank P≥3. For completeness, in coordinates ℓ_i=e_i, rank one contradicts coprimality of two cubes and degree two. If rank two, divide the cross product of two independent columns by its gcd to get a primitive homogeneous normal q of degree δ0≤4. Then q·(e_1³,e_2³,e_3³)=0. The low-degree Koszul syzygy identity writes q=a×(e_1³,e_2³,e_3³), with deg a=δ0−3≤1 (degrees below three give no nonzero syzygy). Indeed canceled monomials are divisible by at least two cubes, never all three. Since the minors of [a,b] for b=(e_i³) have gcd one, any polynomial column in their rational span has polynomial coefficients in that basis, by solving with each nonzero minor and intersecting the resulting localizations. Its coefficient of b has degree −1, hence is zero. This contradicts rank two.

Therefore (1) gives

    k0−δ ≥ h+3.                                             (2)

Suppose dim Y≤h+5. If k0=h+3, (2) forces δ=0. If k0=h+4 and δ>0, then necessarily dim Y=h+5 and δ=1, and rank G_e=h+3. This case is addressed separately in §5. All other cases either have nondegenerate I or are impossible by (2).

## 3. Full regular image: normalized kernel at most five

If k0=dim Y, choose a regular e over Ω. The regular-kernel perturbation lemma gives ker β(e,−)=0: for u in that kernel, maximal-rank minors imply β(u,X)⊂I, while flatness gives β(u,X)⊂I^perp, so β(u,X)=0. Normalize by B0=β(e,−), writing B0(x*y)=β(x,y). The normalized product is commutative associative unital with unit e and nondegenerate invariant form G_X pulled back from G. Indeed invariance is flatness and associativity follows on pairing each triple product with a fourth argument. Multipliers act as U_a=L_{U_a e}=L_{t*a}, t=U_e e, so original multiplication on X is t*x*y. Here L_v is normalized multiplication by v. The normalized cube map has kernel S because H(x³,y)=G_X(x^{*3},y). Thus dim S≤5.

Let J be the nilradical of the normalized algebra. Its cube kernel is S. If J≠0, the coisotropic identity d_J=2r_J+n_J+ρ_J for the nilpotent algebra J gives r_J≤dim S−1≤4, since Ann J is nonzero and contained in its generic radical. A nilpotent of index q contributes q−ceil(q/3) independent positive powers whose cubes vanish, so every element of J has index ≤8. If dim F(J)²≥3, then r_J=4 and F(J)² has dimension three, forcing F(J) monogenic by nilpotent Nakayama. Its generator v has v⁴≠0, and v=b³ for b∈J, contrary to b¹²=0. Thus dim F(J)²≤2. Applying the established [full rank-two Eggert theorem](characteristic-three-full-rank-two-agent2.md) to J yields r_J≤2 and dim J≤7.

We show multiplication by t² on the span of normalized cubes has rank ≤2. The normalized algebra is a product of local algebras with residue field Ω. Each local factor with t²≠0 uses at least two cube-kernel dimensions: its nonzero t powers of exponents at least ceil(q/3), or t,t² if q=3. Thus there are at most two such factors. With two factors, each has kernel dimension ≤3, so by Eggert on its radical its dimension is ≤4, and t² kills its radical cubes. Only the two unit cubes contribute.

With just one active factor and radical J_i, its unit contributes one. If dim J_i^5≤1, then dim t²F(J_i)≤1. If J_i is monogenic, F(J_i) is spanned by the third and possibly sixth powers of its generator; t² kills the sixth power since J_i^8=0. Otherwise dim J_i/J_i²≥2. If dim J_i^5≥2, dimension ≤7 forces the first four power-layer dimensions to be exactly 2,1,1,1 and dim J_i^5=2. A one-dimensional degree-two layer in a standard graded algebra generated in degree one, in characteristic not two, is generated by a square x², and all later layers are spanned by x^a: every degree-two product is proportional to x², and x²y=x(xy) is proportional to x³; iterate. Hence dim J_i^5/J_i^6≤1, and J_i^6≠0 is generated modulo J_i^7 by x⁶. In fact x³ and x⁶ are independent by their different nonzero graded layers, so they span F(J_i) of rank ≤2, and t²x⁶=0. This again leaves at most one radical contribution. If there are no active factors the rank is zero.

Since H(x³,y³)=G_X(x^{*3},t²*y^{*3}), the rank of H(R,R) is ≤2, contradicting m≥3.

## 4. Nondegenerate proper regular image

Suppose I is nondegenerate and k0<dim Y. The kernel of β(e,−) is zero by the same regular-kernel perturbation. Thus dim X=k0, dim S=k0−h≤4. Write Y=I⊕W orthogonally with dim W≤2, and

    β(x,y)=B0(x*y)+f(x,y),   B0=β(e,−):X→I.

The commutative normalized product * is unital with unit e, and G_X is invariant by flatness; associativity is not assumed. The multipliers preserve I and W, and the restriction of M_e to W has square zero. Set U=U_e. Then U_a(x*y)=(U_a x)*y=x*(U_a y), U_a=L_{Ua}, original multiplication is U(x*y), and f(Ux,y)=M_e f(x,y). In particular L_x commutes with U. Define the semilinear C by G_X(C(x),y)=H(x³,y); it has kernel S and

    C(x)=(x*x)*x+T(x),
    G_X(T(x),y)=G(f(x,x),f(x,y)).

Since U is self-adjoint and M_e²|W=0, we get U²T=0. Consequently

    U²C(x)=L_x³(U²e),     C(Ux)=U³ C(x),
    H(x³,y³)=G_X(C(x),U²C(y)).

The middle identity follows directly by transferring H((ex)³,y)=H(x³,e³y). The unit chain has the full nilpotence index q of U because U^a x=(U^a e)*x. Also im U^ceil(q/3)⊂S, so q≤7. Moreover rank C(im U)=rank U−dim(im U∩S)≤rank U³, implying

    Σ_blocks min(block size−1,2)=rank U−rank U³≤dim S≤4.   (3)

Hence V=im U² has at most two nonzero Jordan blocks; if dim S≤3 it has at most one, with q≤5. For a single block of length ≤5, L_x|V is a polynomial in U, and its cube on U²e is supported only at the zeroth and third powers, so rank U²C≤2.

For two blocks, q≤3 gives rank U²≤2. If q=7, then im U³ has dimension at most four, with the main block alone contributing four. On this cyclic space the same cube-polynomial argument gives rank U³C≤2. Since rank C(im U)≥rank U−4, this forces rank U≤6, leaving only the main size-seven block and no other positive-length block in V. If q=6 then im U²⊂S and the main block already contributes four, again leaving one. For q=4,5, im U²⊂S, so the possible two-block types of V are (2,1), (2,2), (3,1).

For type (l,1) with l=2 or 3, choose chain generator v=U²e, last chain element w=U^(l−1)v, and single vector z. A commuting L_x has coefficients linear in x:
L_x v=a v+Σ b_i U^i v+c0 z, L_x z=d0 w+f0 z. Its cube on v is

    a³ v+d0 c0(f0−a)w+c0(f0−a)² z.

All coefficients of U²C(x) are pure cubes. If the z coefficient is zero, the w coefficient also vanishes. Otherwise c0 is proportional to f0−a by unique factorization, and d0 is likewise proportional if the w coefficient is nonzero. Thus rank of the cube span is at most two.

For type (2,2), view V as a free module of rank two over Ω[ε]/ε², ε=U, with first basis vector v=U²e (extend its nonzero top-chain class). Write L_x=[[a,b],[c0,d]], with entries linear in x over the dual numbers, and Δ=d−a. Then L_x³ v has entries

    a³+Δ b c0,     c0(Δ²+b c0).

Use subscripts 0,1 for constant and ε coefficients, writing c0 hereafter as c with components c_0,c_1. If c_0≠0, pure-cubeness of c_0(Δ_0²+b_0 c_0) forces Δ_0=α c_0 and b_0=β c_0 (including the zero polynomial case), by first reducing modulo c_0 and then dividing. Both ε coefficients are divisible by c_0² and are pure cubes, hence scalar multiples of c_0³. The constant coefficients are in span{a_0³,c_0³}. If c_0=0, the constant coefficients are a_0³,0 and the ε coefficients Δ_0 b_0 c_1, Δ_0² c_1. If the latter is zero both vanish; otherwise c_1∝Δ_0 and, if the former is nonzero, b_0∝Δ_0. The cube span again has dimension at most two. This completes the nondegenerate case, contradicting m≥3.

## 5. Remaining generic degenerate hyperplane

Here k0=h+4 and dim Y=h+5, I has radical line J=I^perp. By the regular-kernel lemma ker β(e,−)=T with β(T,X)⊂J. The following strengthening of the p-independence argument excludes this case directly.

Because I^perp=J⊂I, take generic e over L=Ω(e) and j0∈J nonzero. For every u in rad G_e, the derivative identity from §2 and polarization give G(β(e,u),β(w,v))=0 for all u,v∈rad G_e, w∈X. Choose u with β(e,u)=j0. Then β(rad G_e,X)⊂I. Also β(u,u)∈J, by flatness. This proves rad G_e⊂S (already proved generally), but does not by itself contradict (2), where rank G_e=h+3. To exclude this rank we use the quotient construction below.

Let T=ker β(e,−) over L. If t∈T, β(t,X)⊂J; write β(t,x)=ℓ_t(x)j0. For a nonzero such ℓ_t, flatness implies G(j0,β(x,y))=a ℓ_t(x)ℓ_t(y) with a≠0 (products span Y). It follows that for any t'∈T, ℓ_t' is proportional to ℓ_t, and the common radical condition gives dim T≤1. More importantly H(t,x³)=a ℓ_t(x)^3. Since t is in S this is not a contradiction. Thus T might be nonzero. A further argument is needed for this degenerate hyperplane.

**Status of this boundary:** Sections 2–4 establish the full inequality unless the maximal generic image is a degenerate hyperplane of dimension h+4 in Y of dimension h+5. In particular every other excess-five case is excluded. We do not yet claim the unrestricted rank-three statement of §1 in this exceptional case; the displayed inequality is established conditional on exclusion of this explicit residual. The unconditional preceding bound +5 remains valid. This manuscript preserves the new generic radical lemma and the nondegenerate excess-five exclusion; the degenerate hyperplane is the next obligation.
