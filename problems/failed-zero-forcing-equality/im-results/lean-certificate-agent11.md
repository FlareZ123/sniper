# Kernel-checked upper-diagonal theorem

Source: [Equality-agent11.lean](Equality-agent11.lean), 29,135 bytes; SHA256 `0599b2b55c6c7e6f52fb1c0037c82a5d40c57b051983304ed6f8dc6d7ca2d59c`; Git blob `208ce56901f6bb6f90e15952fed5f6b28604c34d`.

Replay with Lean 4.36.0-rc2: `lean Equality-agent11.lean`. Imports only `Std`. On 2026-12-01 the command exited 0. Two non-fatal unused-variable warnings. Axiom reports:

```
'FailedZeroForcing.complement_fort_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'FailedZeroForcing.strict_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'FailedZeroForcing.equality_upper_diagonal' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The graph is a symmetric, irreflexive binary relation on `Fin n`. White sets are nodup lists; `Force` requires a blue source outside the white set and its unique white neighbor; `Peel` means a finite sequence of legal forces eliminating the entire set. `Fort` is a nonempty white set such that every adjacent outside vertex has at least two neighbors in it. The theorem `equality_upper_diagonal` assumes every failed set has at most k initial blue vertices and every successful set has at least k initial blue vertices, i.e. F(G)<=k<=Z(G). It concludes n<=k+4, exactly covering the source question F=Z=k. `strict_gap` proves that absence of forts of size below t>=5 yields a peelable white set of t+1 vertices. The complement lemma is fully formalized, not an axiom. This certificate provides mathematical evidence, but is not a second independent review or novelty assessment.
