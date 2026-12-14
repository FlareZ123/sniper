import Std
import Lean

namespace NeumannEllipseThreshold143

/-
The existing three-normal argument for the prolate ellipsoid is valid for
all a >= 4*n. This file isolates the sharper planar endpoint a=8 (n=2).
For p=(8,0) and q±=(2040/257, ±32/257), the positive normal coefficient
is 255/sqrt(255^2+256^2), and the common chord length is 16*sqrt(5)/257.
The following rational inequalities are the exact squared comparisons used
to bound these two positive quantities by 71/100 and 7/50 respectively.
-/

theorem ellipse8_beta_squared_bound :
    (255:Rat)^2 / ((255:Rat)^2 + (256:Rat)^2) < ((71:Rat)/100)^2 := by
  grind

theorem ellipse8_displacement_squared_bound :
    (16:Rat)^2 * 5 / (257:Rat)^2 < ((7:Rat)/50)^2 := by
  grind

/-- The rational scalar gap used by the three-normal obstruction. -/
theorem ellipse8_numeric_gap (c beta d : Rat)
    (hc : (1:Rat)/2 <= c) (hb : beta < (71:Rat)/100)
    (hd : d < (7:Rat)/50) : d < c*(1-beta) := by
  have hbeta : (29:Rat)/100 < 1-beta := by grind
  have hmul := Rat.mul_lt_mul_of_pos_left hbeta (show (0:Rat) < c by grind)
  have hnonneg : (0:Rat) <= (29:Rat)/100 := by grind
  have hlow := Rat.mul_le_mul_of_nonneg_right hc hnonneg
  have hgap : (7:Rat)/50 < (29:Rat)/200 := by grind
  grind

/-- The necessary three-normal flux inequality is incompatible with the
    exact rational endpoint bounds above. -/
theorem ellipse8_three_normal_contradiction (c beta d : Rat)
    (hc : (1:Rat)/2 <= c) (hb : beta < (71:Rat)/100)
    (hd : d < (7:Rat)/50)
    (hnecessary : c*(1-beta) <= d) : False := by
  have hgap := ellipse8_numeric_gap c beta d hc hb hd
  grind

#print axioms ellipse8_beta_squared_bound
#print axioms ellipse8_displacement_squared_bound
#print axioms ellipse8_numeric_gap
#print axioms ellipse8_three_normal_contradiction

end NeumannEllipseThreshold143
