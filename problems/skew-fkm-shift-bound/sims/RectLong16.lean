import Std

namespace RectLong16

-- K>=16h^2 implies the relative slope factor (K+h)/(K-h)<=9/8.
theorem slope_ratio (h K : Nat) (hh : 2 ≤ h) (hK : 16*h*h ≤ K) :
    8*(K+h) ≤ 9*(K-h) := by
  have h1 : 2*h ≤ h*h := Nat.mul_le_mul_right h hh
  rw [Nat.mul_assoc] at hK
  omega

-- With c<=9/8, the remaining series ratio is <=1/4.
theorem geometric_ratio (h r : Nat) (hr : 16*h*h ≤ r+1) :
    9*h*h ≤ r+1 := by
  rw [Nat.mul_assoc] at hr ⊢
  omega

theorem majorant_reserve (h : Nat) (hh : 2 ≤ h) : 18 ≤ 32*h := by omega

-- The excess cell count of a b by s rectangle above a maximal chain.
theorem rectangle_excess (b s : Nat) (hb : 2 ≤ b) (hs : 2 ≤ s) :
    b+s ≤ b*s := by
  have h1 : 2*b ≤ s*b := Nat.mul_le_mul_right b hs
  have h2 : 2*s ≤ b*s := Nat.mul_le_mul_right s hb
  rw [Nat.mul_comm s b] at h1
  omega

-- Catalan's consecutive factor is at least two for m>=1.
theorem catalan_ratio (m : Nat) (hm : 1 ≤ m) : 2*(m+2) ≤ 4*m+2 := by omega

theorem two_pow_ge (m : Nat) : m+1 ≤ 2^m := by
  induction m with
  | zero => decide
  | succ m ih => rw [Nat.pow_succ]; omega

-- The upper threshold pays the full h(K-1) interior budget.
theorem mass_budget (h r : Nat) (hr : 16*h*h ≤ r) : 8*h*h ≤ r := by
  rw [Nat.mul_assoc] at hr ⊢
  omega

end RectLong16
#print axioms RectLong16.slope_ratio
#print axioms RectLong16.geometric_ratio
#print axioms RectLong16.majorant_reserve
#print axioms RectLong16.rectangle_excess
#print axioms RectLong16.catalan_ratio
#print axioms RectLong16.two_pow_ge
#print axioms RectLong16.mass_budget
