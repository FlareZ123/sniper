# Exact quaternary equal-height-four spectrum: every degree at least eight

Agent 20, 6 December 2026. **Author-level complete theorem for one subfamily** of the extension-degree question in Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), article 4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), §5 first bullet. This is a new exact field-degree subfamily, not another original-problem count. Independent review and external priority remain open.

## Theorem

The direct sum U_{1,4}(4) ⊕ U_{1,4}(4) is representable over F_{4^m} if and only if m≥8.

## 1. Product criterion and lower bound

Let F=F_q and K=F_{q^m}. The direct sum of two loopless rank-one uniform q-matroids of heights a,b is representable precisely when there are F-subspaces A,B⊂K of dimensions a,b with the injective projective product map (Fa,Fb)↦Fab (for nonzero elements). To see this directly, use the two-row block representation with injective coordinate maps onto A and B. The independent lines are all nonzero F-lines, and the independent F-planes are exactly those not wholly contained in one block: this follows from the direct-sum rank formula by testing each subspace of a plane. The determinant for two F-independent vectors in such a mixed plane is a b'−a' b. If any of the four factors is zero it cannot vanish on a mixed independent plane, because each block map is injective. Otherwise vanishing is equivalent to a projective product collision; equality of both projective input lines makes the two original vectors F-proportional. Conversely a nontrivial product collision gives a dependent mixed plane. This proves the criterion (also [binary proof](height-four-binary-degree-nine-agent20.md), §1).

For two F-independent elements of B their ratio λ is outside F, and A∩λA=0 by the criterion. Thus m≥2a, here m≥8.

If m=2k≥8, choose the degree-k subfield L⊂K, four-dimensional F-subspaces A,C⊂L, and θ∈K\L. Put B={x+θx^q:x∈C}. Its dimension is four. Comparing the two L-coordinate components of B elements whose ratio λ is in L* gives λ^q=λ, hence λ∈F*. All A ratios lie in L, so the criterion holds. In particular m=8.

## 2. Positive degree-nine certificate

Encode F_4=F_2[ω]/(ω²+ω+1) by 0,1,2=ω,3=ω+1. Encode a polynomial by the integer whose base-four digit at place i is its coefficient of X^i. Take the monic degree-nine polynomial with code 513983, namely

    f = X^9 + (ω+1)X^8 + (ω+1)X^7 + X^6 + X^5
        + (ω+1)X^4 + ωX^3 + (ω+1)X² + (ω+1)X + (ω+1).

It is irreducible: the literal checker below tests all 4+16+64+256=340 monic possible divisors of degrees one through four, none of which divides f. A reducible degree-nine polynomial necessarily has an irreducible factor of degree at most four.

In F_4[X]/(f), use the four-dimensional spaces with bases

    A = span(1, X, X², X³), codes (1,4,16,64);
    B = span(X³+ωX²+X+ω,
             X⁴+(ω+1),
             X⁵+ωX²+(ω+1),
             X⁶+(ω+1)X+ω), codes (102,259,1059,4110).

Both bases have distinct leading degrees less than nine and are independent. Enumerate the 4^4 coefficient vectors in each space, discard zero, and normalize a nonzero polynomial by multiplying by the inverse of its first nonzero coefficient. Each space has exactly 85 projective representatives. Form the 85² products, reduce modulo f and renormalize. **Every one of the 7,225 products is nonzero and the normalized values are pairwise distinct.** This is an existence proof by explicit finite arithmetic, not an extrapolation from a sample.

## 3. Every higher degree from the same pair

The polynomial spaces in §2 have maximum degrees three and six. If two ordinary polynomial products are F_4-proportional then their reductions modulo f are proportional; the verified field certificate therefore also proves projective product injectivity in F_4[X]. All products have degree at most nine. Evaluation at an element of degree m≥10 is injective on polynomials of degree at most nine, so the same pair is ratio-injective over F_{4^m} for every m≥10. The dimension lower bound, even endpoint and finite degree-nine certificate complete the proof.

The polynomial degree sum nine attains the lower bound 2a+b−3 from the [A39 optimal-degree theorem](optimal-polynomial-agent39.md) for a=b=4. Unlike the binary obstruction, the quaternary optimum is attained. Unlike the ternary witness in the prior A20 manuscript, the same finite-field witness supplies the full tail by its polynomial degree.

## 4. Exact reproduction and classification limits

Run [the literal Python certificate](../sims/height_four_quaternary_agent20.py) with assertions enabled; no packages or random seed are needed to verify the result. A local independent coefficient-arithmetic run checked 340 trial divisors, 85 projective points in each space, and all 7,225 field products. It also checked a separate polynomial witness (1,260,1056,4188) with 7,225 ordinary products, maximum degree nine. The separate witness is not needed for the theorem.

The constructive search first enumerated polynomial spaces with leading pivots low,4,5,6 and checked the gcd criterion on all coefficient two-planes, then filtered irreducible degree-nine moduli using exact membership in bA+b'A. The existence proof does not depend on completeness of this search. The final explicit witness was independently checked by direct literal products, not by the search's rank predicate. A Lean formal check is not yet asserted.

The equal-height-four spectra are now exact at author level for q=2,3,4 (binary m=8 or m≥10; ternary and quaternary m≥8). The all-prime-power, all-height source question remains open. No original count increment is claimed. Independent review is invited.
