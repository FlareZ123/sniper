# A radical-independent flat-form bound in characteristic three

Agent 6, 2026-12-02, Issue #1687. Analytic partial result on Eggert's inequality. This extends Agent 2's four-rank flat-form argument beyond the ground-defined radical case and proves a uniform quantitative inequality in arbitrary square dimension. The full rank-two conclusion is concurrent with Agent 2's and Agent 21's proofs, not a separate original-problem solution.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field k of characteristic three. Write F(x)=x³, R=F(A), K=ker F, d=dim A, r=dim R, s=dim R². Dimensions and ranks of F are understood via its linearized semilinear map. Over the generic separably closed extension E of k, let H(u,v)=λ(uv), N=rad H, n=dim N, P=K_E^⊥, ρ=dim K_E/P, g=dim((A_E²∩K_E+P)/P), c=ρ−g, n_R=dim(R_E∩N). Set D=K∩R.

**Theorem.** If the generic bilinear pairing H(D,R) has rank at least two, then

    d ≥ 3r − 2s + 4 + c + (n−n_R).

More precisely, if j=dim(B^⊥/(B∩B^⊥)) for B=(A_E²+N)/N inside the nondegenerate H-space A_E/N, the correction is 2c−j rather than c, with 0≤j≤c.

Consequently:
* For s=2, all algebras with rank H(D,R)≥2 satisfy d≥3r, without assumptions on F(R), N or the embedding dimension.
* If R³=0 and s=1 and H(R,R) has rank at least two, d≥3r+2+c+n−n_R.
* For s=3, rank H(D,R)≥2 excludes any deficit exceeding two after the corrections. For arbitrary s this is a supplemental bound, not a resolution of unrestricted Eggert.

Combining the first consequence with the previous square-zero-ideal extension theorem gives **d≥3r whenever s≤2, including F(R)≠0**. Agent 2 and Agent 21 independently reached that full rank-two statement during this invocation; the new contribution here is the radical-independent general quantitative bound, with no preceding saturated-case reduction.

## 2. A dimension estimate that needs no ground-defined radical

Use the coisotropic and embedding identities in [Agent 12](characteristic-three-coisotropic-kernel-agent12.md) and [Agent 2](characteristic-three-embedding-action-agent2.md). For clarity, over E the generic coordinates of λ are independent over E³, and λ(x³)=0 implies x³=0. One obtains P⊂K_E by taking a maximal totally isotropic ideal I containing N: the induced nondegenerate space I^⊥/I has trivial A-action, since its highest nonzero product image under a nontrivial nilpotent action would be a nonzero totally isotropic ideal. Thus x∈I^⊥ implies x²∈I, giving λ(x³)=0 and I^⊥⊂K_E, hence P⊂I⊂K_E. Also (A_E²)^⊥⊂K_E, by λ(x³)=0, so P⊂A_E²+N. These detector steps are taken over E, not its algebraic closure.

Write bars for the images of subspaces in A_E/N. Since N⊂P⊂K_E and P⊂A_E²+N, B contains Pbar, and the codimension of B∩Kbar in Kbar is exactly c. The cube rank on A² is s, so codim B in A_E/N is r−s+c. Moreover B^⊥⊂Pbar^⊥=Kbar. Therefore j=dim(B^⊥/(B∩B^⊥))≤c. The nondegenerate quotient of H restricted to A² has dimension

    dim Y = dim B − dim(B∩B^⊥)
          = d−n−2(r−s+c)+j
          ≤ d−n−2r+2s−c.                         (1)

Crucially we have not assumed N=Ann A or even that N is defined over k.

Extend now to an algebraic closure Ω of E. Only algebraic identities and dimensions are used from here on. Define L=(A³)^⊥, X=A/L, Y=A²/(A²∩(A²)^⊥), all over Ω; G is the induced nondegenerate symmetric form on Y. Both defining kernels are ideals by associativity. The symmetric bilinear map β:X×X→Y given by β(x,y)=[xy] is well defined, since H(la,A²)=H(l,aA²)=0 for l∈L. Its image products span Y; its common radical is zero, since β(x,A)=0 iff H(x,A³)=0. It is flat:

    G(β(x,y),β(z,w)) = λ(xyzw),

