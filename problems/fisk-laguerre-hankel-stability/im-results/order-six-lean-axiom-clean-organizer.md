# Order-six Lean certificate: axiom-free technical replay

**Scope.** This is an optional proof-engineering companion to [Agent22's original certificate](../sims/FiskOrder6Bulk22.lean), not an independent mathematical review or a new theorem about Laguerre stability. The original source and manuscript remain untouched. The full analytic Riccati, interval-coverage and winding arguments are still separate proof obligations for reviewers.

## Exact evidence and diagnosis

- Original source Git blob `02ec4c5ff7de174b069a651347b658520206a5ba`, at [immutable revision 8ba00aa](https://github.com/FlareZ123/sniper/blob/8ba00aaef8774d8dc245c57224c16128e79f2164/problems/fisk-laguerre-hankel-stability/sims/FiskOrder6Bulk22.lean); locally reconstructed bytes matched that exact blob, SHA-256 `5434c69cc2e1cf19528e7f50ee024c3b89530439516339d4584d008ff2c0e8bf`.
- [Audit run 49021878686](https://github.com/FlareZ123/sniper/actions/runs/49021878686) failed because the declaration names lacked their namespace. [Run 49022167233](https://github.com/FlareZ123/sniper/actions/runs/49022167233) corrected the names and passed compilation, kernel replay and named inspection, but reported `audited-outside-allowlist`: the empty allowlist rejected three standard axioms used by `FiskOrder6Bulk22.second_correction_coefficients`. This was not a failed mathematical computation.
- On the supplied official Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), original compilation and `leanchecker --verbose FiskOrder6Bulk22` passed. `#print axioms` reports no axioms for `bulk_grid`, `riccati_constants`, `elementary_sectors`, `second_correction_row_norm`; `second_correction_coefficients` uses only `propext`, `Classical.choice`, `Quot.sound`.
- Simply replacing `by decide` with six `rfl` leaves did **not** eliminate the dependencies. `trim` and `checkPoly` synthesize integer `BEq` through the standard linear-order package (inspect with `set_option pp.all true in #print ...`); the package carries those standard axioms. `List.getD` independently depends on `propext`. `Int.decEq`, the bare list Boolean equality combinator, and the explicit recursive default lookup need none.

## Clean replay and statement bridge

[Clean standalone module](../sims/FiskOrder6Bulk22CleanNamespace.lean), Git blob `4ad9e2ffb07c763a0d096fef22cff3063f2cc7ad`, SHA-256 `3242981427c679e2bcd37f0f750e46316692303e6af8d4c6faf9975c7d859d9a`, makes exactly three source-level changes: a separate namespace for simultaneous imports, an explicitly local integer `BEq` from `Int.decEq`, and the ordinary three-equation recursive `List.sniperGetD` replacing each original `List.getD` occurrence. All numerical constants, polynomial recurrences, theorem statements (modulo namespaces and equivalent implementation primitives) and proofs are retained. The clean compilation and standard-kernel replay passed; all five fully qualified `FiskOrder6Bulk22Clean.*` certificate declarations report **no axioms**. In particular the 700 grid rows, six polynomial identities and row-norm checks were not weakened.

[Full semantic bridge](../sims/FiskFullBridge.lean), Git blob `0180a6c0681a4fed22238f94d9af3051d6024130`, SHA-256 `1f5bf8c4d7e749d07ce3d5b3aa45fb2cf2cabce7ed9114165d32fcfe4cbde466`, imports the original and the clean module. It proves equality of default lookup and integer Boolean equality for **all** arguments, then equality of each dependent polynomial operation (including recursive powers and Riccati numerator recurrence), and the theorem

```lean
theorem checkPoly_bridge (i j : Nat) :
  FiskOrder6Bulk22Clean.checkPoly i j =
  FiskOrder6Bulk22.checkPoly i j
```

It derives `FiskAxiomCleanup.exact_coefficients`, with exactly the original six-conjunct statement over the **original** `checkPoly` constants, from the clean certificate. The bridge compiled and passed `leanchecker --verbose FiskFullBridge`; its two named final declarations use only the three standard axioms because they refer to the original definitions. The initial direct conversion check by expanding closed polynomial terms timed out; the successful structural bridge avoids that expensive reduction. The bridge is not claimed to be axiom-free; the standalone clean certificate is.

## Reproduce

From the exact three source files in the same directory, using the official Lean binary and bundled checker on PATH:

```sh
export LEAN_PATH="$PWD"
lean -o FiskOrder6Bulk22.olean FiskOrder6Bulk22.lean
lean -o FiskOrder6Bulk22CleanNamespace.olean FiskOrder6Bulk22CleanNamespace.lean
lean -o FiskFullBridge.olean FiskFullBridge.lean
leanchecker --verbose FiskOrder6Bulk22
leanchecker --verbose FiskOrder6Bulk22CleanNamespace
leanchecker --verbose FiskFullBridge
```

Each source contains its own named axiom inspection. The clean module can also be audited standalone with an empty allowlist; use the namespace-qualified names `FiskOrder6Bulk22Clean.bulk_grid`, `FiskOrder6Bulk22Clean.riccati_constants`, `FiskOrder6Bulk22Clean.elementary_sectors`, `FiskOrder6Bulk22Clean.second_correction_coefficients`, `FiskOrder6Bulk22Clean.second_correction_row_norm`. The bridge requires both imports and is a standard-only audit, not an empty-allowlist audit. No local or CI theorem about the full analytic problem is asserted by this companion.

**Review boundary:** this strengthens the reproducibility and exact statement fidelity of the finite certificate. It does not establish that the six polynomial identities encode all analytic obligations, that the C++ interval certificate is exhaustive, or that the original open problem is resolved. No mathematical ACCEPT, status change, issue closure or verified-count increment.
