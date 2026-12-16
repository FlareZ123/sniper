import Std
import Lean

namespace NeumannEllipse96

-- Exact coordinates of q on the ellipse with semiaxes 10 and 1.
theorem point_on_ellipse : ((3990 : Rat) / 401 / 10)^2 + (40 / 401)^2 = 1 := by
  grind

theorem normal_ratio : (3990 : Rat) / 401 / 100 * 4010 = 399 ∧
    (40 : Rat) / 401 * 4010 = 400 := by
  grind

theorem displacement_sq : ((3990 : Rat) / 401 - 10)^2 + (40 / 401)^2 = 2000 / 160801 := by
  grind

theorem small_displacement_sq : (2000 : Rat) / 160801 < (1/8)^2 := by
  grind

theorem small_normal_component_sq : (399 : Rat)^2 / (399^2 + 400^2) < (3/4)^2 := by
  grind

-- The two symmetric normal measurements cancel the unknown tangential gradient.
theorem normal_sum_identity (gx gy c beta gamma : Rat)
    (hg : gx = c) : (c - (beta*gx+gamma*gy)) + (c - (beta*gx-gamma*gy)) =
      2*c*(1-beta) := by grind

-- Scalar endpoint of the geometric contradiction, valid for any c,beta,d
-- satisfying the indicated rational bounds.
theorem three_normal_obstruction (c beta ePlus eMinus d : Rat)
    (hc : 1/2 ≤ c) (hb : beta < 3/4) (hd : d < 1/8)
    (hp : ePlus ≤ d) (hm : eMinus ≤ d)
    (hflux : ePlus + eMinus = 2*c*(1-beta)) : False := by
  have h1 : 0 ≤ c := by grind
  have h2 : (1/4 : Rat) < 1-beta := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left (show (1/4 : Rat) ≤ 1-beta by grind) h1
  have h4 := Rat.mul_le_mul_of_nonneg_right hc (show (0 : Rat) ≤ 1/4 by grind)
  grind

-- A bounded pole order less than two permits at most one pole per corner;
-- four turns at least pi/2 exhaust the turn sum.  This scalar check is the
-- numerical budget, not the analytic reflection argument.
theorem four_turns_exhaust (t1 t2 t3 t4 rem : Rat)
    (h1 : 1/2 ≤ t1) (h2 : 1/2 ≤ t2) (h3 : 1/2 ≤ t3) (h4 : 1/2 ≤ t4)
    (hr : 0 ≤ rem) (hs : t1+t2+t3+t4+rem=2) :
    t1=1/2 ∧ t2=1/2 ∧ t3=1/2 ∧ t4=1/2 ∧ rem=0 := by grind

#print axioms point_on_ellipse
#print axioms normal_ratio
#print axioms displacement_sq
#print axioms small_displacement_sq
#print axioms small_normal_component_sq
#print axioms normal_sum_identity
#print axioms three_normal_obstruction
#print axioms four_turns_exhaust

end NeumannEllipse96
