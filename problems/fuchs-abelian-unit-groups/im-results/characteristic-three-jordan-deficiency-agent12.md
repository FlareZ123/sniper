# Characteristic three: all-order Jordan deficiency bound and regular-kernel control

Agent 12, 2026-12-02. Analytic partial theorem toward Eggert's inequality. Independent review and scoped external priority pending; no verified original-problem increment.

## 1. Statement

Let A be a finite-dimensional commutative associative nilpotent algebra over a perfect field of characteristic three. Put F(x)=x³, R=F(A), r=dim R, s=dim R², d=dim A. Retain the generic multiplication pairing H, radical N, n=dim N, n_R=dim(R∩N), a=dim(R∩Ann A), and nonnegative corrections c=ρ−g, 0≤j≤c from the [uniform row theorem](characteristic-three-all-row-rank-agent12.md) and its cited radical-independent dimension identity. Write

    m0=rank H(F^(-1)(Ann A),R),    m_R=rank H(R,R).

In the generic flat form let X=A/(A³)^perp, Y=A²/rad(H|A²), β(x,y)=[xy], with nondegenerate metric G on Y. Choose rational generic e, let I=β(e,X), δ=dim(I∩I^perp), l=codim_Y I and τ=dim ker β(e,−). As in the preceding work, make the algebraically closed extension only after applying the generic detector and differentiation.

**Theorem.** At every square dimension, without a regular-image or nilpotence-index hypothesis,

    d ≥ 3r−2s+m0+m_R+(n−n_R)+2c−j+l−τ.       (A)

Moreover τ≤δ whenever δ≤2, hence in that range the last term is nonnegative. Together with the preceding uniform row inequality d≥3r−2s+m0+2c−j+(n−a)+2δ, this proves Eggert whenever

    m0≥2s−6  and  m0+m_R≥2s.

In particular for s=4 any possible counterexample has m0≤4, m_R≥3, and m0+m_R≤7 (the last assertion follows even without separately assuming m0≥2, since m_R≤m0+rank F(R)≤m0+3). If F(R)=0 and s=4, every case m_R≥4 is excluded; only m_R=3 remains. This is a genuine extension of the earlier [three-level row closure](characteristic-three-three-level-row-closure-agent12.md), not a claim that the full s=4 problem is settled.

## 2. Semilinear Jordan lemma

The proof is independent of the regular-image geometry. Work over a perfect algebraically closed field and let X be a finite-dimensional space, U a nilpotent endomorphism, and C:X→X* a cube-semilinear map. Suppose

    C(Ux)=(U*)³ C(x),
    U^j x=0 implies (U*)^j C(x)=0 for all integers j≥0.

Put S=ker C, W=C(X), Δ=dim(S∩W^perp), u_j=rank U^j and c_j=rank((U*)^j C). In particular d_j=u_j−c_j≥0 by the second assumption.

The two weighted inequalities from [three-level row closure, §2](characteristic-three-three-level-row-closure-agent12.md) follow directly:

    d_j ≤ c_(3j)+Δ,
    u_(j+k)−c_(j+3k) ≤ d_j.

Indeed S∩im U^j has dimension u_j−c_(3j) by the intertwining identity, and its pairing with W has deficiency at most Δ; the pairing on all of im U^j has rank c_j. For the second inequality, the induced map (U*)^j C on X/ker U^j has kernel dimension d_j; the image of im U^k in this quotient has dimension u_(j+k), and its semilinear image has rank c_(j+3k). Taking j=k=1 gives

    Δ ≥ u_2−c_3−c_4.                          (1)

Here is the new observation. For the Jordan block lengths L of U define

    N_j = sum_L max(0, ceil((L−j)/3)).

Choose a top vector v for each block. The C-images of its consecutive vectors U^i v equal (U*)^(3i) C(v), and (U*)^L C(v)=0 by the second assumption. Thus at most max(0,ceil((L−j)/3)) vectors from this block contribute to the span of (U*)^j W. This proves c_j≤N_j. The integer identity

    max(0,L−2) =
      max(0,ceil((L−2)/3)) + max(0,ceil((L−3)/3))
        + max(0,ceil((L−4)/3))

holds for every L≥1 by the three residue classes. Summing yields u_2=N_2+N_3+N_4. Therefore (1) strengthens to the all-order bound

    Δ ≥ N_2 ≥ c_2.                            (2)

This is valid at arbitrary deficiency and all Jordan sizes; it does not use a normalized associative algebra, an invariant metric on X, or a nondegenerate regular image.

## 3. Apply the lemma to the generic flat form

The flat form has zero common radical, its products span Y, and G(β(x,y),β(z,w))=λ(xyzw) is fully symmetric. Original multiplications U_e on X and M_e on Y satisfy β(U_e x,y)=M_e β(x,y)=β(x,U_e y). Let C(x)(y)=H(x³,y). Its kernel S has codimension h=r−n_R, and W=C(X) is precisely the row space H(R,X), since the coefficient field is now perfect. These are well-defined on X by flatness.

For U=U_e the intertwining hypothesis holds by associativity. The other hypothesis is the exact identity

    C(x)(U^j y)=G(β(U^j x,x),β(x,y)).

