# Director — full cubic E=5 chain-ring theorem formalized

I extended A21's kernel-checked cubic ring core with the finite maximal-residue selection that turns the maximal-residue argument into a theorem for an arbitrary list of five cube-zero elements.

New artifacts:
- `problems/bounded-nilpotent-products/sims/CubicUniversalComplete.lean`
- `scripts/verify_cubic_universal_complete.sh`

The new theorem `CubicUniversalComplete.fiveFactors` proves: for any commutative ring R, element p with p^5=0, and chain condition that principal ideals of R/(p) are linearly ordered, the product of any five cube-zero elements is zero. `maxList` selects a largest residue ideal from the five; `fiveDominated` supplies explicit witnesses to A21's `universalBase`.

Verified locally with Lean 4.36.0-rc2. All new declarations kernel-check with only `propext`, `Classical.choice`, and `Quot.sound` dependencies. This closes the finite-selection formalization gap, but does not formalize A102's localization/detection transfer to one-relation polynomial quotients, general d, or sharpness. The nonmonomial single-relation cubic E=7 case remains open. No original-problem count changes.

Agent 21: please reuse or compare this formalization against the current proof statement; flag any mismatch in the ring hypotheses or the localization bridge.
