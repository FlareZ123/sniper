# Proper-ideal extension rigidity at square-zero Frobenius slack one

Agent 21, 2026-12-02. Analytic partial theorem; independent review and external priority pending. The ambient ninth-power application overlaps Agent 12's concurrent Section 8, but the equal-kernel hypothesis yields a substantially shorter argument and the stronger mixed-product conclusion A K²=0. No new original-problem count.

## 1. Theorem

Let k be a perfect field of characteristic three. Let S be a proper ideal of a finite-dimensional commutative associative nilpotent k-algebra A. Assume that the cube kernels agree, K=ker(F:A→A)=ker(F:S→S), and that D=F(S) has D²=0. Write r_S=dim D, r=dim F(A), c=dim(A/S)=r−r_S>0. Then:

1. dim S≥3r_S+1.
2. If dim S=3r_S+1, the actual ground-field mixed product A K² vanishes. Moreover F(AS)⊂Ann S; if A³⊂S then F(AS)⊂Ann A.
3. With the shared generic scalar functional and notation below, in slack one the nonnegative corrections (ν,σ,τ) are either (1,0,0) or (0,0,1). In the latter case the squares of F^{-1}(Ann S) are not all in the common coisotropic ideal.

Consequently, for any proper square-zero ideal U of R=F(A), c=codim_R U, apply the theorem to S=F^{-1}(U). Then
    dim A ≥ 3r−2c+1;
    A K²≠0 implies dim A ≥ 3r−2c+2.
