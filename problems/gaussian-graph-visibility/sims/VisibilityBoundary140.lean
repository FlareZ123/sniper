import Std

namespace VisibilityBoundary140

-- Rational polynomial model for the rescaled cubic near a tangency.
-- The real-variable limit and integration are supplied in the manuscript.
def cubic (u : Rat) : Rat := 3*u-u*u*u

theorem cubic_difference (u v : Rat) :
    cubic v - cubic u = (v-u)*(3-(v*v+v*u+u*u)) := by
  unfold cubic
  grind

theorem cubic_other_root (u v : Rat) (hne : v ≠ u) (h : cubic v = cubic u) :
    v*v+v*u+u*u = 3 := by
  have hf := cubic_difference u v
  rw [h, Rat.sub_self] at hf
  have hne' : v-u ≠ 0 := by grind
  have hz : (v-u)*(3-(v*v+v*u+u*u)) = 0 := hf.symm
  grind

theorem quadratic_discriminant (u v : Rat) (h : v*v+v*u+u*u = 3) :
    (2*v+u)*(2*v+u) = 12-3*u*u := by
  grind

-- Which sign of the quadratic square-root corresponds to the first
-- later crossing on the increasing branch of the cubic?
theorem increasing_branch_sign (u v : Rat) (hu0 : -2 < u) (hu1 : u < -1)
    (_hv0 : -1 < v) (hv1 : v < 1) (h : v*v+v*u+u*u = 3) :
    2*v+u < 0 := by
  by_cases hsign : 2*v+u < 0
  · exact hsign
  exfalso
  have hp1 : 0 < 1-v := by grind
  have hp2 : 0 < 1+v+u := by grind
  have hp := Rat.mul_pos hp1 hp2
  have hn1 : 0 < u+2 := by grind
  have hn2 : 0 < 1-u := by grind
  have hn := Rat.mul_pos hn1 hn2
  have heq : (1-v)*(1+v+u)+(u+2)*(1-u) = 0 := by grind
  grind

-- The other crossing is on the decreasing branch after the maximum.
theorem decreasing_branch_sign (u v : Rat) (hu : -1 < u) (hv : 1 < v) :
    0 < 2*v+u := by grind

-- Formula for the lag in terms of the signed discriminant root.
theorem lag_identity (u v : Rat) :
    2*(v-u) = (2*v+u)-3*u := by grind

-- Exact symbolic cancellation in the elementary integral, with p and r
-- representing pi and sqrt(3). The polynomial identity itself does not
-- assume the existence of a rational square root of three.
theorem lag_integral_algebra (p r : Rat) :
    9/4+r/2*(3*(r/2+p/3)-p) = 9/4+3*r*r/4 := by grind

theorem lag_integral_value : (9 : Rat)/4+3*3/4 = 9/2 := by decide +kernel

theorem steep_angle_constant : (1 : Rat)/4*(9/2)*2/2 = 9/8 := by decide +kernel

#print axioms cubic_difference
#print axioms cubic_other_root
#print axioms quadratic_discriminant
#print axioms increasing_branch_sign
#print axioms decreasing_branch_sign
#print axioms lag_identity
#print axioms lag_integral_algebra
#print axioms lag_integral_value
#print axioms steep_angle_constant
end VisibilityBoundary140
