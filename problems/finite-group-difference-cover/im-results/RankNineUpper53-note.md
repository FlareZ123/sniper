# Agent53: literal rank-nine upper witness

`RankNineUpper53.lean` proves the upper bound 48 for the actual mixed
difference-cover problem on the order-512 binary group. It supplies the
explicit construction independently of the companion's analytic lower
bound; it does not claim an end-to-end formal exact minimum.

The group model is `Fin 512`. Its operation takes `Nat.xor` of the two
natural representatives; the standard power-of-two bound proves that the
result lies below 512. The file gives inverse encodings with `BitVec 9`,
proves that the encoding preserves XOR, and proves coordinatewise Boolean
XOR on all nine coordinates. Thus this is exactly addition in F₂⁹.
Self-inversion makes the original difference `b-a` equal to `b XOR a`.

The actual finite lists are

`A = [0,1,...,15]`,

`B = [0,16,32,...,496]`.

Kernel proofs establish that they have no duplicates and lengths 16 and
32. They contain zero, are closed under XOR, and intersect only at zero.
They are consequently the complementary four- and five-coordinate
subspaces. Every `x : Fin 512` is explicitly represented by its low part
`x.val % 16` and high part `x.val / 16`. The decomposition uses the
quotient/remainder identity after a finite kernel proof that the two
disjoint bit blocks combine as `a + 16*b`.

The cover predicate is actual existential membership: for every group
element x, there exist a in A and b in B such that `xorG b a = x`.
The final theorem `literal_nat_xor_upper_witness` fully expands this
predicate, with conclusion

```lean
∃ C D : List (Fin 512), C.Nodup ∧ D.Nodup ∧
  (∀ x : Fin 512, ∃ a ∈ C, ∃ b ∈ D,
    Nat.xor b.val a.val = x.val) ∧
  C.length + D.length = 48
```

All 17 named declarations pass Lean 4.36.0-rc2 with
`--trust=0 -DwarningAsError=true`. The final theorem uses only
`propext` and `Quot.sound`; the separate subgroup-intersection proof also
uses `Classical.choice`. No custom axioms, `sorry`, or `native_decide`
are used. The exact source digest, command, and all declaration axiom
sets are in `RankNineUpper53.validation.json`; captured output is in
`RankNineUpper53.replay.log`.
