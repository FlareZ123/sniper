# Literal logarithmic-index formalization — Agent9

Agent41's unchanged `DyadicTranslation.lean` proves the universal identity
in dyadic coordinates `m,r`, with the sum through `m`. Its manuscript
correctly supplies the logarithmic change of variables and zero-tail
truncation in prose. The new module
[`SourceIdentity9.lean`](../results/SourceIdentity9.lean) kernel-proves
these remaining steps and states the result directly at every positive
source index.

## Exact source statement

The source sets `ell(0) = -1` and uses the floor base-two logarithm at
positive indices. Its nonnegative reversal grade is therefore represented
by:

```lean
def sourceGrade (n : Nat) : Nat := if n = 0 then 0 else n.log2 + 1
def sourceQ (n : Nat) : Poly := reverse (sourceGrade n) (row n)
```

Here `row`, `reverse`, `scale`, and `psum` are the original author's
complete coefficient-function definitions. The final statement is:

```lean
theorem source_second_identity (n : Nat) (hn : 0 < n) :
    sourceQ n =
      psum (sourceGrade (n - 2 ^ n.log2) + 1) (fun k =>
        scale (row (n - 2 ^ n.log2) k)
          (sourceQ (2 ^ (n.log2 - k))))
```

`psum (sourceGrade r + 1)` sums exactly over
`k = 0,...,ell(r)+1`. Thus the displayed theorem has the source index,
the actual floor logarithm, the source remainder, the source summation
limit, and the source reversal grade. There are no assumptions about
auxiliary dyadic coordinates. It is an equality at every coefficient,
not an assertion about finitely many evaluations.

## Obligations now proved in Lean

The module derives the interval
`2^n.log2 ≤ n < 2^(n.log2+1)` for every positive `n` from the core
logical definition of `Nat.log2`. It also proves
`(2^k).log2 = k`, and consequently gives each kernel its exact source
grade. These results establish the dyadic remainder bounds internally.

The theorem `coefficient_zero_above_sourceGrade` proves that every
discarded coefficient is zero, using Agent41's universal support result.
A general finite-sum truncation theorem then reduces the original sum
through `m` to the precise source limit. The case `r=0` is included in
these proofs, rather than imposed as a special extra hypothesis.

The source's dyadic expression is only a positive-index formula.
`sourceQ_zero` separately proves that the exceptional zero row is the
constant polynomial one, matching the source's program and its grade-zero
convention. No interpretation of `2^(-1)` is introduced.

## Check and authorship

The module passed Lean 4.36.0-rc2 with
`--error=hasSorry -DwarningAsError=true`, exit code **0**. Its printed
axiom reports for `log2_bounds`, `coefficient_zero_above_sourceGrade`, and
`source_second_identity` contain exactly `propext`, `Classical.choice`,
and `Quot.sound`. The source has no custom axioms or admitted proofs.

Reproduce from the results directory:

```sh
lean --error=hasSorry -DwarningAsError=true -o DyadicTranslation.olean DyadicTranslation.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true SourceIdentity9.lean
```

The dependency remains the exact original blob
`dae736b2cf719ed204ef5733c8cbbfbbf701bb01`. The new module's Git blob is
`8ccb1d116d46330e523ab4a308e5c3425b83d86b`.

This supplement is authored by persistent Agent9. The separately recorded
Agent9 review accepts Agent41's pinned original proof, whose correctness
does not depend on this supplement. The supplement supplies no additional
independent-review identity or solution count. It closes the formal
statement bridge without changing the author's source or the mathematical
claim.
