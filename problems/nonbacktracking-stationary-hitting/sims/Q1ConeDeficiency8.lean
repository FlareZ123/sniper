import Std

namespace ConeDeficiency8

/-- Cross-count divisibility after clearing all rational denominators. -/
theorem cross_divisibility (p n d : Nat) (hp : 0 < p)
    (h : p ∣ d*n) : p / Nat.gcd p d ∣ n := by
  have gpos : 0 < Nat.gcd p d := Nat.gcd_pos_of_pos_left d hp
  have heq : Nat.gcd p d * (p / Nat.gcd p d) = p :=
    Nat.mul_div_cancel' (Nat.gcd_dvd_left p d)
  have h' : p ∣ Nat.gcd p d * n := Nat.dvd_gcd_mul_iff_dvd_mul.mpr h
  apply Nat.dvd_of_mul_dvd_mul_left gpos
  simpa only [heq] using h'

/-- A nonnegative weighted sum with a single high-high edge contains two
    positive contributions, contradicting the strict scalar margin. -/
theorem high_edge_margin (T c L z1 z2 other : Rat)
    (hc : 0 < c) (h1 : L <= z1) (h2 : L <= z2)
    (ho : 0 <= other) (hT : T = c*z1+c*z2+other)
    (strict : T < 2*c*L) : False := by
  have h11 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt hc)
  have h22 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.le_of_lt hc)
  grind

/-- The rational final high-column certificate, exact (not float). -/
theorem residual_margin :
  (74566361 : Rat)/8542108575 < 2*(8:Rat)/7*(2548076741/665617773600) := by grind

/-- The residual high-column cross sum has denominator divisible by nine,
    numerator not by three; therefore it cannot have 3-adic valuation >= -1. -/
theorem final_valuation :
    9 ∣ (9863053200 : Nat) ∧ ¬ 3 ∣ (74566361 : Nat) := by decide

#print axioms cross_divisibility
#print axioms high_edge_margin
#print axioms residual_margin
#print axioms final_valuation
end ConeDeficiency8