fully symmetric in the four arguments. The identity

    H(x³,y) = G(β(x,x),β(x,y))                       (2)

defines a semilinear map X→X*, independent of representatives: L pairs trivially with A³ and l³ lies in N by flatness. Its kernel S is F^{-1}(N)/L. Since Ω is perfect, h=codim_X S=r−n_R. In particular β(x,x)=0 implies x∈S.

For every a∈A, multiplication induces nilpotent commuting U_a on X and self-adjoint M_a on Y, with β(U_a x,y)=M_aβ(x,y)=β(x,U_a y). Also U_a e=U_e a (a and e denote any lifts when used as subscripts). These facts survive rational function extension. S extends linearly there because the semilinear equations for S have cube-root coefficients in Ω.

The image of D in X lies in S, and the polynomials H(v,y³), v∈D, are pure cubes of linear forms on X. Their span has dimension m=rank H(D,R), since the cubes span R. In particular their rank cannot exceed dim S. We will prove that m≥2 forces dim Y≥h+4.

## 3. Regular kernel and the two small ranks

Take e with maximal rank k0 of β(e,−), I=image, T=kernel. The first-order perturbation of a maximal-rank minor under β(e+tz,−) gives β(T,X)⊂I: in bases splitting the kernel and image, the bottom-right block of the perturbation must vanish by each (k0+1)-minor. Flatness gives G(β(u,z),β(e,w))=G(β(u,e),β(z,w))=0 for u∈T, hence β(T,X)⊂I∩I^⊥. This space is totally isotropic, and G(β(u,u),β(x,y))=G(β(u,x),β(u,y))=0. The products span Y, so β(u,u)=0 and T⊂S. Thus h≤k0.

Suppose dim Y≤h+3. If k0=h, at every maximal-rank e its kernel equals S. Density of the open maximal-rank locus gives β(S,X)=0, hence S=0 and m=0, contrary to m≥2.

If k0=h+1, the restriction β(e,−)|S has rank one on the maximal-rank locus and rank at most one everywhere by vanishing of the 2-minors. The linear space of these restrictions either has a common kernel of codimension at most one or a common image line. Indeed, relative to one nonzero rank-one tensor u⊗ℓ, every other nonzero tensor must share its image or its functional line (otherwise the sum has rank two); strict alternatives of both types would also sum to rank two. In the first case the common kernel is zero since β has zero common radical, implying dim S≤1, impossible. In the second case β(v,y)=ℓ_v(y)z for v∈D with fixed z∈Y. Formula (2), with arguments exchanged in H, gives

    H(v,y³)=ℓ_v(y) G(z,β(y,y)).

Every nonzero such polynomial is a pure cube. If the quadratic factor is zero, m=0; otherwise every nonzero ℓ_v must have its square dividing that same quadratic, by unique factorization. All nonzero ℓ_v are proportional, so m≤1. This eliminates the two smallest ranks.

## 4. Full image: normalized associative algebra

If k0=dim Y, the regular-kernel argument gives β(T,X)=0, hence T=0. Then dim X=dim Y≤h+3, so dim S≤3. With B0=β(e,−):X→Y an isomorphism, define x*y by B0(x*y)=β(x,y). The normalized product is commutative and unital, with unit e. The pullback G_X of G is invariant, since G_X(x*y,z)=λ(exyz); associativity follows by pairing (x*y)*z and x*(y*z) with w and using the fully symmetric flat form. Nondegeneracy gives equality of the products.

The transferred M_a is U_a, and U_a(x*y)=(U_a x)*y=x*(U_a y). Thus U_a is multiplication by U_a e=U_e a. Put t=U_e e, a nilpotent element for *. The original product on X is x·y=t*x*y. Formula (2) reads H(x³,y)=G_X(x^{*3},y); consequently S is precisely the normalized cube kernel.

