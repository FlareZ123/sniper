import Std
namespace DigitReserve64

theorem charge_identity_when_left_larger (A r a b : Int) :
    (A-1)*b+a = (A-r)*a+r*b+(A-r-1)*(b-a) := by
  have hb : b = a + (b-a) := by omega
  rw [hb]
  simp [Int.sub_mul, Int.mul_sub, Int.mul_add]
  omega

theorem charge_identity_when_right_larger (A r a b : Int) :
    (A-1)*a+b = (A-r)*a+r*b+(r-1)*(a-b) := by
  have ha : a = b + (a-b) := by omega
  rw [ha]
  simp [Int.sub_mul, Int.mul_sub, Int.mul_add]
  omega

-- A nonzero radix digit is bounded by the max/min mixture of its two
-- adjacent endpoint masses. This is the pointwise step behind the sharper
-- binomial-row reserve in the accompanying exact-arithmetic note.
theorem digit_mix_le_max_min (A r a b : Int)
    (_hA : 2 ≤ A) (_hr : 1 ≤ r) (_hrA : r ≤ A - 1) :
    (A-r)*a + r*b ≤ (A-1)*max a b + min a b := by
  by_cases hab : a ≤ b
  · have hpos : 0 ≤ (A-r-1)*(b-a) := Int.mul_nonneg (by omega) (by omega)
    have heq := charge_identity_when_left_larger A r a b
    rw [Int.max_eq_right hab, Int.min_eq_left hab]
    omega
  · have hba : b ≤ a := by omega
    have hpos : 0 ≤ (r-1)*(a-b) := Int.mul_nonneg (by omega) (by omega)
    have heq := charge_identity_when_right_larger A r a b
    rw [Int.max_eq_left hba, Int.min_eq_right hba]
    omega

end DigitReserve64
