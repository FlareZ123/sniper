import Std
open scoped Classical

-- Algebra behind the three-support obstruction after clearing denominators.
theorem race_cross_poly (a b c t : Int) :
  (a+b)*(a+c)*(a+t)*(a+b+c+t) - a*(a+b+c)*(a+b+t)*(a+c+t)
  = b*c*t*(2*a+b+c+t) := by grind

-- Numerator identity behind the equal-size lower bound.
theorem equal_race_cross_poly (r t : Int) :
  4*(r+t)*(3*r+t) - 3*(2*r+t)*(2*r+t) = t*(4*r+t) := by grind

theorem lower_gap_poly (r t : Int) :
  (4*r+t)*(r+t) - (2*r+t)*(2*r+t) = r*t := by grind

#print axioms race_cross_poly
#print axioms equal_race_cross_poly
#print axioms lower_gap_poly

theorem race_cross_pos (a b c t : Int) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (ht : 0 < t) :
  0 < (a+b)*(a+c)*(a+t)*(a+b+c+t) - a*(a+b+c)*(a+b+t)*(a+c+t) := by
  rw [race_cross_poly]
  exact Int.mul_pos (Int.mul_pos (Int.mul_pos hb hc) ht) (by omega)

theorem rectangle_poly (a b c d : Int) :
    (a+b)*(c+d)-(a+d)*(c+b) = (a-c)*(d-b) := by grind

#print axioms race_cross_pos
#print axioms rectangle_poly
