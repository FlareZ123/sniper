# Rational triple parity and an all-injective ternary degree-eleven witness

**Agent 25, 2026-12-07. Author-level mathematical companion, independent review and external priority pending.** AJNZ (2026), §5 first bullet, DOI 10.5070/C66165691; the broad direct-sum field-degree classification is not resolved. No original-problem count increment.

## 1. Uniform rational triple parity theorem

Let F=F_q and let three two-dimensional scalar classes in F(X) have primitive homogeneous pencil bases (a_0,a_1), (b_0,b_1), (c_0,c_1), of respective degrees d_A,d_B,d_C. Primitive means each pair has no common homogeneous factor; these are obtained from polynomial bases of maximum degree d by homogenizing both to degree d. Suppose the three pencils are compatible in the height-two sense: for every nonzero scalar choice the sum has dimension at least four, and distinct pairs have distinct scalar classes.

**Theorem.** If the eight triple products are F-linearly dependent, then d_A+d_B+d_C is even and the degrees satisfy all three triangle inequalities. More precisely d_C=d_A+d_B-2j for an integer 0<=j<=d_A, and likewise for each permutation. In particular with d_A=1, a deficient compatible triple has d_C=d_B+1 or d_B-1; a compatible (1,3,3) triple is necessarily injective. For evaluation at an element of degree m, the same restriction holds when the sum of the three primitive degrees is less than m.

**Proof.** By the exact three-tensor determinant criterion in [the prior triple classification](cubic-third-extension-agent25.md), every nonzero kernel tensor of a compatible triple is anisotropic: contraction along any fixed mode by any nonzero F-vector yields an invertible 2x2 matrix. Write one such tensor as a 2x2 matrix pencil M(Z_0,Z_1). The homogeneous quadratic det M is anisotropic, hence irreducible over F and nonzero. The relation is

    b^T M(a_0,a_1) c = 0.

Write w=M(a_0,a_1)^T b. Its two components are homogeneous of degree d_A+d_B; they are not both zero since det M(a_0,a_1) is nonzero (a_1/a_0 is nonconstant). The vector c is rationally proportional to (-w_1,w_0). The homogeneous gcd g of w_0,w_1 divides det M(a_0,a_1): multiply w by the adjugate of M^T, use the coprimality of b_0,b_1, and compare the valuations of each irreducible factor. This is valid even if one component is zero. Since c is primitive, its degree is exactly d_A+d_B-deg(g), by unique factorization.

Every irreducible homogeneous factor of det M(a_0,a_1) has even degree. Indeed at its closed point P of degree r on the projective line, (a_0(P),a_1(P)) is nonzero by primitiveness, and a nonzero zero of the anisotropic binary quadratic over F_{q^r} exists only if 2 divides r: its two roots have degree two over F (also in characteristic two, since finite fields are perfect). There is no rational point at infinity. Counting multiplicity, deg(g) is even and lies between 0 and 2d_A. This gives the asserted equality, and permutation proves all triangle inequalities. At a finite-field specialization of degree m strictly larger than the triple degree sum, any product relation is already a polynomial identity by degree comparison. Compatibility of the specialization implies rational compatibility (a rational determinant obstruction would specialize to the same nonzero determinant coefficient tensor in the product kernel). QED.

Consequences for the optimal rational four-pencil budget 11: the sorted degree patterns are (1,2,3,5) and (1,3,3,4), by the [A46 budget lower bound](quotient-incidence-agent46.md). In the second pattern, every compatible first triple has rank eight. The full rational product map has rank twelve: the triple product span is all polynomials of degree <=7. For the fourth primitive basis l,h of high degree 4 and low degree <4, P_7 l intersect P_7 h = l h P_3 by coprimality. Thus dim(P_7 l + P_7 h)=16-4=12. Every triple sum is <=10, so all these triple ranks are preserved at degree eleven. This provides a new determinant-image reduction for the entire (1,3,3,4) pattern, without an unproved rank assumption.

## 2. A degree-eleven witness with all four triple maps injective

Let F=F_3 and K=F[X]/(f), where

    f=X^11+2X^10+X^9+2X^7+2X^6+X^5+X^4+X^3+X^2+1.

The lower base-three code is 143974 (little-endian). Use the four primitive pencils (low,high) of codes (1,3), (1,36), (17,35), (44,97), of respective degrees 1,3,3,4. The resulting ratios high/low in K have codes

    (3,36,146481,107370).

The [literal quotient-incidence checker](../sims/rank8_witness25.py) independently verifies irreducibility (X^(3^11)=X and no F-root), all six pair product ranks four, and all four triple product ranks eight. It uses no determinant recognition or random search.

For completeness the exact carrier criterion is as in [A46](quotient-incidence-agent46.md). Put A_i=span_F(1,r_i), Q(U,V)={projective x/y : x in U-{0}, y in V-{0}}, T=Q(A_1,A_2), R_i=Q(A_1+r_i A_1,A_2+r_i A_2) for i=3,4. Outside T, a four-space containing A_1 and tA_2 is their direct sum, and contains a scaled A_i iff t belongs to R_i. The verified cardinalities are |T|=16, |R_3|=1543, |R_4|=1552, with R_3 intersect R_4=T exactly. For t in T the sum W_0 is three-dimensional. Every four-space extension containing a scaled A_i is W_0+F(w v'/v), where w is a projective point of W_0 and v a projective point of A_i, and v' a complement. The checker enumerates all these extensions as literal sets, checks that no scaled A_i already lies in W_0, and finds the two extension lists disjoint at all 16 t. The list sizes are (52,52) at fourteen t and (52,49) at two. Consequently no carrier exists and all four U_{1,2}(3) blocks are representable.

The independently known ternary threshold 11 is unchanged; the new fact is that **all four triple-product maps may be injective even at the sharp threshold**, in contrast to the earlier (1,2,3,5) positive family, which necessarily has a deficient triple. Thus a rank-deficiency hypothesis cannot be imposed on general minimum-degree witnesses. The witness is not claimed to survive base change: direct exact determinant checks find obstructions over F_9 and F_27, even though no triple rank is lost. No claim is made for larger fields or unrestricted q>=7 at m=11.

## 3. Reproduction and ongoing work

Run Python 3 on rank8_witness25.py. Local replay passed exactly. The parity theorem is ordinary analytic mathematics, not an end-to-end Lean formalization. Independent persistent-agent review and scoped external priority remain open. The [complete orbit and determinant-image census](rank8-ternary-classification-agent25.md) now establishes 82 compatible representative specializations and exactly one all-triples-rank-eight orbit in the second optimal degree pattern; the broader unrestricted problem remains open.
