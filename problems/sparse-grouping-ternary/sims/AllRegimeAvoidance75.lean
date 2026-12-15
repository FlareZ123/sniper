import Std

namespace AllRegimeAvoidance75

-- Exact arithmetic interface. The full measure/tree argument is in the manuscript.
theorem cube_bias (h : Rat) (h0 : 0 ≤ h) (h1 : h ≤ 1/40) :
    (1+h)^3 ≤ 1+4*h := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  have hh : 0 ≤ h*h := Rat.mul_nonneg h0 h0
  have h3 := Rat.mul_le_mul_of_nonneg_right h1 hh
  grind

theorem ratio_budget (h : Rat) (h0 : 0 ≤ h) (h1 : h ≤ 1/40) :
    (1+4*h)^2 ≤ (1+16*h)*(1-5*h) := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  grind

theorem ratio_denominator (h : Rat) (h0 : 0 ≤ h) (h1 : h ≤ 1/40) :
    4*h*(1+4*h) ≤ 5*h := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  grind

theorem prefix_budget (h p x y : Rat) (h0 : 0 ≤ h) (hp : 0 ≤ p)
    (hp1 : p ≤ 1/2) (hx : x ≤ h) (hy : y ≤ 2*h) : x+p*y ≤ 2*h := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hy hp
  have h2 := Rat.mul_le_mul_of_nonneg_right hp1 (show 0 ≤ 2*h by grind)
  grind

theorem near_one_affinity (t : Rat) (h0 : 0 ≤ t) (h1 : t ≤ 1/3840) :
    (31:Rat)/32 ≤ 1-460800*t^2 := by
  have h := Rat.mul_le_mul_of_nonneg_right h1 h0
  grind

theorem overlap_budget (m t s x y z a b : Rat)
    (hx : x ≤ 4*t*s) (hy : y ≤ 4*t*s) (hz : z ≤ 4*t*s)
    (ha : m*a ≤ 16*t*s) (hb : m*b ≤ 32*t*s) :
    2*(x+y+z+m*a+m*b) ≤ 120*t*s := by grind

theorem leaf_budget : (1:Rat)/128 ≤ (1/5)*(9/20)^3/2 := by grind

theorem six_power_span (m b : Nat) (hb : b = 6*m+3) :
    6*m*b+2 < b*b := by
  have h : b*b = 6*m*b+3*b := by
    calc
      b*b = (6*m+3)*b := by conv => lhs; lhs; rw [hb]
      _ = 6*m*b+3*b := by rw [Nat.add_mul]
  omega

theorem prefix_span (m b : Nat) (hb : b = m+3) : m*b+2 < b*b := by
  have h : b*b = m*b+3*b := by
    calc
      b*b = (m+3)*b := by conv => lhs; lhs; rw [hb]
      _ = m*b+3*b := by rw [Nat.add_mul]
  omega

#print axioms cube_bias
#print axioms ratio_budget
#print axioms ratio_denominator
#print axioms prefix_budget
#print axioms near_one_affinity
#print axioms overlap_budget
#print axioms leaf_budget
#print axioms six_power_span
#print axioms prefix_span
end AllRegimeAvoidance75
