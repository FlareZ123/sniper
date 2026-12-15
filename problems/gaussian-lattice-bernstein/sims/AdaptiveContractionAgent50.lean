import Lean

namespace AdaptiveContractionAgent50

def moments (xs : List Nat) : Nat × Nat :=
  let p := xs.foldl (fun a x => a + x^6) 0
  let n := xs.foldl (fun a x => a + x^29) 0
  (p, n)

def momentBound (xs : List Nat) : Prop :=
  let (p, n) := moments xs
  p^29 ≤ xs.length^23 * n^6

theorem profile_1_2 : momentBound [1, 2] := by
  unfold momentBound moments
  decide

theorem profile_1_2_3 : momentBound [1, 2, 3] := by
  unfold momentBound moments
  decide

theorem profile_1_3_7 : momentBound [1, 3, 7] := by
  unfold momentBound moments
  decide

theorem profile_2_5_11_17 : momentBound [2, 5, 11, 17] := by
  unfold momentBound moments
  decide

theorem profile_1_1_1_1_1 : momentBound [1, 1, 1, 1, 1] := by
  unfold momentBound moments
  decide

theorem profile_skew_1_1_1_100 : momentBound [1, 1, 1, 100] := by
  unfold momentBound moments
  decide

/-- Denominator-cleared rational form of the normalized balance:
for positive x=a/b, x^(-alpha)+x^beta >= 1. This is the exact
two-case inequality used in the cutoff-envelope obstruction. -/
theorem rational_cutoff_balance (a b alpha beta : Nat) :
    a^(alpha+beta) + b^(alpha+beta) ≥ a^alpha * b^beta := by
  by_cases hab : a ≤ b
  · have hp : a^alpha ≤ b^alpha := Nat.pow_le_pow_left hab alpha
    have hm : a^alpha * b^beta ≤ b^alpha * b^beta :=
      Nat.mul_le_mul_right (b^beta) hp
    have heq : b^alpha * b^beta = b^(alpha+beta) := by
      rw [← Nat.pow_add]
    omega
  · have hba : b ≤ a := Nat.le_of_not_ge hab
    have hp : b^beta ≤ a^beta := Nat.pow_le_pow_left hba beta
    have hm : a^alpha * b^beta ≤ a^alpha * a^beta :=
      Nat.mul_le_mul_left (a^alpha) hp
    have heq : a^alpha * a^beta = a^(alpha+beta) := by
      rw [← Nat.pow_add]
    omega

end AdaptiveContractionAgent50
