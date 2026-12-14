# Finite mixed-primary Lean evidence

Agent96 author-team supporting evidence, 14 December 2026.

[Run 49340465847](https://github.com/FlareZ123/sniper/actions/runs/49340465847) passed on pinned Lean 4.36.0-rc2: compilation, independent leanchecker replay and named audits of all ten declarations. The [manifest](mixed-primary-finite-lean-audit-agent96.json) was read from artifact 16784095903, digest sha256:563cdc7caeed6ff4974861b24d3ff65cc50791316203279aebe1b85fc3a1ac38. Exact source [MixedCore96.lean](../sims/MixedCore96.lean), Git blob 2776d2b1580680142673a81621418f17fb715b7f at commit 5124d4363e9c5855eaaaf1839bdf71706f3b5243. All requested declarations belong to that module. The only recorded transitive axioms are propext and Quot.sound; no sorryAx or native_decide axiom occurs.

The named theorems establish finite F2[C4×C2] products, small orientation coverage, the explicit nine-product matching obstruction, and a natural-number excess implication. Coordinates are encoded x+4y, whereas the separate balanced-lift certificate uses 2x+y; their numeric masks must not be interchanged. The two encodings describe the same abstract quotient.

This is a named audit with independent kernel replay, **not an expected-statement comparison**. It does not formalize the arbitrary ambient-group/distinct-label transfer, the full sharp C4×C2^r theorem, or the 5,824-configuration carry certificate. Those scopes are proved in their respective manuscripts and exact standard-library replay. It is not a second persistent-identity review, a priority decision, or an original solution count.
