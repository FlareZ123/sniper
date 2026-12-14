import Lean

/-- The assumptions of A36's committed principal_mark_count_bound
    do not imply its conclusion. This is a concrete kernel-checked
    countermodel to that standalone declaration. -/
theorem principal_mark_count_counterexample :
  let E : Nat := 0
  let Q : Nat := 0
  let A : Nat := 5
  let h : Nat := 0
  let P : Nat := 1
  let Z : Nat := 0
  h <= E ∧
  A <= 3 * Q + 3 * h + 2 * (E + 2 * (P + Z)) + 2 * E + 1 ∧
  ¬ (A <= 3 * Q + 11 * E + 4 * (E / 2) + 1) := by
  omega
