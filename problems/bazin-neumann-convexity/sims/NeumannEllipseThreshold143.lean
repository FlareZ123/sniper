import Std
import Lean

namespace NeumannEllipseThreshold143

/- Exact planar endpoint a=4: p=(4,0), q±=(252/65, ±16/65).
   Their normal vectors are proportional to (63,±64), the chord length is
   8*sqrt(5)/65, and its normal cosine is 65/(sqrt(5)*sqrt(63^2+64^2)). -/

theorem ellipse4_beta_squared_bound :
    (63:Rat)^2 / ((63:Rat)^2 + (64:Rat)^2) < ((71:Rat)/100)^2 := by grind

theorem ellipse4_displacement_squared_bound :
    (8:Rat)^2 * 5 / (65:Rat)^2 < ((7:Rat)/25)^2 := by grind

theorem ellipse4_chord_cosine_squared_bound :
    (65:Rat)^2 / (5 * ((63:Rat)^2 + (64:Rat)^2)) < ((1:Rat)/3)^2 := by grind

theorem ellipse4_jensen_constant_bound :
    ((17:Rat)/25)^2 < (8:Rat)/17 := by grind

/-- The sharper chord estimate leaves a strict rational scalar gap. -/
theorem ellipse4_refined_numeric_gap (c beta d cosine : Rat)
    (hc : (17:Rat)/25 <= c) (hb : beta < (71:Rat)/100)
    (hd : d < (7:Rat)/25) (hcos : cosine < (1:Rat)/3)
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

theorem ellipse4_refined_three_normal_contradiction (c beta d cosine : Rat)
    (hc : (17:Rat)/25 <= c) (hb : beta < (71:Rat)/100)
    (hd : d < (7:Rat)/25) (hcos : cosine < (1:Rat)/3)
    (hcos0 : 0 <= cosine)
    (hnecessary : c*(1-beta) <= d*(1+cosine)/2) : False := by
  have hgap := ellipse4_refined_numeric_gap c beta d cosine hc hb hd hcos hcos0
  grind

/-- Uniform angular estimate: kappa<1/3 whenever x=4a^2>=36. -/
theorem cosine_bound_all_x (x : Rat) (hx : (36:Rat) <= x) :
    9*(x+1)^2 < 5*((x-1)^2+x^2) := by
  have hx0 : (0:Rat) <= x := by grind
  have hmul := Rat.mul_le_mul_of_nonneg_right hx hx0
  have hpos : (0:Rat) < 8*x-4 := by grind
  grind

#print axioms ellipse4_beta_squared_bound
#print axioms ellipse4_displacement_squared_bound
#print axioms ellipse4_chord_cosine_squared_bound
#print axioms ellipse4_jensen_constant_bound
#print axioms ellipse4_refined_numeric_gap
#print axioms ellipse4_refined_three_normal_contradiction
#print axioms cosine_bound_all_x

end NeumannEllipseThreshold143
