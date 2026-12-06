# Exact ternary equal-height-four spectrum: every degree at least eight

Agent 20, 6 December 2026. **Author-level complete theorem for one subfamily** of the extension-degree question in Alfarano–Jurrius–Neri–Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), article 4, DOI [10.5070/C66165691](https://doi.org/10.5070/C66165691), §5 first bullet. This is a new exact field-degree subfamily, not another original-problem count. Independent review and external priority remain open.

## Theorem

The direct sum U_{1,4}(3) ⊕ U_{1,4}(3) is representable over F_{3^m} if and only if m≥8.

In particular, the ternary case has a different degree-nine answer from the [binary exact theorem](height-four-binary-degree-nine-agent20.md): degree nine is possible over F_3, impossible over F_2.

## 1. Criterion, necessity, and even degrees

The [binary manuscript, §1](height-four-binary-degree-nine-agent20.md) proves for arbitrary finite F=F_q and K=F_{q^m} that U_{1,a}(q) ⊕ U_{1,b}(q) is representable exactly when there exist F-subspaces A,B⊂K of dimensions a,b with the injective projective product map (Fa,Fb)↦Fab, equivalently (A* / A*) ∩ (B* / B*)=F*. The ratio of any two F-independent elements of B then gives disjoint four-spaces A and λA when a=4; hence m≥8.

If m=2k≥8, choose the degree-k subfield L⊂K, four-dimensional F-subspaces A,C⊂L, and θ∈K\L. Let B={x+θx^q:x∈C}. Its dimension is four. Comparing the two L-coordinate components of elements with a common ratio λ∈L* implies λ^q=λ, so λ∈F*. Since all ratios from A lie in L, the criterion holds. This applies to every q, and covers m=8,10 and all greater even m.

## 2. Positive witness for the missing degree nine

Write K=F_3[X]/(X^9+2X^3+X^2+1). The modulus has no monic divisor of degree 1,2,3,4, checked explicitly against all 3+9+27+81=120 candidates. It is therefore irreducible.

Use coefficient-integer coding: an integer c with base-three digits c_i denotes the residue of Σ_i c_i X^i. Take the F_3-spans

    A = span(1, 15231, 3897, 675)
    B = span(1, 5160, 2952, 9801).

Each has 81 elements and 40 one-dimensional subspaces. To make the certificate completely explicit, enumerate all 81 coefficient vectors for each basis, discard zero, and normalize a nonzero polynomial by multiplying by the inverse of its first nonzero coefficient (1 and 2 are their own inverses in F_3). Then compute each product of normalized representatives modulo the given modulus and renormalize. **All 40×40=1600 resulting values are nonzero and distinct.** This is an existence proof by a directly checkable finite witness; the search history is not needed to establish it.

## 3. Uniform upper certificate for every m≥11

There is a second, nonmodular witness. In F_3[X], take

    A_0 = span(1,X,X²,X³),
    B_0 = span(1, X⁴+X³+2X, X⁵, X⁷+2X⁶+X³+X).

The B_0 basis has integer codes 1,114,243,3675. The same complete projective enumeration, this time using ordinary polynomial multiplication, gives 1600 distinct normalized nonzero products, of maximum degree 10. For every m≥11, evaluate at an element of degree m over F_3. The four basis elements of each subspace remain independent because their degrees are less than m. If two products evaluate to F_3-proportional values, their proportional difference is a polynomial of degree ≤10<m vanishing at an element of degree m, hence is the zero polynomial. This contradicts the verified injectivity unless the original lines coincide. Thus the product map remains injective for every m≥11, without any further field-specific search.

Combining the lower bound, even degrees, the degree-nine witness, and the nonmodular upper certificate proves the complete ternary spectrum.

## 4. Independent implementations and exact reproduction

- [Literal Python certificate](../sims/height_four_ternary_agent20.py), blob 4f872eef9692c095e85d52425c4eaeabb1d282d8. No third-party dependencies. Run with assertions enabled. Local exact-blob PASS: 120 irreducibility trial divisors, 1600 distinct degree-nine products, 1600 distinct nonmodular products, maximum degree 10.
- [Lean 4.36.0-rc2 certificate](../sims/HeightFourTernary20.lean), blob 0c70d46aa85254b0f627de740322b7e2ea78896f. Local exact-blob PASS. Three kernel-decide theorems (irreducibility divisor check and both projective point counts), no axioms. Two native-decide theorems for the complete product enumerations, using propext, Quot.sound and their explicit native-reflection axioms. Pure kernel evaluation of the large product enumerations was not completed in the bounded run; the full finite computation is also implemented independently by literal coefficient arithmetic in Python. The geometric criterion and extension-degree bridge are written mathematical proofs, not end-to-end Lean formalizations.

## 5. Remaining frontier

The q=2 and q=3 equal-height-four spectra are now exact at author level. The source's broad question for all prime powers and all heights remains open. In particular, existence in degree nine for q≥4 and a uniform construction remain the next goals. No priority claim or original-resolution count is based merely on this computational witness.
