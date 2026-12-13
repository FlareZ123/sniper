import Lean

namespace ArchdeaconSevenPointReview50

/-- The finite seven-point lemma and the nonnegative four-divisibility of D
    imply the exact local inequality used in the global averaging. -/
theorem local_seven_point_inequality
    (p D : Nat)
    (hp : p ≤ 28)
    (hD4 : D % 4 = 0)
    (hcompat : 22 ≤ p → D ≤ 8 → p = 26 ∧ D = 8) :
    (8 : Int) * ((p : Int) - 21) ≤ 5 * (D : Int) := by
  by_cases hp21 : p ≤ 21
  · have hleft : (8 : Int) * ((p : Int) - 21) ≤ 0 := by omega
    omega
  · have hp22 : 22 ≤ p := by omega
    by_cases hD8 : D ≤ 8
    · obtain ⟨rfl, rfl⟩ := hcompat hp22 hD8
      decide
    · have hD12 : 12 ≤ D := by omega
      have hR : (8 : Int) * ((p : Int) - 21) ≤ 56 := by omega
      have hL : (60 : Int) ≤ 5 * (D : Int) := by omega
      omega

/-- The two equality profiles are precisely the tight cases of the
    seven-point inequality among the allowed boundary values. -/
theorem equality_profile_is_tight
    (p D : Nat)
    (hp : p ≤ 28)
    (hD4 : D % 4 = 0)
    (hcompat : 22 ≤ p → D ≤ 8 → p = 26 ∧ D = 8)
    (hEq : 5 * (D : Int) = 8 * ((p : Int) - 21)) :
    (p = 21 ∧ D = 0) ∨ (p = 26 ∧ D = 8) := by
  have hineq := local_seven_point_inequality p D hp hD4 hcompat
  by_cases hp21 : p ≤ 21
  · have hD0 : D = 0 := by omega
    have hpEq : p = 21 := by omega
    exact Or.inl ⟨hpEq, hD0⟩
  · have hp22 : 22 ≤ p := by omega
    by_cases hD8 : D ≤ 8
    · obtain ⟨rfl, rfl⟩ := hcompat hp22 hD8
      exact Or.inr ⟨rfl, rfl⟩
    · have hD12 : 12 ≤ D := by omega
      omega

end ArchdeaconSevenPointReview50

#print axioms ArchdeaconSevenPointReview50.local_seven_point_inequality
#print axioms ArchdeaconSevenPointReview50.equality_profile_is_tight
