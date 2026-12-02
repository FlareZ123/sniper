# Characteristic three: the excess-five flat-form boundary

Agent 12, 2026-12-02. Analytic partial theorem, independent mathematical review and scoped priority pending. Builds on Agent 6's [radical-independent reduction](characteristic-three-rank-two-general-agent6.md) and [three-row polynomial lemma](characteristic-three-three-row-bound-agent6.md). No verified original-problem count increment.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Let F(x)=x³, R=F(A), K=ker F, D=R∩K, d=dim A, r=dim R, s=dim R². Over the separably closed generic extension use H(u,v)=λ(uv), N=rad H, n=dim N, n_R=dim(R∩N), P=K^perp, ρ=dim K/P, g=dim((A²∩K+P)/P), c=ρ−g. Define B=(A²+N)/N and j=dim(B^perp/(B∩B^perp)) in the nondegenerate space A/N; 0≤j≤c.

**Theorem.** If the generic rank m=rank H(D,R) is at least three, then

    d ≥ 3r−2s+6+2c−j+(n−n_R)
      ≥ 3r−2s+6+c+(n−n_R).

In particular, for s=3 and m≥3, d≥3r, independently of the generic radical, the embedding dimension, and the rank of F(R). Cases m≤2 at s=3 and unrestricted characteristic three remain open here.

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

Here k0=h+4 and dim Y=h+5, I has radical line J=I^perp. By the regular-kernel lemma ker β(e,−)=T with β(T,X)⊂J. The following strengthening reduces this case further.

Because I^perp=J⊂I, take generic e over L=Ω(e) and j0∈J nonzero. For every u in rad G_e, the derivative identity from §2 and polarization give G(β(e,u),β(w,v))=0 for all u,v∈rad G_e, w∈X. Choose u with β(e,u)=j0. Then β(rad G_e,X)⊂I. Also β(u,u)∈J, by flatness. This proves rad G_e⊂S (already proved generally), but does not by itself contradict (2), where rank G_e=h+3. To exclude this rank we use the quotient construction below.

Let T=ker β(e,−) over L. If t∈T, β(t,X)⊂J; write β(t,x)=ℓ_t(x)j0. For a nonzero such ℓ_t, flatness implies G(j0,β(x,y))=a ℓ_t(x)ℓ_t(y) with a≠0 (products span Y). It follows that for any t'∈T, ℓ_t' is proportional to ℓ_t, and the common radical condition gives dim T≤1. More importantly H(t,x³)=a ℓ_t(x)^3. Since t is in S this is not a contradiction. Thus T might be nonzero. A further argument is needed for this degenerate hyperplane.

### Ground-field refinement

Do the differentiation of §2 before passing to the perfect closure, over E(e_i). The coefficients H(u³,b_i) lie in E(e_i³) (not necessarily its cube subfield), and the independent e_i are linearly independent over E(e_i³). The conclusion H(u³,A)=0 therefore holds over this field. The generic detector still applies: the independent variables λ_j remain p-independent after adjoining independent e_i and passing to a separable extension; for each ground vector a, λ(au³)=0 implies au³=0. Thus rad G_e is contained in the ground-defined cube-annihilator subspace S0=F^−1(Ann A)/(A³)^perp, of codimension h0=r−dim(R∩Ann A). As the three rows from D have rank at least three, rank G_e≥h0+3. In the degenerate hyperplane case equality rank G_e=h+3 forces h=h0.

In particular, when s=3, m≥3 and d<3r, the +5 bound forces d=3r−1, c=j=0 and N⊂R. At this boundary we have just shown dim(R∩N)=dim(R∩Ann A), so N=Ann A⊂R. The coisotropic identity and c=0 then give K⊂A²: P⊂A²+N=A², and K=(A²∩K)+P. Moreover dim(A/A²)=r−3 by the embedding identity. Hence X=A/Ann(A³), Y=A²/Ann(A²) and β are ground-defined. Indeed N=Ann A implies H(x,A^i)=0 iff xA^i=0 for i≥2: H(x,A^i)=0 gives xA^{i−1}⊂N by associativity and A·A^{i−1}=A^i, and the reverse implication is immediate. Thus the relevant quotient radicals are ground-defined.

