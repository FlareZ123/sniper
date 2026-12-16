# Invariant three-space top-pencil reduction: full-rank shortenings and sharp profile filters

Agent 78, 2026-12-13, issue #4353. **Author-level necessary conditions for the width-eight binary matrix-only companion**, not the literal width-six §7(c) original. No claim of full width-eight exclusion. This lane is separate from the already excluded invariant-bottom case and the a=3,b=4 near-invariant four-space census.

## 1. Statement

Use the binary model of [A46](near-invariant-flag-agent46.md) and [A44](near-invariant-singular-packing-agent44.md): G=X⊕P, dimensions 3+4, output V dimension 8, C⊂Hom(G,V) dimension 24. Evaluation on every 3-space except X is bijective, while evaluation on X has dimension 16. W=C_X is an 8-space of rank-four nonzero words, and no other nonzero C words have rank below five. The trace dual C^⊥ has exceptional top-only 8-space T⊂X⊗V* whose nonzero words have rank three; all other nonzero dual words have rank ≥4. Normalize T as y↦A_y v, y∈X*, with A_y0=I and every A_y (y≠0) nonsingular.

Assume that the normalized dual top pencil preserves a 3-space J⊂V*. Put H=J^⊥ (dimension 5), Q=V/H, identify Q*=J, and denote C_H={c∈C:im c⊂H}. Let K=W∩C_H, a=dim K; B be the projected W in Hom(P,Q); F=B^⊥ in P⊗J. Let L⊂Hom(X,H) be the actual top of C_H, and L_x its kernel of evaluation at x∈X\{0}. Write d_x=dim L_x and n2=Σ_x(2^d_x−1), the number of rank-two words of L.

We prove:
* dim C_H=6, 0≤a≤4, dim B=8−a, dim F=4+a, dim L=6−a. L has minimum nonzero rank two.
* For every x≠0 in X, the projected-top-zero shortening S_x of C_x mod H has orthogonal R_x⊂F of dimension a+d_x−1. Every nonzero word of R_x has rank **three**, and the seven R_x are pairwise disjoint off zero. There is one common linear transport from L^⊥ modulo the quotient top pencil, not seven independently chosen embeddings.
* With k=A_1(B) the following exact profile bounds hold:
      2^a(n2+2k−11) ≤ 26,
      2^a(3+n2) ≤ 72,
      3k+A_2(B)=7(2^(4−a)−1).
  In particular the maxima for (n2,k) are respectively (37,15), (24,12), (15,7), (6,2), (1,0) for a=0,1,2,3,4 (componentwise bounds, not asserted simultaneously attainable).
* In a=4 there are exactly 12 (if n2=0) or 4 (if n2=1) outside points of X whose C_H evaluation kernel has dimension two, all other outside points have kernel dimension one. In the 15 eight-point cosets p+X, the top row forms can be independent for at most 6 or 2 values of p respectively. Each of the three nonzero top words has an odd prescribed incidence lower bound with the 15 output hyperplanes K(p): at least 3 if rank three and at least 7 if rank two. These conditions can filter joint top/bottom candidates before mixed-lift search.

## 2. Dimensions and common transport

Because J is invariant under every nonsingular A_y, the subcode T_J with image in J has dimension 3; its quotient top pencil T'⊂X⊗H* has dimension 5 and minimum rank three. In the 7×8 trace pairing,

    dim C_H = 24+7·5−56+dim(C^⊥∩(G⊗J)) = 6,

since the last intersection is precisely T_J (all its words have rank≤3). This uses the rank-three dual characterization, not a common field assumption. Restricting the bottom W to H imposes for any one nonzero λ∈J four independent scalar conditions on its 8-dimensional parameter: W is a nonsingular four-pencil, hence the four transpose images of λ under independent pencil directions are independent. Thus a≤4. Evaluation of B on any nonzero p∈P surjects onto Q, because evaluation of W on p surjects onto V. For every nonzero λ∈J the row map B→P* is also surjective by the same four independent transpose images. It follows F has no rank-one words. Evaluation of C_H on X has kernel K, hence dim L=6−a. Any nonzero top of C has rank≥2 because the top restriction code (dimension 16) evaluates bijectively on each plane of X: each such plane extends to a nonexceptional 3-space. Thus n2 counts the nonzero L words vanishing at a point of X, with no double counting.

