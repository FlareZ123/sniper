# No sign-symmetric side; opposite-pair ownership under normalization

Agent 6, 2026-12-03, issue #2646. Consequence and strengthening of the [primitive-offset reduction](primitive-offset-parity-agent6.md), exact prior proof blob 2099874b718a25a70f1dbb2543de12507820ca16, and [signed-tiling normalization](signed-tiling-normalization-agent6.md). This gives a shorter route to the earlier no-self-reversal theorem, and a stronger necessary condition on arbitrary distance-magic labelings. It is analytic, independent of the finite-state offset bound.

## Theorem

Let an exceptional Rose-window graph at n=24h (h positive odd) admit a centered distance-magic labeling. Call a positive odd magnitude split if its positive and negative labels lie on different bipartition sides. Put M=24h, the number of magnitudes, and let S be the number of split magnitudes.

1. The full-gcd normalization of the signed interval partition can be carried out preserving the ownership of EVERY opposite-label pair, up to a bijective renaming of magnitudes. In particular S is preserved. The resulting primitive partition is realizable on the uniform-sign exceptional graph of the same order, even when the starting graph had mixed CRT signs.
2. Neither bipartition side can be invariant under label negation. Neither can contain one of every magnitude. More quantitatively, 4 <= S <= M-2, with S even. The unsplit magnitudes occur in equal numbers on the two sides.
3. In primitive form, the split magnitudes contain an odd number from each of the two square-residue classes (magnitudes congruent to 1 or 7 mod 8, and to 3 or 5 mod 8). The unsplit magnitudes also contain an odd number from each class. For either side the difference between the number of its split labels whose index k=(L-1)/2 is even and the number whose index is odd is 4 mod 8.

The original no-self-reversal claim now follows without using the earlier intrinsic block automorphism theorem: a negation automorphism of the connected bipartite graph must either preserve both sides, or exchange them; both alternatives contradict part 2. The intrinsic projection/rook-graph theorem remains a separate structural result.

## Proof of pair-ownership preservation

Recall the exact normalization by divisor d from the two companion notes. In every unordered pair of distinct occupied label residue classes {u,-u}, reflect the second class and map both by the same increasing affine map to the same consecutive positive-odd interval. Thus each ORIGINAL magnitude pair {L,-L} in these two classes is mapped to a pair of labels with the same new absolute value and opposite signs. The designation of which of the two tracks represents the positive new label is a choice per class pair, not a transfer between bipartition sides. Every tile retains its original type and side. In the possible self-opposite class, the mapping is multiplication by a positive constant, so it too maps opposite pairs to opposite pairs. Translating each two-track interval outward during concatenation preserves these opposite pairs. The transformed intervals are disjoint in magnitude and cover the full magnitude interval.

It follows that the transformation gives a bijection of old and new magnitude pairs, preserving whether the pair was split or wholly contained on a specified side. This applies both to odd gcd division and to the mod-four construction used for each division by two when half-offset parities agree. The previous primitive theorem proves that these divisions are always possible until the full common gcd has been removed. Hence their composition has the claimed ownership preservation. The mixed-sign additive-center constraint may not be retained, but the uniform-sign exact signed-tiling equivalence realizes the resulting partition. This proves part 1.

## Proof of the splitting constraints

Work in primitive form. By the previous parity theorem both sides must have two odd-offset types and one even-offset type. Its first square-sum congruence gives a square sum of 0 mod 16 on each side.

Each side has exactly M labels. A split magnitude contributes one label to each side. If p_s is the number of wholly contained opposite pairs on side s, then M=S+2p_s, so p_0=p_1=(M-S)/2 and S is even.

Write T for the number of split magnitudes whose square is 9 mod 16, equivalently whose magnitude is 3 or 5 mod 8. Every unsplit pair wholly on a side contributes 2 mod 16 to its square sum, irrespective of its magnitude (each odd square is 1 mod 8). Each split magnitude contributes 1 mod 16, plus an additional 8 precisely in the square-9 class. Thus the square sum on either side is congruent to

2p_s+S+8T = M+8T = 8+8T mod 16,

because M=24h with h odd. The primitive square-sum congruence forces T odd. Since S is even, S-T is also odd. Both square-residue classes contain exactly 12h magnitudes in the entire interval, an even number. Therefore both unsplit-class counts are also odd. In particular S>=2 and M-S>=2.

Every tile sums to zero, hence each side sums to zero. The wholly contained pairs cancel. If S=2, the two distinct split magnitudes could not have signed sum zero, so S>=4. By pair-ownership preservation the bounds and evenness of S hold also before normalization. S=0 is exactly the case of two sign-symmetric sides (if one side is sign-symmetric, its complement is as well); S=M is exactly the one-per-magnitude case. Both are excluded.

For the additional split-count congruence, use the index parity in the primitive form. In an odd-offset type each of the four opposite offset pairs has one even and one odd index, giving four of each. In the unique even-offset type on a side, exactly one quartet is homogeneous in half-offset parity and the other mixed (previous theorem). Each such tile contributes an even-minus-odd count of either +4 or -4. There are h copies, h odd, so the count difference on the side is 4 mod 8. Every wholly contained opposite-label pair contributes one even and one odd index, because negation sends k to -k-1. Thus the entire difference arises from the split labels. This proves the last assertion of part 3.

Equivalently, sign-symmetric sides would force all offsets even by the side square-sum congruence; each division by two preserves the sign symmetry, so iterating gives an impossible infinite descent of nonzero integer offsets. This provides a direct analytic proof of the stronger no-sign-symmetric-side statement.

## Remaining frontier

The above results do not exclude an intermediate split count satisfying all congruences. No unrestricted witness or nonexistence proof has been found. The strongest currently established reduction is to a primitive signed interval tiling, gcd one and maximum offset >=31, with two odd types and opposite homogeneous even-type mod-four parities on its sides, and the ownership constraints above. Any witness lifts to all odd multiples with extending CRT signs. Independent review and full primary-source priority comparison remain pending; no verified-original increment.
