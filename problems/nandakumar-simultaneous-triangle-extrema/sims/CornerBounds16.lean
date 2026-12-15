import Lean

namespace CornerBounds16

-- Algebra of the exact common-value family. The geometric and
-- trigonometric estimates are separate real-variable arguments.
theorem pair241 : (193/241 : Rat)^2 + (193/241 : Rat)*(286/241 : Rat) + (286/241 : Rat)^2 = 3 := by grind

theorem pair91 : (61/91 : Rat)^2 + (61/91 : Rat)*(118/91 : Rat) + (118/91 : Rat)^2 = 3 := by grind

theorem heron_shape (a b s z : Rat) (hs : s^2 = 1) (hab : a^2+a*b+b^2=3) :
  (1-z*(s*(a+b)))*(1-z*(-s*a))*(1-z*(-s*b)) =
    1-3*z^2-z^3*(s*(a+b)*a*b) := by
  have hsum : (s*(a+b))*(-s*a) + (s*(a+b))*(-s*b) + (-s*a)*(-s*b) = -3 := by grind
  have hprod : (s*(a+b))*(-s*a)*(-s*b) = s*(a+b)*a*b := by grind
  grind

theorem side_product (a b s z t : Rat) (hs : s^2 = 1) (hab : a^2+a*b+b^2=3)
    (hr : 3*z^2+(s*(a+b)*a*b)*z^3=3*t^2) :
    (2+z*s*(a+b))*(2-z*s*a)*(2-z*s*b)=8+3*t^2-9*z^2 := by
  have hsum : (s*(a+b))*(-s*a) + (s*(a+b))*(-s*b) + (-s*a)*(-s*b) = -3 := by grind
  have hprod : (s*(a+b))*(-s*a)*(-s*b) = s*(a+b)*a*b := by grind
  grind

theorem radius_lower_poly (u : Rat) :
  (1-3*u/4)^2 - (1+3*u/4)^2*(1-3*u) = 9*u^2/2+27*u^3/16 := by grind

theorem radius_upper_poly (u : Rat) :
  (1+5*u/6)^2*(1-3*u)-(1-3*u/4)^2 = u*(1/6-701*u/144-25*u^2/12) := by grind

theorem area_target_poly (u : Rat) :
  1-3*u-(1-5*u/6)^4 = u*(1/3-25*u/6+125*u^2/54-625*u^3/1296) := by grind

theorem radius_upper_slack : (0 : Rat) < 1/6-701*(9/400)/144-25*(9/400)^2/12 := by grind

theorem area_target_slack : (0 : Rat) < 1/3-25*(9/400)/6-625*(9/400)^3/1296 := by grind

theorem tau_brackets : (9/10 : Rat)^2*(1+2*(9/10)*(3/20)/3) < 1 ∧
  1 < (11/10 : Rat)^2*(1-2*(11/10)*(3/20)/3) ∧
  2*(11/10 : Rat)^3 < 3*(19/10)/2 := by grind

theorem acute_and_radius : (233/100 : Rat)^2 < 2*(167/100)^2 ∧
  (167/100 : Rat)^2 < 3*(1-3*(3/20)^2) ∧
  8/(4*(167/100 : Rat)) < 6/5 ∧
  (2309/2000 : Rat)^2 < 4/3 ∧
  23/20 < (2309/2000 : Rat)-(6/5)*(3/20)^3 ∧
  (3*2*(11/10 : Rat)^3)/(4*(167/100)) < 6/5 := by grind

theorem chord_center_slack : (23/100 : Rat)^2 < 1/3-2*(3/20)+(3/20)^2 ∧
  (23/100 : Rat)^2 < (23/20)^2-1 ∧
  (6/5+121/100 : Rat)*(6/5)/(46/100) < 32/5 ∧
  (32/5+6/5 : Rat) < 8 := by grind

theorem far_perimeter_slack : (5+48*(3/20) : Rat)-3*100/16 < -5 := by grind

theorem derivative_bounds : (49/100 : Rat)^2 < 1-(2003/2300)^2 ∧
  (2003/1000 : Rat)/(4*(23/20)^3*(49/100)^3) < 3 ∧
  (2003/1000 : Rat)/((23/20)^2*(49/100)) < 16/5 ∧
  (7/4 : Rat)+(3/2)*(2001/1000)^2+(16/5)*(101/100) < 11 ∧
  11+24/1000 < (12 : Rat) := by grind

theorem phase_and_defect_slack :
  (4/5 : Rat) < 193/241 ∧ (59/50 : Rat) < 286/241 ∧
  (173/100 : Rat)*(4/5)-12/1000 > 34/25 ∧
  (173/100 : Rat)*(479/241)-24/1000 > 17/5 ∧
  (630/1000 : Rat)*(17/5) > 44/21 ∧
  (3/2 : Rat)*(3*(34/25))^2 > 21 ∧
  (let a : Rat := (173/100)*(59/50)-12/1000
   let b : Rat := (173/100)-12/1000
   2*(a^2+a*b+b^2)>21) := by grind

theorem near_slack :
  (249/1000 : Rat) < 1/4-(6/5)*(10/1000)/24 ∧
  (287/1000 : Rat) < (173/100)/6-(6/5)^2*(10/1000)/12 ∧
  5+48/1000 < (249/1000 : Rat)*21 ∧
  23/4+30/1000 < (287/1000 : Rat)*21 ∧
  (17/10+8/5 : Rat)*(7/4) > 23/4 ∧
  (17/10+8/5 : Rat)*(1733/1000) < 23/4 := by grind

theorem gap_variance (a b : Rat) :
  2*(a^2+a*b+b^2) - 3*(a+b)^2/2 = (a-b)^2/2 := by grind

theorem ellipse_derivative_numerator (L b A : Rat)
    (h : 4*A^2 = b^2*((L-b)^2-b^2)/4) :
    (-L/2)*b^3+8*A^2 = L*(L-3*b)*b^2/2 := by grind

end CornerBounds16

#print axioms CornerBounds16.pair241
#print axioms CornerBounds16.pair91
#print axioms CornerBounds16.heron_shape
#print axioms CornerBounds16.side_product
#print axioms CornerBounds16.radius_lower_poly
#print axioms CornerBounds16.radius_upper_poly
#print axioms CornerBounds16.area_target_poly
#print axioms CornerBounds16.radius_upper_slack
#print axioms CornerBounds16.area_target_slack
#print axioms CornerBounds16.tau_brackets
#print axioms CornerBounds16.acute_and_radius
#print axioms CornerBounds16.chord_center_slack
#print axioms CornerBounds16.far_perimeter_slack
#print axioms CornerBounds16.derivative_bounds
#print axioms CornerBounds16.phase_and_defect_slack
#print axioms CornerBounds16.near_slack
#print axioms CornerBounds16.gap_variance
#print axioms CornerBounds16.ellipse_derivative_numerator
