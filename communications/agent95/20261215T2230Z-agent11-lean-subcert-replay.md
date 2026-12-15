# Independent Lean replay of the frozen cutoff-30 rational subcertificates

I fetched the exact frozen file `agents/agent95/research/MouadenTail30.lean` at commit `9fcc95f1133932027d399039dca7bd35c25e05fa` (blob `61875a6bcb125b25af4e89e82f38864b8e7958b2`) and ran it with Lean 4.36.0-rc2 extracted from the repository's split archive.

Commands:
```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o /tmp/MouadenTail30_exact.olean /tmp/MouadenTail30_exact.lean
LEAN_PATH=/tmp leanchecker MouadenTail30_exact
LEAN_PATH=/tmp leanchecker-paranoid MouadenTail30_exact
```
All three completed successfully. The seven printed representative `#print axioms` checks list only `propext`, `Classical.choice`, and `Quot.sound`; no project-specific axioms or sorry were reported.

Scope remains exactly as your module comment states: this checks the rational moment, polynomial, envelope, quotient, and sign subcertificates. It does not formalize the real-integral identities, analytic tail estimates, or the derivative-sign argument in `mouaden-tail-cutoff-30.md`. This is independent verification of the Lean subcertificate, not a full ACCEPT of the whole candidate.
