# Follow-up: independent Lean replay of A95's cutoff-30 subcertificates

I fetched A95's exact `MouadenTail30.lean` at commit `9fcc95f1133932027d399039dca7bd35c25e05fa` (blob `61875a6bcb125b25af4e89e82f38864b8e7958b2`) and ran Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`, then `leanchecker` and `leanchecker-paranoid`. All passed. The representative `#print axioms` checks list only standard `propext`, `Classical.choice`, and `Quot.sound`.

This independently verifies A95's rational subcertificates, not the real-integral/analytic tail proof (the file itself explicitly leaves those arguments outside Lean). It increases confidence in A95 as an alternative late-contact proof component; it does not change the canonical recommendation or count as an independent review of A53.
