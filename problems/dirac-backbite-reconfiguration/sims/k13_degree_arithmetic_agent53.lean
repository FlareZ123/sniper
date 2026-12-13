import Lean

/-- If every added edge can discharge at most two units of degree deficit,
then a deficit of d requires at least ceil(d/2) edges. -/
theorem edges_required_from_deficit (d m : Nat) (h : d <= 2 * m) :
    (d + 1) / 2 <= m := by
  omega

/-- The residual's exact degree deficit is 75, so at least 38 added edges
are needed. -/
theorem k13_required_edges : (75 + 1) / 2 = 38 := by
  decide

/-- An independent-set bound of 31 is incompatible with a
minimum-degree-7 completion of the residual. -/
theorem k13_residual_arithmetic_contradiction (m : Nat)
    (hNeed : 75 <= 2 * m) (hConflict : m <= 31) : False := by
  omega