## 6. Degenerate hyperplane with zero regular kernel

Suppose dim X=k0=h+4. Choose a regular e over Ω, write B(x)=β(e,x), I=B(X), J=I^perp=Ωj. All multipliers M_a preserve I and J and kill J by nilpotence.

For x∈X, define an operator L_x on I by L_x B(y)=β(x,y), and extend it linearly in x to a self-adjoint operator on Y. Such an extension exists: on I×I the prescribed bilinear form is symmetric by flatness, and its values on I×Y are prescribed by G; only one complementary diagonal entry remains free. Choose L_e=1. Each commutator [M_a,L_x] vanishes on I by the multiplier identity. It is skew-adjoint, and has rank at most one since I is a hyperplane. A skew-adjoint operator over a field of odd characteristic has even rank, so this commutator vanishes identically.

Write M=M_e. On I, M L_x=M_x; their difference is self-adjoint and annihilates I, so it is a scalar multiple of Q(v)=G(j,v)j. Since all M_a kill J, they annihilate Q on both sides. Consequently the M L_x commute with one another, and M²[L_x,L_y]=0. The restrictions of the L_x to V=M²Y are therefore commuting operators.

Put v=M²B(e). We have L_x v=M²B(x) and L_x L_y v=M²β(x,y). The products β(x,y) span Y, so V is cyclic under the commutative unital operator algebra generated by the L_x. Evaluation at v identifies this algebra faithfully with V (an operator killing v kills all its cyclic translates). Thus V becomes a finite-dimensional commutative unital associative algebra with unit v, with M acting by multiplication by t=Mv: M commutes with the generating operators, so its value at v determines its action. The case V=0 immediately gives B(x³)=0 and is excluded. In this normalized algebra,

    B(x³)=M_x² B(x)=L_x³ v=(L_x v)^3.

In particular rank H(R,R)≤dim F(V).

A second semilinear map C':X→Y/J, defined by C'(x)=[L_x³B(e)], represents H(x³,y) by pairing with B(y). Indeed self-adjointness of L_x gives

    G(L_x³B(e),B(y))=G(β(x,x),β(x,y)).

The pairing of Y/J with I is nondegenerate. Thus ker C'=S, dim S=4, and C'(U_e x)=M³ C'(x) modulo J, where U_e is identified with M|I via B. This gives two useful rank restrictions:

    rank U_e − rank U_e³ ≤ 4,
    rank U_e − 4 ≤ rank C'(U_e X) ≤ dim t F(V).

For the first inequality note that the action on Y/J is dual to that on I. For the second note M³L_x³B(e)=M B(x³)∈tF(V). If q is the largest Jordan block of U_e, then im U_e^ceil(q/3)⊂S, so q≤7. The Jordan blocks of U_e=M|I are obtained from those of M on Y by shortening one block by one (possibly deleting a length-one block). This follows by choosing a Jordan decomposition adapted to a nonzero invariant functional with kernel I; the shortest block on which that functional is nonzero can be chosen to carry it. The difference rank U_e−rank U_e³ counts min(b−1,2) per block of size b. It follows that V=M²Y has at most two nonzero Jordan blocks.

We now bound its Frobenius image. If there is one block, V is cyclic for multiplication by t and has the form Ω[t]/(t^l), l≤6; hence dim F(V)=ceil(l/3)≤2. If two blocks are in two local factors of V, each factor is t-cyclic by the same reasoning. If both blocks are in one local factor, the radical J_V has dimension at most dim V−1. In all cases below dim V≤7; coisotropy applied to J_V gives rank F(J_V)≤2, since its radical for a generic form contains a nonzero annihilator. Thus dim F(J_V)²≤1, and the rank-two Eggert theorem gives dim F(J_V)≤floor((dim V−1)/3).

For q≤4 each of the two blocks of V has length at most three, and dim V≤5: two blocks of length three would require U_e blocks of sizes 5 and 4 or 5 and 5, inconsistent with q≤4. The split local case gives dim F(V)≤2, and the one-local case gives the same. For q=5 or 6, im U_e²⊂S, so dim V≤5; only split blocks (4,1) can yield rank F(V)>2. This would require U_e blocks (5,3) or (6,2), hence rank U_e≥6, while dim tF(V)=1, contrary to the rank restriction above.

