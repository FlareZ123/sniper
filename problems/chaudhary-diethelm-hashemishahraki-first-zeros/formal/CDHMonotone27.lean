import Std

namespace CDH27

/-- The convexity argument needs only an affine upper bound. -/
theorem convex_below_one (a b w z : Rat) (ha : a < 1) (hb : b < 1)
    (hw : 0 ≤ w) (hw1 : w ≤ 1) (hz : z ≤ (1-w)*a+w*b) : z < 1 := by
  have hw0 : 0 ≤ 1-w := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt ha) hw0
  have h2 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hb) hw
  by_cases h : w = 0
  · subst w; grind
  · have hp : 0 < w := by grind
    have ht := Rat.mul_lt_mul_of_pos_left hb hp
    grind

/-- A convex function starting below one, then reaching one,
    must be strictly above one at every later point. -/
theorem convex_growth (a b c w : Rat) (ha : a < 1) (hb : 1 ≤ b)
    (hw : 0 < w) (hw1 : w < 1) (hz : b ≤ (1-w)*a+w*c) : 1 < c := by
  apply Classical.byContradiction
  intro hn
  have hc : c ≤ 1 := by grind
  have hwp : 0 < 1-w := by grind
  have h1 := Rat.mul_lt_mul_of_pos_left ha hwp
  have h2 := Rat.mul_le_mul_of_nonneg_left hc (Rat.le_of_lt hw)
  grind

/-- Comparison when the later phase has not passed the cosine minimum. -/
theorem first_lobe_compare (c1 c2 h1 h2 : Rat) (hc : c2 < c1)
    (hh : h2 < h1) (hr : c1+h1=0) : c2+h2 < 0 := by grind

/-- Comparison at the cosine minimum, using convex interpolation. -/
theorem midpoint_compare (a b w z : Rat) (ha : a < 1) (hb : b < 1)
    (hw : 0 ≤ w) (hw1 : w ≤ 1) (hz : z ≤ (1-w)*a+w*b) : -1+z < 0 := by
  have h := convex_below_one a b w z ha hb hw hw1 hz
  grind

/-- Sign of the derivative of alpha*(-sin(pi*alpha)). -/
theorem prefactor_derivative (a p c s : Rat) (ha : 19/12 ≤ a) (hp : 3 ≤ p)
    (hc : 1/4 ≤ c) (hs : -s ≤ 1) : -s-a*p*c < 0 := by
  have hp0 : 0 ≤ p := by grind
  have hc0 : 0 ≤ c := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right ha hp0
  have h2 := Rat.mul_le_mul_of_nonneg_left hp (show 0 ≤ (19/12:Rat) by decide +kernel)
  have h3 : 19/4 ≤ a*p := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hc0
  have h5 := Rat.mul_le_mul_of_nonneg_left hc (show 0 ≤ (19/4:Rat) by decide +kernel)
  grind

/-- Exact rational part of the analytic Jensen lower bound. -/
theorem slope_lower : (157/200:Rat)+(157/50)^3/(((22/7:Rat)^2+2)^2)>1 := by decide +kernel

/-- Monotonicity of the symmetric sum, clearing positive denominators. -/
theorem symmetric_sum_clear (x y : Rat) (hx : 1 ≤ x) (hxy : x ≤ y) :
    (x*x+1)*y ≤ (y*y+1)*x := by
  have hy : 1 ≤ y := by grind
  have hx0 : 0 ≤ x := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left hy hx0
  have hxy1 : 1 ≤ x*y := by grind
  have h := Rat.mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ x*y-1 by grind)
  grind

end CDH27
#print axioms CDH27.convex_below_one
#print axioms CDH27.convex_growth
#print axioms CDH27.first_lobe_compare
#print axioms CDH27.midpoint_compare
#print axioms CDH27.prefactor_derivative
#print axioms CDH27.slope_lower
#print axioms CDH27.symmetric_sum_clear
