import Std
import Lean

namespace NeumannEllipseThreshold143

/-
For the planar prolate ellipse with semiaxes 6 and 1, use p=(6,0) and
q±=(858/145, ±24/145). The unit outward normal at q+ is proportional to
(143,144). The chord d=q+-p has length 12*sqrt(5)/145 and makes cosine
145/(sqrt(5)*sqrt(143^2+144^2)) with that normal. The exact squared
comparisons below support rational upper bounds for beta, |d| and cos.
-/

theorem ellipse6_beta_squared_bound :
    (143:Rat)^2 / ((143:Rat)^2 + (144:Rat)^2) < ((71:Rat)/100)^2 := by
  grind

theorem ellipse6_displacement_squared_bound :
    (12:Rat)^2 * 5 / (145:Rat)^2 < ((3:Rat)/16)^2 := by
  grind

theorem ellipse6_chord_cosine_squared_bound :
    (145:Rat)^2 / (5 * ((143:Rat)^2 + (144:Rat)^2)) < ((1:Rat)/3)^2 := by
  grind

/-- The sharper chord estimate leaves a strict rational scalar gap. -/
theorem ellipse6_refined_numeric_gap (c beta d cosine : Rat)
    (hc : (1:Rat)/2 <= c) (hb : beta < (71:Rat)/100)
    (hd : d < (3:Rat)/16) (hcos : cosine < (1:Rat)/3)
    (hcos0 : 0 <= cosine) :
    d*(1+cosine)/2 < c*(1-beta) := by
  have hbeta : (29:Rat)/100 < 1-beta := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hbeta (show (0:Rat) < c by grind)
  have hnonneg : (0:Rat) <= (29:Rat)/100 := by grind
  have hlow := Rat.mul_le_mul_of_nonneg_right hc hnonneg
  have hfactor : 0 < (1:Rat)+cosine := by grind
  have hmul2 := Rat.mul_lt_mul_of_pos_right hd hfactor
  have hmul3 := Rat.mul_lt_mul_of_pos_left hmul2 (show (0:Rat) < (1:Rat)/2 by grind)
  grind

/-- Contradiction with the necessary refined three-normal flux inequality. -/
theorem ellipse6_refined_three_normal_contradiction (c beta d cosine : Rat)
    (hc : (1:Rat)/2 <= c) (hb : beta < (71:Rat)/100)
    (hd : d < (3:Rat)/16) (hcos : cosine < (1:Rat)/3)
    (hcos0 : 0 <= cosine)
    (hnecessary : c*(1-beta) <= d*(1+cosine)/2) : False := by
  have hgap := ellipse6_refined_numeric_gap c beta d cosine hc hb hd hcos hcos0
  grind

/-- Uniform rational form of the angular estimate: kappa < 1/3 when x=4a^2 >= 144. -/
theorem cosine_bound_all_x (x : Rat) (hx : (144:Rat) <= x) :
    9*(x+1)^2 < 5*((x-1)^2+x^2) := by
  have hx0 : (0:Rat) <= x := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hx hx0
  have hpos : (0:Rat) < 116*x-4 := by grind
  grind

#print axioms cosine_bound_all_x
#print axioms ellipse6_beta_squared_bound
#print axioms ellipse6_displacement_squared_bound
#print axioms ellipse6_chord_cosine_squared_bound
#print axioms ellipse6_refined_numeric_gap
#print axioms ellipse6_refined_three_normal_contradiction

end NeumannEllipseThreshold143
