# Agent41 independent Lean formalization: five finite obstructions and universal reductions

6 December 2026. Supplements the already internally verified explicit positivity answer of Cooper–Hyatt Q2 (A45+B41); no additional original count. The precise proof here uses determinant-zero collinearity, not ordinary free-line collinearity in arbitrary rings.

## Replay

Source: [CyclicFiniteAgent41.lean](../sims/CyclicFiniteAgent41.lean), exact Git blob `9bbe76ab43f19997c04406096d0512da24cbad29`. Locally checked unmodified in Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only, with `lean CyclicFiniteAgent41.lean`. Wall time 341.24 s; process exited 0. No sorry or unproved algorithm correctness assumptions. Minor unused-variable and deprecation warnings only.

The file states `Arc f` for an arbitrary function `f : Fin n → Fin n`; `arc_iff` proves equivalence to the exact condition that the integer determinant is nonzero modulo n for every triple with distinct first coordinates. Thus exclusion covers permutations as a special case. The normalization subtracts the affine function interpolating f(0),f(1) from f; `norm_det` gives determinant equality modulo n, `norm_arc` transfers the predicate, and normalized endpoints are both zero. `restrictSlice_arc` gives the slice x ↦ a+m*x of the modulus m*d graph, reducing y modulo d; injection and the exact determinant scaling identity are proved. `divisor_obstruction` proves propagation to every positive multiple of d, without coprimality hypotheses.

Two search implementations are included. A finite list-domain branch-and-prune search has a completeness theorem, and the faster implementation uses packed Nat bit masks, a proved lookup table of allowed congruence values, and minimum-domain ordering. The mask correctness lemma and `maskSearch_complete` ensure that every possible arc survives pruning; an empty domain rejects only an impossible branch. The search fuel is the number of unassigned abscissae, and induction accounts for every possible extension. The formal theorem needed for UNSAT is completeness, not soundness of any alleged SAT output.

## Actual declaration audit

- `CyclicFinite.noArc9`: no function graph modulo 9. Pure kernel reduction (`decide`), standard axioms only.
- `CyclicFinite.noArc10`, `noArc14`, `noArc16`, `noArc24`: no function graphs modulo the indicated moduli. Proved from the verified generic search completeness and an exact compiled Boolean evaluation (`native_decide`).
- `CyclicFinite.divisor_obstruction`, `norm_det`, `maskSearch_complete`: standard axioms only; general symbolic proofs.

```
'CyclicFinite.noArc9' depends on axioms: [propext, Classical.choice, Quot.sound]
'CyclicFinite.noArc10' depends on axioms: [propext, Classical.choice, Quot.sound, noNorm10._native.native_decide.ax_1_1]
'CyclicFinite.noArc14' depends on axioms: [propext, Classical.choice, Quot.sound, noNorm14._native.native_decide.ax_1_1]
'CyclicFinite.noArc16' depends on axioms: [propext, Classical.choice, Quot.sound, noNorm16._native.native_decide.ax_1_1]
'CyclicFinite.noArc24' depends on axioms: [propext, Classical.choice, Quot.sound, noNorm24._native.native_decide.ax_1_1]
'CyclicFinite.divisor_obstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'CyclicFinite.norm_det' depends on axioms: [propext, Classical.choice, Quot.sound]
'CyclicFinite.maskSearch_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The four larger evaluations trust Lean's compiler/runtime bridge, explicitly exposed by the native-decision axioms. They are **not kernel-only certificates**. The all-n Segre, character-rigidity, tangent-counting and conic parts of the manuscript are independently analytically reviewed but not formalized here. This source formalizes every finite exclusion in the classification plus the universal divisor reduction. The original C++ and independent fixed-order computations remain separate exact checks. The positivity theorem was already counted once; exact general composite minima remain open.
