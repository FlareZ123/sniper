import Std

namespace Agent130Gaussian

-- Rational arithmetic underlying the analytic pointwise frequency estimate.
theorem capped_product_bound (t L T : Rat) (ht : 0 < t)
    (hL : 0 ≤ L) (hT : T ≤ L) (hdecay : t * (t * T) ≤ (L * L) * L) :
    t * T ≤ L * L := by
  rcases (Rat.le_total (a := t) (b := L)) with h | h
  · calc
      t * T ≤ t * L := Rat.mul_le_mul_of_nonneg_left hT (Rat.le_of_lt ht)
      _ ≤ L * L := Rat.mul_le_mul_of_nonneg_right h hL
  · apply Rat.le_of_mul_le_mul_left _ ht
    calc
      t * (t * T) ≤ (L * L) * L := hdecay
      _ = L * (L * L) := Rat.mul_comm _ _
      _ ≤ t * (L * L) := Rat.mul_le_mul_of_nonneg_right h (Rat.mul_nonneg hL hL)

-- Cross-multiplied integer certificates of the positive-denominator constants.
-- Kernel reduction, not native_decide.
theorem a36_constants :
    17 * 3 < (64 : Nat) ∧ 9 * 3 < 2 * 8 * 2 ∧
    4 * (50 + 8) < 8 * 50 ∧ 32 * 3 < 4 * 27 ∧
    4 * 10 * 2 < 3 * 31 ∧
    2 * (32 * 100 - 100 - 32) > 32 * 100 := by decide

theorem parabola_constants :
    13 * 4 < (64 : Nat) ∧ 9 * 5 = 3 * 15 ∧
    16 * 3 * 25 = 16 * 15 * 5 ∧ 16 * 3 < 2 * 25 ∧
    45 < 49 ∧
    2 * (512 * 100 - 3 * 100 - 512) > 512 * 100 ∧
    9 - 4 = 5 ∧ 8 * 64 = 512 ∧
    4 * 8 * 8 * 8 = 2048 ∧ 8192 * 2048 = 16777216 := by decide

theorem remainder_base : 200 * 2^16 < (3 : Nat)^16 := by decide

theorem lattice_denominators (H j : Nat) :
    (65536 * H^3) * j = (256 * H) * (256 * H^2 * j) ∧
    16 * (16 * H^2) = 256 * H^2 := by
  constructor <;> simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  · ac_rfl
  · rw [← Nat.mul_assoc]

#print axioms capped_product_bound
#print axioms a36_constants
#print axioms parabola_constants
#print axioms remainder_base
#print axioms lattice_denominators
end Agent130Gaussian