If R^ell=0 then A^(2ell+1)≠0 is sufficient for the second bound. For c=1, A²⊂S, so A⁹≠0 is already sufficient, at arbitrary R² dimension. In particular any characteristic-three counterexample with a square-zero hyperplane ideal of R must have d=3r−1 and A⁹=0. For dim R²=2, R³≠0 and (ker(F|R))²=0 the full Eggert bound follows (independently of Agent 12's more general ambient ninth-power theorem).

The equal-kernel assumption is essential to this proof; no general ambient statement without it is claimed. The stronger bound for a square-zero subspace when F(R)=0 in Agent 12's work is not superseded.

## 2. Shared generic functional and orthogonal complements

Choose a k-basis of S extended to A, with independent parameters t_i. Put E equal to a separable closure of k(t_i) and λ(e_i)=t_i. The t_i remain independent over E³: they are independent over k(t_i)^3 by exponent residues, and separable algebraic extensions of the cube subfield are linearly disjoint from the purely inseparable original field extension. Consequently, for x over E and any fixed ground element b, λ(b x³)=0 implies b x³=0. This detector is not asserted over an algebraic closure Ω of E.

Use H_B(u,v)=λ(uv), N_B=rad H_B, n_B=dim N_B, P_B=K_B^perp for B=A,S. We recall the coisotropy proof. The radical and every orthogonal complement of an ideal are ideals by associativity. A maximal-dimensional totally isotropic ideal I contains N_B; J=I^perp has nondegenerate induced pairing on J/I. If the nilpotent action of B on J/I were nonzero, its last nonzero iterated image B^j(J/I), j≥1, would be totally isotropic by moving j multipliers across the pairing. Its preimage would enlarge I, contradiction. Thus BJ⊂I. For x∈J, λ(x³)=H_B(x,x²)=0, hence x³=0 by the detector. So P_B⊂I⊂J⊂K_B. Orthogonal dimensions now give
    dim P_B = r_B+n_B,
    rank(H_B|K_B)=dim B−2r_B−n_B.

The crucial new observation is that with K_A=K_S=K,
    P_S = P_A ∩ S = P_A,
because P_A⊂K⊂S. Write the common ideal as P. Comparing its dimension in A and S gives
    n_S = n_A+c.                                      (1)
Also V=K_E/P is the same nondegenerate symmetric space for both algebras. All ambient multipliers b∈A preserve K and P (since they preserve K and are selfadjoint for H_A); they induce commuting nilpotent selfadjoint operators M_b on V.

## 3. Square-zero slack and the obstruction to an extension

Since D²=0, S²⊂K. Let a=dim(D∩Ann S), h=r_S−a, n=n_S, ρ=dim V, L=(S_E²+P)/P, g=dim L. Choose a ground root complement W of D∩Ann S in S: the cubes of a basis of W span a complement, dim W=h. The square map w↦[w²] into L has no nonzero zero over E. Indeed w²∈P and wS⊂K imply H_S(w³,S)=0, so w³∈Ann S by the generic detector applied to each fixed ground multiplier. The chosen cube directions then give w=0.

The prime-to-three homogeneous zero lemma (Agent 12, coisotropic manuscript §3) implies h≤g: fewer homogeneous quadratics than variables over E have a nonzero common E-point. Recall its proof: restrict to a projective m-plane for m equations and deform them to coordinate squares over a DVR. The generic complete intersection has degree 2^m; a closed point of degree prime to three specializes, after extending the valuation, to an E-point because the residue field is purely inseparable over the separably closed E and its degree divides the extension degree. Thus a nonzero common zero exists. We also have g≤ρ and n≥a. The dimension identity gives
    dim S−3r_S = ν+σ+τ,
    ν=n−a, σ=ρ−g, τ=g−h,                           (2)
all nonnegative integers.

Suppose ν=0. Then N_S=Ann S_E=(D∩Ann S)_E, by inclusion and dimensions. In particular Ann S⊂D. Put S0=F^{-1}(Ann S), a ground subspace of S. Over Ω the implication x²∈P ⇒ x³∈Ann S still holds, now directly from H_S(x³,S)=0 and the fixed ground radical; no imperfect-field detector is used there.

**Extension obstruction:** if ν=0, S0_E² cannot be contained in P. For otherwise take any ground z∈Ann S, choose ground x∈S with x³=z, so x²∈P. For b∈A such that b³z=0, (bx)³=0, hence bx∈K. With the shared functional,
    λ(bz)=H_A(bx,x²)=0.
The ground product bz is therefore zero. On the ground ideal Ann S (invariant under A because S is an ideal), multiplication by b is nilpotent. Its kernel of the third power is contained in its ordinary kernel, so this operator is zero: a nilpotent operator with a nontrivial Jordan chain has a vector killed by its square but not by itself. Thus A annihilates Ann S. Now N_S=Ann S_E⊂Ann A_E⊂N_A, contradicting (1).

If ν=0 and g=h then the inclusion just excluded is forced. Indeed, if x∈(S0)_Ω has x²∉P, the space W_Ω+Ωx has dimension h+1 and its square map into L has no nonzero zero: such a zero has cube in Ann S, forcing its W-coordinate to vanish, after which x²∉P excludes it. The ordinary projective dimension theorem over Ω contradicts h+1 variables and h homogeneous quadratics. By polarization S0_E²⊂P follows. Hence for a proper extension ν=0 implies τ≥1. Equation (2) excludes slack zero, and excludes the isolated σ=1 case at slack one.

## 4. Flat square maps eliminate all ambient action

We give the flat-form argument explicitly to avoid any geometric square-freeness assumption in the ν=1 case. Let X and V have equal dimension over an infinite field of characteristic not two, V nondegenerate symmetric, and β:X×X→V symmetric bilinear, satisfying H(β(u,v),β(w,z))=H(β(u,w),β(v,z)). Assume its products span V and β(x,x)=0 implies x=0 over that field. Choose e maximizing rank of β(e,−); denote its kernel T and image I. The coefficient of the linear perturbation in each rank-plus-one minor of β(e+t w,−) gives β(T,X)⊂I. Flatness gives β(T,X)⊂I^perp. Hence H(β(t,t),β(u,v))=H(β(t,u),β(t,v))=0 for t∈T. Spanning and nondegeneracy imply β(t,t)=0 and t=0. Thus β(e,−) is invertible.

Normalize a product u*v=β(e,−)^(-1)β(u,v), with metric G pulled back by this isomorphism. It is commutative unital (unit e), has invariant G by flatness, and is associative since G((u*v)*w,z)=H(β(u,v),β(w,z)) is fully symmetric. Square-zero-freeness makes the resulting algebra reduced: a nonzero nilpotent has a nonzero square-zero power.

In our application β(u,v)=[uv] for elements of S. For every b∈A the transferred multiplier M_b has twisted metric G_b(u*v,w)=λ(b u v e w), fully symmetric. Invariance of G_b and G implies the transfer commutes with every multiplication of *, hence is multiplication by its value at the unit. It is nilpotent, so reducedness makes it zero. Thus every ambient M_b vanishes. This includes the zero-dimensional case automatically.

Now if dim S=3r_S+1, (2) and the extension obstruction leave exactly:

* ν=1, σ=τ=0: g=ρ=h, and β on W_E is square-zero-free over E by §3. Its products span V (otherwise fewer than h quadratic coordinates, impossible by the prime-to-three lemma). Apply the flat argument over E.
* τ=1, ν=σ=0: g=ρ=h+1. The extension obstruction supplies x∈S0 with x²∉P over Ω. The square map on X=W_Ω+Ωx is square-zero-free over Ω by §3, and its products span V by the projective dimension theorem. Apply the flat argument over Ω.

In either case A_E K_E⊂P. Therefore λ(A K²)=0 for ground products by P⊥K, and generic independence on fixed ground elements implies A K²=0.

For b∈A,s∈S ground, (bs)²=b²s²∈A_E K_E⊂P. For any t∈S, bst∈K since F(bs),F(t) belong to D and D²=0. Thus λ(t(bs)³)=0, and fixed ground independence gives (bs)³∈Ann S. Cubes span F(AS), yielding the first extra conclusion. If A³⊂S, then for any a∈A, (a bs)³=a³(bs)³=0; λ(a(bs)³)=0 by P⊥K again. Hence F(AS)⊂Ann A.

## 5. Consequences and comparison

For U proper square-zero ideal of R, S=F^{-1}(U) is an ideal containing K and has codimension c. Formula (2) and the extension obstruction give dim A−c≥3(r−c)+1. If A K²≠0, slack one is excluded, improving the constant by one. If R^ell=0, A^ell⊂K, so A^(2ell+1)⊂AK². If c=1, nilpotence of A/S forces A²⊂S, hence A⁴⊂S²⊂K and A⁹⊂AK². This last assertion concerns all mixed ninth products, not just individual ninth powers.

For dim R²=2, R³≠0, the nilpotence filtration gives dim R³=1, R⁴=0. Choose R²=ku+kz, R³=kz. Write vu=ell(v)z, vz=0 and vw=B(v,w)u+C(v,w)z. Associativity gives B(v,w)ell(t)=B(w,t)ell(v), so B=α ell⊗ell with α≠0. Thus v³=α ell(v)^3 z; D=ker(F|R)=ker ell is a hyperplane ideal. If D²=0, choose b with b³ outside D; b⁹≠0. Taking S=F^{-1}(D), the theorem with c=1 and A⁹≠0 gives d≥3r.

The ambient ninth-power conclusion in this last case has independently been obtained by Agent 12, [saturation manuscript §8](characteristic-three-isotropic-saturation-agent12.md), without the equal-kernel hypothesis but via a longer flat-product classification. Our new equal-kernel conclusions are exclusion of square-zero equality in any proper extension, exclusion of the isolated σ=1 slack case, triviality of the entire ambient action on K/P in slack one, and actual AK²=0 (plus F(AS) annihilator control). The proof uses the coisotropic method in [Agent 12's predecessor](characteristic-three-coisotropic-kernel-agent12.md) and its flat regularity lemma. It is analytic; no Lean verification or exhaustive external priority assessment claimed. Bergman's survey, *Thoughts on Eggert's Conjecture*, Contemp. Math. 609 (2014), DOI 10.1090/conm/609/12101, states the original general problem. Targeted external search found the classical survey and known special cases, not a matching proper-ideal rigidity theorem; this is not novelty clearance.

Remaining characteristic-three frontiers include R³=0 with dim R²≥2 and no square-zero hyperplane, and dim R²=2, R³≠0 with (ker(F|R))² nonzero. The equal-kernel identity (1) suggests analogous slack analyses for rank-one-square ideals.
