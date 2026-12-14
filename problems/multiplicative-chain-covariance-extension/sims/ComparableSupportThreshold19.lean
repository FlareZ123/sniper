import Lean

namespace ComparableSupportThreshold19

theorem square_nonneg (x : Rat) : 0 ≤ x * x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hx : x ≤ 0 := by
      rcases Rat.le_total (a := x) (b := 0) with hle | hge
      · exact hle
      · exact False.elim (h hge)
    have hn : 0 ≤ -x := by
      have hh := (Rat.neg_le_neg_iff (a := 0) (b := x)).2 hx
      simpa using hh
    have hp := Rat.mul_nonneg hn hn
    grind

theorem shifted_square_bound (x : Rat) (hlo : -4 ≤ x) (hhi : x ≤ 4) :
    (x - 1) * (x - 1) ≤ 25 := by
  have h1 : 0 ≤ 6 - x := by grind
  have h2 : 0 ≤ 4 + x := by grind
  have hp := Rat.mul_nonneg h1 h2
  grind

theorem density_domination (t x : Rat) (ht0 : 0 ≤ t) (ht : t ≤ 8)
    (hlo : -4 ≤ x) (hhi : x ≤ 4) :
    0 ≤ t * ((x + 1) * (x + 1)) ∧
    0 ≤ 200 - t * ((x - 1) * (x - 1)) := by
  constructor
  · have hs := square_nonneg (x + 1)
    exact Rat.mul_nonneg ht0 hs
  · have hs := shifted_square_bound x hlo hhi
    have hm := Rat.mul_le_mul_of_nonneg_left hs ht0
    have h200 : 25 * t ≤ 200 := by grind
    grind

theorem marginal_density_positive (t x : Rat) (ht0 : 0 ≤ t) (ht : t ≤ 8)
    (hlo : -4 ≤ x) :
    36 ≤ 100 + 2 * t * x := by
  have hm := Rat.mul_le_mul_of_nonneg_left hlo (by grind : 0 ≤ 2 * t)
  have ht' : 8 * t ≤ 64 := by
    have h := Rat.mul_le_mul_of_nonneg_left ht (by decide : 0 ≤ (8 : Rat))
    grind
  grind

theorem endpoint_parameter_feasible (t : Rat) (ht : t ≤ 8) :
    -100 + 9 * t ≤ 100 - 16 * t := by
  grind

#print axioms square_nonneg
#print axioms shifted_square_bound
#print axioms density_domination
#print axioms marginal_density_positive
#print axioms endpoint_parameter_feasible

end ComparableSupportThreshold19
