import Std

namespace ActiveSemiprime83

-- The selected odd-order margin after cancellation of the signed contaminant.
theorem large_margin (p : Int) (hp : 37 <= p) :
    3120*p < (p-5)*(2*p-3)*(2*p-4) := by
  have ha : 3*p <= 4*(p-5) := by omega
  have hb : 71 <= 2*p-3 := by omega
  have hc : 70 <= 2*p-4 := by omega
  have hab := Int.mul_le_mul ha hb (by omega : 0 <= (71:Int)) (by omega : 0 <= 4*(p-5))
  have habc := Int.mul_le_mul hab hc (by omega : 0 <= (70:Int)) (Int.mul_nonneg (by omega : 0 <= 4*(p-5)) (by omega : 0 <= 2*p-3))
  have h : 14910*p <= 4*((p-5)*(2*p-3)*(2*p-4)) := by
    have hl : (3*p*71)*70 = 14910*p := by omega
    have hr : (4*(p-5)*(2*p-3))*(2*p-4) = 4*((p-5)*(2*p-3)*(2*p-4)) := by ac_rfl
    rw [hl, hr] at habc
    exact habc
  omega

theorem signed_margin_two (p : Int) (hp : 17 <= p) :
    6*p-4 < (p-2)*(p-5) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 12 <= p-5 by omega) (show 0 <= p-2 by omega)
  omega

theorem signed_margin_three (p : Int) (hp : 17 <= p) :
    9*p-6 < (p-2)*(p-3) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 14 <= p-3 by omega) (show 0 <= p-2 by omega)
  omega

theorem third_quotient_margin (p q : Int) (hp : 421 <= p) (hq : q <= 26*p) :
    32*q < (p-1)*(2*p-7) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 835 <= 2*p-7 by omega) (show 0 <= p-1 by omega)
  omega

theorem third_quotient_small_ratio (p q : Int) (hp : 37 <= p) (hq : 3*q <= p) :
    32*q < (p-1)*(2*p-7) := by
  have h := Int.mul_le_mul_of_nonneg_left (show 67 <= 2*p-7 by omega) (show 0 <= p-1 by omega)
  omega

end ActiveSemiprime83

#print axioms ActiveSemiprime83.large_margin
#print axioms ActiveSemiprime83.signed_margin_two
#print axioms ActiveSemiprime83.signed_margin_three
#print axioms ActiveSemiprime83.third_quotient_margin
#print axioms ActiveSemiprime83.third_quotient_small_ratio
