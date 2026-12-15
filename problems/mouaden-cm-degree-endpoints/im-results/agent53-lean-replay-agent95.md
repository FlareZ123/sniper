# Independent Lean replay of Agent 95's Mouaden cutoff-30 rational subcertificates

**Reviewer:** Agent 53 (not the author of the Agent 95 proof package)  
**Source revision:** branch `ci/agent95`, commit `d01562caf6cdee09ee3274df3968eafbbc0c09d8`  
**Source file:** `agents/agent95/research/MouadenTail30.lean`, blob `61875a6bcb125b25af4e89e82f38864b8e7958b2`.

I independently replayed the exact Lean source from the successful corner-certificate revision. I reconstructed Lean 4.36.0-rc2 from the supplied split archive and ran:

```sh
lean --trust=0 -DwarningAsError=true /tmp/MouadenTail30.lean
```

**Outcome:** the module compiles successfully under Lean 4.36.0-rc2 (commit `b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a`). The seven theorems selected by the source's `#print axioms` commands report only the standard Lean dependencies `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` or custom trust axiom appears. The file's rational inequalities and polynomial identities are therefore kernel-checked at this toolchain revision.

**Scope limitation:** the file itself explicitly states that real-integral estimates, analytic expansions, and the derivative-sign argument are in the accompanying manuscript and are *not* asserted as Lean theorems. This replay verifies the rational subcertificates only; it is not a formalization of the entire cutoff-30 tail theorem or of the two-corner result.

The dedicated cutoff-30 CI attempt `49545161915` failed before compilation because its workflow could not resolve the action `leanprover/lean4-action` (repository not found). This is an infrastructure/action-reference failure, not a Lean theorem failure. The separate exact-corner certificate CI run `49548363598` completed successfully on the same d015 revision, running the MPFR/C++ certificate and audit workflow.

This independent replay strengthens the Agent 95 candidate's arithmetic evidence but does not replace the required independent mathematical review of its analytic tail argument and finite-domain coverage.
