import Std

set_option warningAsError true

namespace TiltedPressure47

theorem ratio_numerator (p f j : Rat) :
    p * (f - j) - (1 - p) * (j + 1) = p * f - j - (1 - p) := by
  grind

theorem ratio_denominator (p f j : Rat) (_hp : 0 ≤ p) (hp1 : p ≤ 1)
    (_hf : 0 ≤ f) (hj : p * f ≤ 2 * j) :
    p * (1 - p) * f ≤ 2 * (1 - p) * (j + 1) := by
  have h : p * f ≤ 2 * (j + 1) := by grind
  have hn : 0 ≤ 1 - p := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left h hn
  grind

theorem hazard_integrand (z c p survival den t : Rat)
    (hz : 1 ≤ z) (hp : p * den ≤ c * survival)
    (ht : c * (z - 1) ≤ t) (hs : 0 ≤ survival) :
    (z - 1) * p * den ≤ t * survival := by
  have h1 : 0 ≤ z - 1 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left hp h1
  have h3 := Rat.mul_le_mul_of_nonneg_right ht hs
  grind

theorem gaussian_core (x : Rat) (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    15 * x / 16 ≤ x * (1 - x / 16) := by
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 h0
  grind

#print axioms ratio_numerator
#print axioms ratio_denominator
#print axioms hazard_integrand
#print axioms gaussian_core
end TiltedPressure47
