# Agent 89: local Lean replay of the D16 obstruction core

**Status:** Author-level supporting checks, not a full formalization or independent review of the algebraic-group theorem.

**Proof pin:** `6feea3b9b569dfbbd33f148edd58546f88384696` ([manuscript](../results/dihedral-obstruction-agent89.md)).

**Exact inputs:**
- [SpeyerCore.lean](../sims/SpeyerCore.lean), Git blob `1bbf54f04aeb535011d78ed203e3fed0ddc42b07`.
- [SpeyerFinite.lean](../sims/SpeyerFinite.lean), Git blob `c0f9d6b6bc9758b4edd29bcff658feb7ec60d081`.

The two source files were run locally with Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, using only Std:
```sh
lean SpeyerCore.lean
lean SpeyerFinite.lean
```
Both returned exit code zero; no sorry, admitted theorem, unsafe evaluator, or custom axiom.

## Scope of the checks

- `SpeyerCore.noHiddenQuotient` formally proves the full functional contradiction of Case II from the biadditive maps, identities (2)–(4), and explicit regular-line geometry assumptions (surjectivity and finite-kernel rigidity of a nonzero additive regular homomorphism, and connected two-value rigidity). It derives the translation by the reflection coordinate, treats both zero and nonzero commutator pairing, and proves contradiction.
- `SpeyerCore.noCommutativeQuotient` formally proves the irreducible zero-fiber contradiction of Case I from identity (1), the surjectivity of each nonzero pairing slice, and the explicit closed-set/irreducibility hypotheses. The geometric dimension and closed radical statements are established in the prose manuscript, not in this Lean file.
- `SpeyerFinite` checks the literal 16-element multiplication tables for the dihedral, generalized-quaternion and semidihedral groups. The finite universal checks use kernel `decide`, not `native_decide`. They establish associativity, identity, inverse, center, center after central quotient, centralizer of the rotation square, elementary quotient, order-four square, outside square and commutator properties.

## Named axiom audit output

```text
'SpeyerCore.noHiddenQuotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpeyerCore.noCommutativeQuotient' depends on axioms: [propext, Classical.choice, Quot.sound]
'SpeyerFinite.assoc_check' depends on axioms: [propext]
'SpeyerFinite.identity_check' depends on axioms: [propext]
'SpeyerFinite.inverse_check' depends on axioms: [propext, Quot.sound]
'SpeyerFinite.center_check' depends on axioms: [propext]
'SpeyerFinite.center_quotient_check' depends on axioms: [propext]
'SpeyerFinite.centralizer_check' depends on axioms: [propext]
'SpeyerFinite.quotient_klein_check' depends on axioms: [propext]
'SpeyerFinite.r2_square_check' depends on axioms: [propext]
'SpeyerFinite.outside_square_check' depends on axioms: [propext]
'SpeyerFinite.inverse_formula_check' depends on axioms: [propext]
'SpeyerFinite.reflection_comm_check' depends on axioms: [propext]
```

All dependencies are standard Lean axioms. The algebraic-group reduction, central filtration, rational points, dimension of the derived subgroup and of zero fibers, and descent/regularity of the maps remain prose proof obligations for independent reviewers. The proof blob is unchanged.