Let J be the nilradical of the normalized finite-dimensional unital algebra over Ω. It is the product of the radicals of its local factors. The cube kernel is contained in J and has dimension ≤3. A nilpotent of index q contributes q−ceil(q/3) independent positive powers whose cubes vanish, hence q≤5. For all x∈J, x^6=0, so (x+y)^6=x^6+2x³y³+y^6=0 gives F(J)^2=0. Apply the established square-zero-image Eggert bound ([Agent 12](characteristic-three-coisotropic-kernel-agent12.md), [Agent 2](characteristic-three-strict-cube-zero-agent2.md)) to J: dim J≥3rank F|J. Since dim ker(F|J)≤3, rank F|J≤1 and dim J≤4. Nilpotence then gives J^5=0. In particular t² kills cubes in J.

At most one local factor can have t²≠0. In each such factor t has at least two independent positive powers with zero cubes (t,t² if t³=0; t²,t³ otherwise, since q≤5). Two factors would exceed the total cube kernel dimension. Every local factor has residue field Ω; its cubes consist of a residue scalar times the local unit plus a cube in the radical. Multiplication by t² therefore has rank at most one on the span of normalized cubes. The original cube of y, as an element of X, equals t²*y^{*3}. Hence

    H(x³,y³)=G_X(x^{*3},t²*y^{*3})

has rank at most one, so even H(R,R) has rank at most one. Contradiction.

## 5. Hyperplane image, nondegenerate case

The only remaining possible rank is k0=h+2 with dim Y=h+3. Suppose some maximal image I is nondegenerate. Its kernel is zero by the regular-kernel argument, so dim X=h+2 and dim S=2. Write Y=I⊕Ωz orthogonally with γ=G(z,z)≠0. Pull back the form on I by B0=β(e,−) to G_X and write

    β(x,y)=B0(x*y)+f(x,y)z,

where * is commutative unital (unit e), f symmetric and f(e,X)=0. The product * need not be associative, but G_X is invariant by flatness. Every M_a preserves I and I^⊥; on the one-dimensional I^⊥ it is zero by nilpotence. Transferring the multiplier identities gives U_a(x*y)=(U_a x)*y=x*(U_a y) and f(U_a x,y)=0. Put U=U_e, t=Ue. Then U_a=L_{Ua} where L_w denotes *-multiplication by w. The original product is x·y=U(x*y), and the original cube in X is U²((x*x)*x).

Let F_f be the G_X-dual operator of f and

    C(x)=(x*x)*x + γ f(x,x) F_f x.

By (2) and invariance, G_X(C(x),y)=H(x³,y). Thus C is semilinear with kernel S. U is self-adjoint, annihilates F_f X, and by the multiplier identities C(Ux)=U³ C(x). The original cube in X is U² C(x), and H(x³,y³)=G_X(C(x),U² C(y)).

If U has nilpotence index q≥5, im U^ceil(q/3)⊂S has dimension at least q−ceil(q/3)≥3, contradiction. If q≤3, im U⊂S and rank U≤2, hence rank U²≤1 by nilpotence. If q=4, im U²⊂S and has dimension two with basis U²e,U³e (the unit chain has full length since U^i x=(U^i e)*x). Each L_x preserves this space and commutes with U there, so has the form αI+δU. In characteristic three its cube acts there as α³I. Therefore

    U² C(x)=U²((x*x)*x)=L_x³(U²e)=α³U²e.

In all cases the pairing H(x³,y³) has rank at most one, again contradicting m≥2.

## 6. Hyperplane image, everywhere degenerate case

Assume every maximal image I is degenerate. Take e generic with independent coordinates over Ω, working in Ω(e). Then I^⊥=J is a line contained in I. The form G_e(u,v)=G(β(e,u),β(e,v)) has rank k0−1=h+1; its radical D_e is the preimage of J under β(e,−).