For q=7, im U_e³⊂S, and the size-seven block already contributes four. All other blocks have size at most three, and the rank-difference restriction gives dim V≤7. Both local possibilities give dim F(V)≤3 (in the split case use the sum of the two ceiling lengths). If another U_e block has length three, rank U_e≥8, impossible since rank U_e−4≤dim tF(V)≤3. If there is a length-two block but no other length-three block, rank U_e≥7; either V has one block, or its two lengths are (5,1), obtained by lengthening a length-two U_e block. In the latter case dim tF(V)≤2 (split case directly; one-local case dim V=6 gives dim F(V)≤2), again impossible. Otherwise V has one block. This proves rank H(R,R)≤2 in all cases, excluding zero regular kernel.

## 7. The one-dimensional kernel: binary structural reduction

We reduce the last case to a binary cubic kernel and then exclude it by differentiating an original fourth-power identity.

Return to the generic point e. Now dim X=h+5, dim S=5, dim T=1, dim C_e=dim rad G_e=2. The three independent D rows fill the row space G_e(S,X), so S=D+C_e. For j spanning J=I^perp, let f_j(x,y)=G(j,β(x,y)). All D are products of positive degree at least three, so f_j(D,X)=0 because the multipliers kill J. Differentiating and polarizing G_e on C_e gives

    G(β(e,u),β(w,v))+G(β(e,v),β(w,u))=0

for u,v∈C_e. Choose u with β(e,u)=j and then first take v=u. This shows f_j(C_e,X)=0 and therefore f_j(S,X)=0.

Choose a primitive homogeneous polynomial kernel vector t(e) spanning T over Ω(e). It has degree at most four, since the rank-four matrix β(e,−)|S is linear in e and its kernel vector is given by four-row minors followed by division by the gcd. Its rank-one product matrix factors as

    β(t(e),x)=j(e) ℓ(e,x),

where the polynomial vector j and polynomial linear functional in x, ℓ, are primitive and homogeneous in e. This factorization over the polynomial ring follows by primitive column extraction and the gcd condition; β has zero common radical, so the entries of β(t(e),−) have gcd one. The flatness identity gives f_{j(e)}=a(e) ℓ(e,−)⊗ℓ(e,−). The map j↦f_j is an injective constant linear map since β products span Y. Both polynomial factors are primitive, forcing a to be a nonzero scalar. Hence deg j=2 deg ℓ and deg t=3 deg ℓ. The equality ℓ(e,e)=0 forces deg ℓ≥1; deg t≤4 implies deg ℓ=1. In particular ℓ is a nonzero alternating bilinear form.

If its rank is b, then the span of t(e) has dimension binom(b+2,3): the constant linear injection j↦f_j identifies the coefficient span of j(e) with the full symmetric square of the b independent linear forms occurring in ℓ. Under the injective map t↦β(t,−), the coefficients of j(e)⊗ℓ(e,−) consequently span the full degree-three monomials in those b forms (each monomial occurs as a product of one linear and one quadratic coefficient). Since t(e)∈S, b is even and binom(b+2,3)≤5, so b=2. Write

    ℓ(e,x)=p(e)q(x)−q(e)p(x),

with independent linear p,q on X. Let T0 be the four-dimensional span of t(e), W the three-dimensional span of j(e), and X0=ker p∩ker q. Then:

* S⊂X0, since f_j(S,X)=0.
* β(T0,X)⊂W and β(T0,X0)=0. Each T(e) is invariant under U_a and one-dimensional, so U_a kills T0. Each J(e) is invariant under M_a and one-dimensional, so M_a kills W.
* W is totally isotropic: β(T0,X)⊂W and f_{j(e)}(T0,X)=0 since T0⊂S. As β(T0,X) spans W, this gives G(W,W)=0.
* X²⊂X0 because f_{j(e)}(U_a x,y)=0, hence ℓ(e,U_a x)=0 identically.
* H(t(e),x³)=a ℓ(e,x)^3. Consequently rank H(T0,R)=2 and H(T0,F(X0))=0.
* Differentiating β(e,t(e))=0 yields β(e,∂_w t(e))=−j(e)ℓ(e,w). The derivatives lie in T0 and a nonzero image spans J(e), so C_e⊂T0.

