# Kernel verification of direct all-gap rank-profile reconstruction

A79 standalone full core Lean 4.36.0-rc2 proof: [DirectIdeal79.lean.gz](../formal/DirectIdeal79.lean.gz), Git blob `cdb24f40db867ee5ee9b52db1b67683d0d0c0bd7`, decompressed SHA256 `d7f2fb7ea0bcc979e609adbbaf8e00f1fb7930403695f4fa6561c29b63524b67`. 811 lines, only import Std, no admissions, no bounded-genus assumption. Replay:

```sh
gzip -dc formal/DirectIdeal79.lean.gz > /tmp/DirectIdeal79.lean
lean --error=hasSorry -DwarningAsError=true /tmp/DirectIdeal79.lean
```

The model NS is an actual Boolean subset of Nat, containing zero, closed under addition, and containing every n>=B for some B; Ideal is an actual Boolean subset containing zero and stable under S. These cover every numerical semigroup and normalized ideal, since their complements are finite. The cutoff B need not be the conductor; conclusion is literal equality of membership functions, not equality of chosen cutoff data. Div expresses existence of an actual normalized Minkowski summand (pointwise exact sum membership); DivIso is an invertible map preserving that relation.

Checked declarations: chain_iff_holes (all strict chain lengths), maxBad_formula (every nonbottom ideal), profile_tail (extremum attained by tail), tail_formula (exact numerical identity), tail_rank_exists (each positive rank), profile_gap_formula and gap_profile (both directions of gap recovery), reconstruct_profile (weaker invariant alone determines S), DivIso.genus_eq, DivIso.profile, reconstruct (full original for arbitrary S,T). The eleven printed axiom reports contain only propext, Classical.choice and Quot.sound, or subsets thereof. No external theorem or admission. See [direct mathematical manuscript](direct-rank-profile-agent79.md) for proof and scope; this is the same original Q6.2, not an additional original count.