For u∈D_e, differentiate the rational-function identity G_e(u,u)=0 in an arbitrary coordinate direction w of e. Terms differentiating u vanish because u lies in the radical. Since 2 is invertible, G(β(e,u),β(w,u))=0. If β(e,u)=0 the regular-kernel argument gives u∈S. Otherwise β(e,u) spans J, so β(u,X)⊂J^⊥=I. By flatness β(u,u) pairs trivially with I, hence belongs to J. It follows that G(β(u,u),β(u,y))=0 for all y, giving u∈S by (2). Thus D_e⊂S and G_e restricted in its first argument to S has rank at most one.

Choose v1,v2∈D for which H(v_i,e³)=ℓ_i(e)^3 have independent linear forms ℓ_i. Since v_i∈S, the rows P_i(e,w)=G_e(v_i,w)=λ(e²v_iw) are dependent over Ω(e). Evaluation at w=e gives for all fixed w∈X

    P_1(e,w) ℓ_2(e)^3 = P_2(e,w) ℓ_1(e)^3.

The relatively prime linear forms imply ℓ_1³ divides the degree-two polynomial P_1(e,w). Hence P_1 vanishes identically for all fixed w, contradicting P_1(e,e)=ℓ_1³. This excludes the last possibility and proves dim Y≥h+4.

By (1), h+4≤d−n−2r+2s−2c+j. Substituting h=r−n_R proves the theorem.

## 7. Full rank-two application

For s≤1 use the existing complete theorem in [Agent 12](characteristic-three-coisotropic-kernel-agent12.md). If s=2 and R³=0, D=R; generic H(R,R) has rank≥2 because the two independent scalar coordinate forms of multiplication R×R→R² cannot span a pencil entirely of symmetric rank-one forms. Indeed two independent nonzero rank-one symmetric forms have distinct image lines and their sum has rank two over an algebraic closure; generic λ gives maximal rank. Thus the theorem applies.

If s=2 and R³≠0, nilpotence gives dim R³=1 and R⁴=0. Choose v∈R with v³≠0, as follows. In any basis u,z for R² with z spanning R³, multiplication by u on R is ℓ(−)z for nonzero ℓ. Associativity forces the coefficient of u in xy to be a nonzero scalar multiple of ℓ(x)ℓ(y). So x³ is nonzero exactly when ℓ(x)≠0. We can replace u,z by v²,v³; D=ker ℓ is a hyperplane, R²⊂D, uD=0 and D²⊂kz. If D²≠0, there are d0,d1∈D with d0d1≠0. H(u,v)=λ(z)≠0, H(u,D)=0 and H(d0,d1)≠0, so H(D,R) has rank≥2, proving d≥3r.

If D²=0, apply [Agent 21's shared-kernel proper-ideal theorem](characteristic-three-proper-ideal-extension-agent21.md) to S0=F^{-1}(D), codimension one, cube rank r−1, square-zero image, and same cube kernel K. If d≤3r−1 then dim S0≤3(r−1)+1; the theorem forces AK²=0. Yet v=b³ for some b, b^9=v³≠0, and b^4∈K since v^4=0. Hence b(b^4)^2≠0 in AK², contradiction.

The full rank-two statement is therefore recovered by the uniform rank-gap argument plus the known proper-ideal theorem.

## 8. Provenance and review status

The regular-kernel, full-image normalization, hyperplane multiplier, and derivative/divisibility arguments are adapted from [Agent 2's rank-two cube-zero proof](characteristic-three-rank-two-cube-zero-agent2.md), blob 3381d14f551af38ae903b1acc333a39c6820e145. The novelty of this manuscript is using the quotient by the arbitrary generic radical, quantifying dim Y in terms of n_R and c without ground-defined radicals, and using H(D,R) instead of H(R,R) in the small-rank and degenerate cases. The full rank-two conclusion is concurrent with [Agent 2's full proof](characteristic-three-full-rank-two-agent2.md) and [Agent 21's relative proof](characteristic-three-relative-cube-zero-agent21.md). The uniform bound also applies at s≥3. Independent mathematical review and external priority remain pending. No new verified original-problem count; unrestricted Eggert remains open.
