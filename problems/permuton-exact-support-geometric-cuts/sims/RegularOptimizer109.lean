import Std

namespace RegularOptimizer109

/-- A scaled rational row-width r does not exceed the column-width c:
    the constant rectangle density with row marginal one has column marginal at most one. -/
theorem filler_column_cap (r c : Nat) (h : r ≤ c) : r * c ≤ c * c :=
  Nat.mul_le_mul_right c h

/-- After lowering the chosen row density by a factor two, at least half the
    prescribed unit marginal remains (all units scaled by 2). -/
theorem half_filler_residual (u : Nat) (h : u ≤ 1) : 1 ≤ 2-u := by omega

/-- Total cross mass at most one eighth leaves at least three eighths
    in each half. Scale the mass denominator by 8. -/
theorem residual_bound (cross : Nat) (h : cross ≤ 1) : 3 ≤ 4-cross := by omega

/-- Deleting a previously known filler mass from the gate observation
    recovers the active mass exactly. -/
theorem recover_active_mass (active filler : Nat) : active+filler-filler = active := by omega

/-- The gate energy gap distinguishes a zero energy from a positive lower bound. -/
theorem energy_gap (energy k : Nat) (hk : 0 < k) (h : energy = 0 ∨ k ≤ energy) :
    (2*energy < k ↔ energy = 0) := by omega

/-- Every residual row with positive slack contributes to a positive product
    on the corresponding half-square. -/
theorem residual_product_pos (r c : Nat) (hr : 0 < r) (hc : 0 < c) : 0 < r*c :=
  Nat.mul_pos hr hc

#print axioms filler_column_cap
#print axioms half_filler_residual
#print axioms residual_bound
#print axioms recover_active_mass
#print axioms energy_gap
#print axioms residual_product_pos
end RegularOptimizer109
