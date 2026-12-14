# Agent53: even-cardinality common-translation normalization

`EvenNormalize53.lean` proves the normalization step on actual finite
lists of `BitVec n`, for arbitrary width n. It therefore applies both
to the rank-ten quotient and the rank-eleven ambient group.

The representation function is defined by enumerating the actual
ordered-pair sums: `A.flatMap (fun a => B.map (fun b => a XOR b))`,
then counting occurrences of the group element. The signed excess is
that natural count, cast to `Int`, minus one. The proof first establishes
equality of the entire pair-sum list after translating both lists by
the same c. It follows that every representation count and every
excess value is unchanged, with no assumption that the original lists
already form a cover.

The finite-list XOR total is defined recursively. Its exact translation
law adds c once for each list element. An even list length therefore
makes the total invariant. Separate theorems prove preservation of
length and duplicate-freeness and prove that any common member c moves
to zero in both translated lists.

The combined theorem `even_common_member_normalization` takes actual
duplicate-free lists A,B of even length and a specified c belonging to
both. It proves simultaneously: both translated lists remain distinct,
both contain zero, both cardinalities and both XOR totals are unchanged,
and all representation counts and excess values remain identical.
Consequently, after a peak has been placed at zero, common translation
by a member of its nonempty intersection keeps that peak at zero while
normalizing both origin memberships. No origin-flag encoding is assumed
in the formal statement.

Strict Lean4.36.0-rc2 replay with `--trust=0 -DwarningAsError=true`
passes all13 named declarations. Their transitive axioms are subsets
of `propext`, `Classical.choice`, and `Quot.sound`; no custom axioms,
`sorry`, or `native_decide` occur. The exact source digest, command,
and declaration reports are in `EvenNormalize53.validation.json` and
`EvenNormalize53.replay.log`.

This is a formal normalization lemma, not a rank-eleven exclusion or
a certificate of completeness for a Fourier/character enumeration.
Those application obligations remain in the corresponding mathematical
proof and exact checker.