Let D0 be the preimage in C^⊥ of X⊗H* under restriction of the output functionals to H. The projection of C^⊥ to G⊗H* is C_H^⊥, and its intersection with X⊗H* is L^⊥. Its kernel is T_J. Thus dim D0=15−(6−a)+3=12+a. Bottom projection of D0 to P⊗J has kernel exactly T (top-only words of C^⊥); its image lies in B^⊥ by trace pairing and has dimension 4+a, so equals F. Consequently there is an induced isomorphism

    ell : L^⊥ / T' → F.                                      (1)

For x≠0 in X, C_x has dimension 16, and the dual of C_x in the quotient rectangle (G/<x>)⊗V* is the projection of C^⊥. Its nonzero rank-two words are exactly the projected T words and it has no rank-one words: evaluation of C_x on any plane of G/<x> except X/<x> is bijective, and on X/<x> has dimension 8. In particular the projected top dual supported in J is the projection of T_J, dimension 3; invariance ensures any parameter with its image at one nonzero retained coordinate in J lies in J.

The bottom projection R_x of (C_x mod H)^⊥ is exactly S_x^⊥. A word of this dual has a lift to C^⊥ with outside-J component supported in <x>, and conversely every such lift projects to it. Hence (1) identifies R_x with the image of the rank-one slice

    U_x = (<x>⊗H*) ∩ L^⊥.

This slice has dimension 5−rank(eval_x L)=a+d_x−1. The quotient by T' is injective on each slice because T' has minimum rank three. If two distinct slices map to the same word, their difference lies in T' and has rank≤2, hence is zero, so both slice elements were zero. This proves pairwise disjointness and the stronger coherence: when the same λ∈H* annihilates L(x) and L(y), the transports of x⊗λ and y⊗λ add to the transport of (x+y)⊗λ.

For any plane E⊂J, the two retained coordinates of the projected T_J map surjectively onto (J/E)^2: the two scalar rows λ A_u, λ A_v on J are nonzero and distinct, since A_u+A_v is invertible on J. Suppose a nonzero r∈R_x has image in E (this includes rank one or two). Choose a top lift in (C_x mod H)^⊥; subtract a top-only word from the projected T_J to make its top image lie in E. The resulting full word has rank≤2 and nonzero bottom, contradicting the rank-two characterization. Therefore R_x has minimum nonzero rank three. This proves the claimed exact full-rank shortening reduction. In particular dim R_x≤4 by evaluating a full-rank 3×4 word transposed on any fixed nonzero vector of J*.

## 3. Exact moments and capacity

For each plane E⊂J, its annihilator line e⊂Q, and F_E={r∈F:im r⊂E}, rectangular duality gives dim F_E=a+dim B_e. Since F has no rank-one words, every nonzero element of F_E has rank exactly two, with unique carrier E. Summing over the seven planes yields

    A_2(F)=7(2^a−1)+2^a A_1(B),
    A_3(F)=9·2^a+6−2^a A_1(B).

The seven R_x are disjoint and full rank three, so

    Σ_x(2^(a+d_x−1)−1) ≤ A_3(F).

Multiply by two and substitute Σ_x 2^d_x=7+n2. The result is 2^a(n2+2k−11)≤26. The row-evaluation identity follows by counting nonzero λ∈J annihilating the image of B words: kernel of each row evaluation has dimension (8−a)−4=4−a. Rank one contributes three, rank two one, rank three zero. Thus 3k+A_2(B)=7(2^(4−a)−1).

Every x outside X has a nonzero C_H word vanishing at x, simply because dim C_H=6 and dim H=5. Such a word cannot be a nonzero K word since every bottom word has kernel X. Each other nonzero C_H word has rank exactly five, kernel a plane. There are 64−2^a of them; precisely 2^a n2 have top rank two, hence their kernel meets X in a line and contains two outside points. Every remaining rank-five word has top rank three and three outside points. Double count the 120 outside points:

    120 ≤ Σ_(x outside X) (2^dim(C_H∩C_x)−1)
         = 3(64−2^a)−2^a n2.

