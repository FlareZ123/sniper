import Std

namespace MidpointTriangleAgent33

-- The two density equations and the sharp dual equality are polynomial
-- identities once the area-ratio equation (6-2*t)*a = 3+t*t holds.
theorem dual_match (a t : Rat)
    (h : (6-2*t)*a = 3+t*t) :
    2*(3-t)*(a+t) = 3+6*t-t*t := by grind

theorem small_side_density (a t : Rat)
    (h : (6-2*t)*a = 3+t*t) :
    2*(3-t)*a - 3 = t*t := by grind

theorem row_overlap (t k : Rat)
    (h : k*(2*t-1) = (1-t)*(1-t)) :
    (1+k)*(2*t-1) = t*t := by grind

theorem tent_area (t : Rat) :
    (t-t*(1-t))*(1-t)*(1-t) = (t*(1-t))*(t*(1-t)) := by grind

theorem threshold_column (m H : Rat)
    (h1 : m*m=2) (h2 : m*H=1) :
    H*(m+2) = m+1 := by grind

-- Polynomial identity used in the sharp lower bound, before normalization.
theorem hinge_tangent (a t u : Rat)
    (h : (6-2*t)*a = 3+t*t) :
    2*(3-t)*(a+u) - (3+6*u-u*u) = (u-t)*(u-t) := by grind

#print axioms dual_match
#print axioms small_side_density
#print axioms row_overlap
#print axioms tent_area
#print axioms threshold_column
#print axioms hinge_tangent
end MidpointTriangleAgent33