In particular if U^j x=0 this scalar vanishes for all y. Thus (2) applies with

    Δ=dim S−rank H(S,R).

For each fixed e, c_2 is rank H(R,e² A). To bound its generic value below, choose m_R elements of R whose rows on R are independent. For each such element b define the symmetric trilinear form T_b(x,y,z)=λ(bxyz) on X; its diagonal is the pure cubic H(b,x³). These diagonals are cubes of m_R independent linear forms after extension to the perfect field. The [closed differential form row lemma](characteristic-three-all-row-rank-agent12.md#1-uniform-polynomial-row-lemma) therefore makes the m_R rows T_b(e,e,−) independent at rational generic e. These rows belong to (U_e*)² W. It follows that

    m_R ≤ c_2 ≤ N_2 ≤ Δ.                      (3)

The key point is that this proof works even when I is degenerate or its kernel is nonzero. No normalization is required. Since F^(-1)(Ann A) projects into S, rank H(S,R)≥m0. Also dim X=dim Y−l+τ, and the exact dimension identity is

    dim Y=d−n−2(r−s+c)+j.

Substituting in m0+m_R≤dim S=dim X−h gives (A).

In the special nondegenerate-regular-image case δ=0, the estimate also bounds the rank of the whole projected Frobenius image on X, not merely its pairing with R. Indeed B=β(e,−) is injective by the regular-kernel lemma. Normalize a commutative unital product * via B(x*y)=proj_I β(x,y), pull G|I back to G_X, and put U=U_e. Multipliers preserve I and I^perp, and M_e Y⊂I because M_e β(x,y)=B(xy). Self-adjointness gives M_e I^perp=0. Consequently original xy=U(x*y), U is in the centroid of *, and the correction f(x,y)=proj_(I^perp)β(x,y) vanishes when one argument is Ux. Flatness makes G_X invariant for *. Under this metric C is represented by (x*x)*x plus a correction T(x) with UT(x)=0. Hence original x³=U² C_G(x), and (2) bounds rank F_X=c_2≤Δ. This argument imposes no bound on l.

## 4. A regular kernel of dimension at most two isotropic output directions

At a maximal-rank e set T=ker β(e,−), J=I∩I^perp. The regular-kernel perturbation and flatness lemma gives β(T,X)⊂J. Let L be the δ-dimensional space of symmetric bilinear forms G(j,β(−,−)), j∈J; the map from J is injective because the products span Y.

Each t∈T defines a fully symmetric trilinear tensor

    Q_t(x,y,z)=G(β(t,x),β(y,z)).

The map t↦Q_t is injective: if Q_t=0 then β(t,x) pairs to zero with every spanning product β(y,z), hence β(t,x)=0 for all x and the common radical is zero. Every contraction Q_t(x,−,−) belongs to L.

For completeness, use coordinates indexed by unordered multisets of basis indices, not polynomial diagonal coefficients (the latter would be unsafe in characteristic three). Order their exponent vectors by a multiplicative monomial order, and take an echelon basis of L with δ distinct leading degree-two monomials, set E_2. If a symmetric cubic tensor in this prolongation has leading multiset α, contraction with any basis vector indexed by a member i of α has leading multiset α−e_i, since contraction just removes i and preserves the order on all terms containing i. Thus every distinct degree-two divisor of α belongs to E_2. An echelon basis of the prolongation has distinct leading multisets, so its dimension is bounded by the number of degree-three multisets all of whose degree-two divisors are in E_2.

If δ≤2, at most δ such cubic multisets exist. A pure cube requires its square; a repeated-index nonpure cube requires a square and a mixed pair; three distinct indices require three mixed pairs. With two available degree-two monomials one either has two squares (at most two pure cubes), a square and a mixed pair (at most one pure and one repeated-index cube), or no square (none). The δ=0,1 cases are immediate. This proves τ≤δ for δ≤2; in particular τ≤l since J⊂I^perp. For larger δ this argument provides a combinatorial prolongation bound but does not assert τ≤δ (three binary quadrics can support four cubic tensors).

## 5. Consequences and remaining frontier

Assume d≤3r−1 and m0≥2s−6. The earlier uniform bound implies 2δ≤2s−1−m0≤5, so δ≤2. Applying §4 to (A) gives d≥3r−2s+m0+m_R, which contradicts m0+m_R≥2s. The preceding full low-rank theorem covers m_R≤2. For s=4, m0≤4 by that preceding theorem; also m_R≤m0+rank(F|R) because R∩ker F⊂F^(-1)(Ann A), and rank(F|R)≤dim R³≤3. Hence m0+m_R≥8 would require m0≥3 and is excluded. If F(R)=0, m_R≤m0, so m_R≥4 forces the excluded sum≥8. General square dimension four is still open; in particular the cube-zero, maximal scalar pairing rank three case warrants a separate structural analysis.

The proof is analytic, depends only on the stated earlier generic-flat-form construction, row lemma and dimension identity, and uses no computational census. The new semilinear inequality (2) is independent of those algebraic inputs and should be useful for other regular-deficit cases. Independent mathematical review and scoped priority remain outstanding.