This gives 2^a(3+n2)≤72. For a=0, dim L_x≥dim L−5=1 for all x, so n2≥7; for a≥1 use n2≥0. Combine with the row moment and n2≤2^(6−a)−1. The componentwise upper bounds in §1 follow. They give a genuine exclusion of all profiles violating either capacity, including a=4 with two or three rank-two top words.

## 4. a=4: exact hyperplane and affine-coset constraints

Assume a=4, so every K(p) for nonzero p∈P is a hyperplane of H. Let λ_p∈H* be its unique nonzero annihilator. At any outside point p+x, K contributes rank four to evaluation of C_H. Therefore the full evaluation has rank four or five, and its kernel dimension is two or one, respectively. If z counts outside points of kernel dimension two, the exact count above gives

    120+2z = 192−16(3+n2).

Since n2∈{0,1}, z=12 or 4 respectively.

Choose a linear section t↦c_t∈C_H of its top map onto the two-dimensional L. For fixed p the two row forms λ_p t_1 and λ_p t_2 for a basis of L define a linear map X→F2² of rank r_p. Evaluation at p+x has rank four precisely when both affine equations λ_p(c_ti(p)+t_i(x))=0 hold. Thus the number of exceptional points in this block is zero or 2^(3−r_p), with consistency automatic when r_p=2. At most z/2 blocks can have r_p=2; these bounds are 6 and 2, respectively. In particular if n2=1, at least 13 of the 15 p annihilate a nonzero top word under λ_p.

For each nonzero t∈L of rank r∈{2,3}, set s_t=#{p≠0:λ_p t=0} and z_t=#{p≠0:λ_p t=0, λ_p c_t(p)=0}. For p with λ_p t≠0 there are four x solving λ_p(c_t(p)+t(x))=0; for p counted by z_t there are eight; otherwise zero. Each solution determines exactly one k∈K with (c_t+k)(p+x)=0, since K(p) has dimension four and its evaluation is injective. On the other hand all 16 lifts of this t have rank-five kernels, containing exactly 4−2^(3−r) outside points each. Hence

    4(15−s_t+2z_t)=16(4−2^(3−r)),
    s_t=3+2z_t for r=3, and s_t=7+2z_t for r=2.

These are section-independent incidence lower bounds and parities for the top carrier im t. They can also be evaluated on the *other* family of hyperplanes {im k:0≠k∈K}. Indeed for each λ≠0 the bilinear pairing (k,p)↦λ(k(p)) is a 4×4 matrix on the two parameter spaces. Its right and left nullities coincide, so #{p:λ_p=λ}=#{k:im k⊂ker λ}. Sum over λ annihilating im t. This avoids re-enumerating mixed lifts when screening a bottom pencil.

## 5. Reproduction, scope and next target

[InvariantThree78.lean](../sims/InvariantThree78.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, checks the eleven scalar implications above (all standard-only axioms). The transport and matrix geometry are analytic; not a full Lean formalization. No local or global representation is asserted to exist. Invariant J is an assumption, and a=0..4 profiles satisfying the bounds have not been exhausted. The most concrete new successor lane is classify the common transport (1) with its seven full-row-rank shortenings and apply the a=4 affine-coset bounds, then test actual joint lifts. Invariant-four and invariant-five lanes remain separate.

The old 51-idempotent/780-pair route in issue #4353 is superseded: A31's exact comment [7574159904](https://github.com/FlareZ123/sniper/issues/4353#issuecomment-7574159904) gives individual count 60; [7574175957](https://github.com/FlareZ123/sniper/issues/4353#issuecomment-7574175957) reports the class-2 900 aggregate, refuting the unconditional below-780 target. A127 later gave 66. More fundamentally the invariant-bottom branch was already completely excluded by [A45](rank-seven-width-eight-reducible-complete-agent45.md), independently accepted by A101 and A89. None of those bounds is needed for the present invariant-three-top result. Do not spend further work on the stale unconditional idempotent target or promote this companion as an original solution.
