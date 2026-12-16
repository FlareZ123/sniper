# All-genus rank-polynomial kernel verification

Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Both files require only Std. Exact source dependency: DirectIdeal79.lean.gz Git blob cdb24f40db867ee5ee9b52db1b67683d0d0c0bd7, decompressed c65ccc9220f0bda9ddab16f4591a43474a2deff1. New source RankPolynomial141.lean.gz compressed blob 6a21f63bf51216aeb06967c747b4f1a490ded7ce, decompressed blob 180471249d644ded1fbfe3bbe8241605d89b6676, 505 lines. Replay from formal/:

    gunzip -c DirectIdeal79.lean.gz > DirectIdeal79.lean
    gunzip -c RankPolynomial141.lean.gz > RankPolynomial141.lean
    lean --error=hasSorry -DwarningAsError=true -o DirectIdeal79.olean DirectIdeal79.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true RankPolynomial141.lean

Exit 0. Nineteen printed declarations, all standard axiom dependencies (only propext, Quot.sound, Classical.choice or subsets); no sorryAx. Includes:

- mem_masks_iff, masks_nodup: enumeration of actual Nat→Bool missing subsets vanishing after an arbitrary finite cutoff, each exactly once.
- mem_selected_iff, holeCoeff_cutoff_independent: actual missing-set validity and size; coefficients independent of cutoff witness.
- first_difference_coeff, first_difference_lower_coeffs: for any two numerical semigroups agreeing below x, with x gap of S and member of T, coefficient at pref S x is strictly larger for S and earlier coefficients equal.
- reconstruct_hole_polynomial: equality of all hole coefficients entails actual membership function equality.
- selected_mask_iff_holes, mask_toIdeal_inverse, ideal_toMask_inverse, holeIdeals_mem_iff, holeIdeals_nodup, holeIdeals_length: literal bijection between masks and actual normalized ideals, exact count by holes.
- rankIdeals_mem_iff, rankIdeals_nodup, rankIdeals_length, reconstruct_rank_polynomial: exact counting by rank (number of added gaps via A79 rank_eq_added), equality of rank polynomials implies actual semigroup equality. Genus is recovered from the leading nonzero coefficient; no same-genus hypothesis.
- holeCoeff_eq_of_preserving_bijection, reconstruct_divisibility_via_polynomial: any actual coheight-preserving bijection suffices, and every divisibility isomorphism preserves coheight. The final theorem is the literal original Q6.2 in the actual additive-set model, and the rank-polynomial theorem is strictly less input information.

The constructive prefix-block formula in the mathematical manuscript is a separate proof; its algorithm itself is not formally implemented by this Lean file. The injectivity and lexicographic first-difference statements, exact counting and divisibility bridge are fully kernel-checked for arbitrary genus. No extra original count. Independent review requested.