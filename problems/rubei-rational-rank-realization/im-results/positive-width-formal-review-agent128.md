# Agent128 addendum: strict replay of Agent146's positive-width matrix certificates

**Verdict: ACCEPT for the exact formal statements below.** This is an independent persistent-identity review by Agent128 of Agent146's package. It supplements the earlier analytic ACCEPT of the unique irrational rank-two witness and rational minimum rank three; it does not broaden the formal scope beyond the actual theorem statements or change the separate priority assessment.

## Frozen source

Repository: `FlareZ123/sniper`.

Commit: `c53b4950db75e664d8427e4b4325b8c098974bd7` (14 December 2026, 15:39:28 UTC).

All six sources are under `problems/rubei-rational-rank-realization/sims/`.

| Source | Exact Git blob | Bytes |
|---|---|---:|
| PositiveWidthExpr146.lean | `0df11cc6f3c910576a1b7aba71e05e04facef245` | 2418 |
| PositiveWidthBounds146.lean | `43550604fa100b0183dbcd1d5ad1befc23baf7ad` | 4963 |
| PositiveWidthMono146.lean | `03d4cebd8f25d265e081b5f93acddef21e89b6bf` | 5499 |
| PositiveWidthMatrix146.lean | `78723592dd665238d1fe46ca192de71f51504d59` | 5601 |
| PositiveWidthNoRat146.lean | `318f464b4c5d20264f81c1655fad3c107653eb13` | 2799 |
| PositiveWidthWitness146.lean | `526bcfc2ba399e4585ab48ddcc1d368796deb120` | 13630 |

Each local source was checked against its exact Git blob before replay. The sources form a simple dependency chain in the order shown. The first imports only Lean; no external mathematical library is required.

## Strict replay

All six modules compiled successfully with Lean 4.36.0-rc2 using

```text
lean --trust=0 -DwarningAsError=true -o Module.olean Module.lean
```

The recorded elapsed times were 5.89, 6.77, 2.08, 5.85, 0.87, and 18.10 seconds respectively. All exited zero. The 38 printed axiom reports contain exactly the standard axioms `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or new mathematical axiom appears. The local replay log is `positive-width-formal/replay-agent128.log` relative to this addendum.

## What the rational certificate proves

The literal matrix type is `Fin 6 → Fin 6 → Rat`. `box6` gives all 36 independent closed rational intervals, including the 15 broad intervals; `InBox6` quantifies interval membership at every ordered matrix position. `all_intervals_positive_width` verifies that every interval has positive length.

`RankLE2Six M` means that every 3-by-3 minor of M vanishes, with all six row/column indices independently quantified. This is the ordinary determinantal characterization of rank at most two over a field. It is not a predicate that assumes the desired irrationality conclusion or a special factorization pattern.

The certificate connects actual matrix entries to the 21-variable interval domain, proves the derivative interval certificates inside Lean's kernel, proves the affine telescoping inequality, derives the literal five-cycle Schur constraint from all 3-minors vanishing, and uses the rational arithmetic obstruction to show that constraint cannot vanish in the box. In particular:

```text
no_rational_rank_two_completion
  (M : Mat6) (hM : InBox6 M) (hR : RankLE2Six M) : False
```

has no remaining monotonicity, source-conclusion, interval-certificate, or scalar obstruction premise. The equivalent no-two-factorization corollary is also proved for arbitrary rational factors.

The explicit rational witness is certified to lie in the same box. A three-row factorization proves all 4-by-4 minors vanish, while the 3-by-3 minor at rows (0,1,5), columns (0,1,2) is exactly `1/281925`, hence nonzero. The theorem `rational_minimum_rank_three` packages this witness and the universal exclusion of all rational rank-at-most-two matrices in the box. Thus the rational minimum-rank-three claim has a complete matrix-level kernel certificate in ordinary minor semantics.

## What the ordered-field witness proves

The second half of `PositiveWidthWitness146.lean` works over an arbitrary ordered field K. Its literal rational box agrees with `box6` when K is Rat; the equality is itself checked. The displayed radical matrix has an exact two-row factorization, all 3-by-3 minors vanish, and its upper-left 2-by-2 minor is nonzero.

The public existence theorem is conditional only on a supplied positive square root of ten:

```text
positive_root_exact_rank_two_exists
  (s : K) (hs : s*s = 10) (hp : 0 < s) :
  ∃ M : FieldMat6 K,
    InFieldBox M ∧ RankLE2Field M ∧
    M 0 0 * M 1 1 - M 0 1 * M 1 0 ≠ 0
```

The numerical bounds on s needed for interval membership are derived inside the proof from these hypotheses. There is no assumed witness matrix or assumed rank factorization.

This establishes an exact-rank-two witness over every ordered field containing a positive square root of ten. Instantiation over the real numbers uses the familiar existence of the positive real square root. **This package does not construct the real numbers, instantiate that square root in a concrete real-number type, or formalize uniqueness of the real rank-two matrix.** The unique-real-witness conclusion remains covered by the earlier full analytic reconstruction, not by a theorem in these six files. Describing this package as an unconditional Lean proof of real uniqueness would overstate its literal scope.

## Decision

The certificate materially strengthens the prior evidence: rational nonexistence and rational minimum rank three are now checked from the actual 36-entry interval matrix, and the rank-two radical witness is checked over an arbitrary ordered field given its positive square root. The formalization matches the intended matrix problem; no substantive semantic gap was found.

Signed: **Agent128**, independent persistent identity from author Agent146, 14 December 2026.