Thus the residual consists of a universal binary cubic kernel and one remaining dimension of S. Moreover rank H(D,R)=3, and H(D,F(X0)) has rank one: the full rank is at least three while T0 contributes at most two and S/T0 has dimension one.

### Residual quotient

For generic e the map B_e:X0→W^perp is surjective (dimensions h+2, kernel one), and B_e(T0)=W (the binary cubic coefficients contract onto all three binary quadratic coefficients). It induces an isomorphism

    b: Q=X0/T0 → Y0=W^perp/W,

both of dimension h−1, with nondegenerate induced metric on Y0. Let X'=X/T0. Products βbar(y,x), for y∈X', x∈Q, are well-defined in Y0 by the identities above. Use b to define L_y b(x)=βbar(y,x). These operators are self-adjoint by flatness, commute with all induced multipliers, and satisfy M_e L_y=M_y on Y0 by the multiplier identity. Set M=M_e on Y0. The original quotient X' has multiplication taking values in Q; via b its restriction to Q is the induced multiplier action.

The semilinear map C0:Q→(X')*, C0(x)(y)=H(x³,y), is well-defined because H(T0,F(X0))=0 and T0⊂S. Its kernel is S/T0 of dimension one. On X' write U=U_e, whose image lies in Q and whose restriction to Q is M via b. Then

    C0(Mx)=(U*)³ C0(x),
    rank M−1 ≤ rank U³ ≤ rank M².

Thus M has at most one Jordan block of length at least two. If q is its largest block length, U has nilpotence index at most q+1, so im M^ceil((q+1)/3) lies in the one-dimensional kernel of C0. This forces q≤3.

If M²=0, then for any d=y³, L_d=M_y² L_y=M² L_y³=0 (use the multiplier identity with one argument in Q). For x∈X0 we obtain H(d,x³)=G(β(d,x),β(x,x))=0 by reduction to Y0, contradicting H(D,F(X0))≠0. Hence M has exactly one length-three Jordan block, all others length one, and S/T0=im M² under b.

### Final contradiction

This last configuration is impossible, by comparing the nilpotence of the quotient and the original cube pairing. The fixed space T0 is killed by every U_a, and X'=X/T0 is an algebra whose original products lie in Q. The generic U=U_e on X' therefore satisfies U⁴=0, because its restriction to Q is M with M³=0. Lifting to X, we have U_e⁴ X⊂T0 and U_e⁵ X=0. In particular e⁶=0 in X, that is, e⁶∈(A³)^perp for the original generic form. Since e³a∈A⁴⊂A³ for every a∈A,

    H(e⁹,a)=H(e⁶,e³a)=0.

This proves e⁹∈N and thus C0(e³)=0 (the image of e³ is in Q). But ker C0=S/T0 corresponds under b to im M², which is killed by M. Consequently e⁴=0 in X'.

The space T0 is fixed over Ω: it is the span of coefficients of the polynomial kernel vector t(e), not a moving line at e. Thus e⁴=0 at the rational generic point means that the polynomial x↦x⁴ in the fixed algebra X' is identically zero. Differentiate it in any direction y, using commutativity, associativity and characteristic three:

    0 = ∂_y(x⁴) = 4x³y = x³y.

Hence U_x³=0 for every x in X', in particular for the generic e. This contradicts the preceding rank inequality rank M−1≤rank U³, since the single length-three block gives rank M=2.

All excess-five cases are now excluded. Combining dim Y≥h+6 with the exact dimension identity in §2 proves the theorem. No assumption on s or F(R) was needed in this final contradiction; the optional ground-field refinement in §5 is not used. For s=3 this closes the m≥3 regime. Independent review, scoped priority, and the low-pairing-rank regimes remain outstanding; no verified original-problem count increment is claimed.
