import Std

/-!
Arithmetic certificates for the shape-L and frame gaps.

All variables are integers.  In particular, the second obstruction uses
the integer dichotomy c = 0 or c >= 1; it is not asserted for rational c.
The statements below contain the stated inequalities/equation themselves,
not an assumed graph classification or an assumed exceptional conclusion.
No graph realization, degree count, adjacency condition, or graph-to-
arithmetic reduction is formalized in this file.

Draft: compilation and standard-kernel replay must pass before these are
reported as checked certificates.
-/

namespace ShapeLGap51

/-- Exact decomposition of the slack in the shape-L inequality. -/
theorem shape_l_slack_identity (k t b : Int) :
    t * (k * (b - 1) - 1) - b * (b - 1) =
      (t - 2) * (k * (b - 1) - 1) +
        2 * (k - 2) + (b - 2) * (2 * k - 1 - b) := by
  grind

/-- The given parameter inequality forces the unique k,t pair (2,2). -/
theorem shape_l_exception (k t b : Int)
    (hk : 2 ≤ k) (ht : 2 ≤ t) (hb : 2 ≤ b) (hbk : b ≤ k + 1)
    (hineq : t * (k * (b - 1) - 1) ≤ b * (b - 1)) :
    k = 2 ∧ t = 2 := by
  have hkb := Int.mul_nonneg
    (show 0 ≤ k - 2 by omega) (show 0 ≤ b - 1 by omega)
  have hA : 1 ≤ k * (b - 1) - 1 := by grind
  have htA := Int.mul_nonneg
    (show 0 ≤ t - 2 by omega)
    (show 0 ≤ (k * (b - 1) - 1) - 1 by omega)
  have hbK := Int.mul_nonneg
    (show 0 ≤ b - 2 by omega) (show 0 ≤ 2 * k - 1 - b by omega)
  have hid := shape_l_slack_identity k t b
  have hlinear : t + 2 * k ≤ 6 := by grind
  constructor <;> omega

/-- With the supplied range, the two possible remaining b values are exact. -/
theorem shape_l_complete_parameters (k t b : Int)
    (hk : 2 ≤ k) (ht : 2 ≤ t) (hb : 2 ≤ b) (hbk : b ≤ k + 1)
    (hineq : t * (k * (b - 1) - 1) ≤ b * (b - 1)) :
    k = 2 ∧ t = 2 ∧ (b = 2 ∨ b = 3) := by
  obtain ⟨hk2, ht2⟩ := shape_l_exception k t b hk ht hb hbk hineq
  exact ⟨hk2, ht2, by omega⟩

theorem frame_gap_identity (k t : Int) :
    (k * t - 1) - 2 * (t - 1) = (k - 2) * t + 1 := by
  grind

theorem frame_margin (k t : Int) (hk : 2 ≤ k) (ht : 2 ≤ t) :
    2 * (t - 1) < k * t - 1 := by
  have hp := Int.mul_nonneg
    (show 0 ≤ k - 2 by omega) (show 0 ≤ t by omega)
  have hid := frame_gap_identity k t
  grind

/-- No nonnegative integer multiple can occupy the strict frame gap. -/
theorem no_frame_solution (k t c : Int)
    (hk : 2 ≤ k) (ht : 2 ≤ t) (hc : 0 ≤ c)
    (heq : c * (k * t - 1) = 2 * (t - 1)) : False := by
  have hm := frame_margin k t hk ht
  by_cases hc0 : c = 0
  · subst c
    simp only [Int.zero_mul] at heq
    omega
  · have hc1 : 1 ≤ c := by omega
    have hA : 0 ≤ k * t - 1 := by omega
    have hp := Int.mul_nonneg (show 0 ≤ c - 1 by omega) hA
    grind

/-- Exact expanded form underlying the preceding integer-multiple argument. -/
theorem frame_multiple_gap_identity (k t c : Int) :
    c * (k * t - 1) - 2 * (t - 1) =
      (c - 1) * (k * t - 1) + (k - 2) * t + 1 := by
  grind

theorem construction_degree (k : Int) :
    (k + 1) * (k - 1) + 1 = k * k := by
  grind

theorem frame_slot_count (k t : Int) :
    (k + 1) * t - t = k * t := by
  grind

#print axioms shape_l_exception
#print axioms shape_l_complete_parameters
#print axioms no_frame_solution
#print axioms construction_degree

end ShapeLGap51
