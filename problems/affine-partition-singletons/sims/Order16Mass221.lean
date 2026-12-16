import Std

namespace Order16Mass221

-- The fixed-axis branch has at most one horizontal block per slice.
theorem fixed_axis_count (k h : Nat) (hh : h ≤ 17)
    (hc : 16 * k + h = 276) : k = 17 ∧ h = 4 := by omega

-- If the central slice has no horizontal block, its residual r contributes
-- to the sum of slice deficits; r+b ≤ 13. Only 272 transversals survive.
theorem nonfixed_axis_count (k r b : Nat) (hk : k ≤ 17)
    (h : 289 = 16 * k + 17 * r + b) (hb : b < 17)
    (hd : r + b ≤ 13) : k = 17 ∧ r = 1 ∧ b = 0 := by omega

-- If L is selected all non-axis line orbits have length 16.
theorem no_axis (k : Nat) : 1 + 16 * k ≠ 276 := by omega

theorem no_central_fixed_line (k h : Nat) (s : Nat)
    (hs : s = 2 ∨ s = 4 ∨ s = 8) (hh : h ≤ 1)
    (hc : s * k + h = 276) : h = 0 ∧ s ≠ 8 := by
  rcases hs with h2 | h4 | h8 <;> subst s <;> omega

-- Exact polynomial-degree budget for the interpolation anchors.
theorem anchor_budget (s e l : Nat) (hs : s = 2 ∨ s = 4)
    (he : e ≤ 8) (hl : l < s) (h : 4 + l ≤ e) :
    (e - 4 - l) / s ≤ (if l = 0 then 4 / s else 4 / s - 1) := by
  rcases hs with h2 | h4 <;> subst s <;>
    by_cases hz : l = 0 <;> simp [hz] <;> omega

#print axioms fixed_axis_count
#print axioms nonfixed_axis_count
#print axioms no_axis
#print axioms no_central_fixed_line
#print axioms anchor_budget
end Order16Mass221
