import Std

/-! Arithmetic lemmas for the uniform central-sum argument. These certify
its scalar cutoffs and one monotone-ratio inequality, not the analytic
kernel/convexity proof or the full polynomial theorem. -/
namespace ShiftedUniform83

theorem square_lower (t : Nat) (ht : 26 ≤ t) : 676 ≤ t*t :=
  Nat.mul_le_mul ht ht

theorem cubic_thresholds (t : Nat) (ht : 26 ≤ t) :
    216*(t+3) ≤ t*t*t ∧ 216*(t+4) ≤ t*t*t := by
  have h : 676*t ≤ t*t*t := Nat.mul_le_mul_right t (square_lower t ht)
  constructor <;> omega

theorem quadratic_thresholds (t : Nat) (ht : 26 ≤ t) :
    360*(t+3) ≤ t*t*(t+1) ∧
    432*(t+4) ≤ t*t*(t+1) ∧
    576*(t+4) ≤ t*t*(t+1) ∧
    528*(t+5) ≤ t*t*(t+1) ∧
    192*(t+4) ≤ t*t*(t+1) := by
  have h : 676*(t+1) ≤ t*t*(t+1) := Nat.mul_le_mul_right (t+1) (square_lower t ht)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> omega

theorem monotone_ratio_first (m t : Nat) (ht : 6 ≤ t) :
    (m+2)*(m+3) ≤ (m+1)*(m+t) := by
  calc
    (m+2)*(m+3) ≤ (m+1)*(m+6) := by
      simp only [Nat.add_mul, Nat.mul_add]
      omega
    _ ≤ (m+1)*(m+t) := Nat.mul_le_mul_left (m+1) (by omega)

theorem monotone_ratio_second (z : Nat) :
    z*(z+3) ≤ (z+1)*(z+2) := by
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem monotone_ratio_full (m t : Nat) (ht : 6 ≤ t) :
    (m+2)*(m+3)*(m+t+3) ≤ (m+1)*(m+t+1)*(m+t+2) := by
  calc
    (m+2)*(m+3)*(m+t+3) ≤ (m+1)*(m+t)*(m+t+3) :=
      Nat.mul_le_mul_right (m+t+3) (monotone_ratio_first m t ht)
    _ = (m+1)*((m+t)*(m+t+3)) := Nat.mul_assoc ..
    _ ≤ (m+1)*((m+t+1)*(m+t+2)) :=
      Nat.mul_le_mul_left (m+1) (monotone_ratio_second (m+t))
    _ = (m+1)*(m+t+1)*(m+t+2) := (Nat.mul_assoc ..).symm

theorem small_center_threshold (t : Nat) (ht : 26 ≤ t) : 48 ≤ 2*t := by omega

theorem reciprocal_sum : 3*420 ≤ 2*(210+140+105+84+70+60) := by decide

#print axioms cubic_thresholds
#print axioms quadratic_thresholds
#print axioms monotone_ratio_full
#print axioms small_center_threshold
#print axioms reciprocal_sum
end ShiftedUniform83
