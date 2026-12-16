import Lean
import Std

namespace WeightedExterior5

theorem shifted_variance_gap (mu v : Rat)
    (h : v <= mu * (mu + 1)) :
    0 <= (mu + 1)^2 - (mu + 1) - v := by grind

theorem factorial_moment_gap (mu e2 : Rat)
    (h : e2 - mu <= 2 * mu^2) :
    e2 - mu^2 <= mu * (mu + 1) := by grind

theorem ray_separation (s u c : Rat)
    (_hu : 0 < u) (hs : u < s) (hc : 1 <= u*c) (hcp : 0 < c) : 1 < s*c := by
  have hp := Rat.mul_pos (show 0 < s-u by grind) hcp
  grind

theorem strip_completion_square (a b c u v : Rat) :
    a*(a*u^2 - 2*c*u*v + b*v^2) = (a*u-c*v)^2+(a*b-c^2)*v^2 := by grind

theorem strip_nonnegative (a b c u v : Rat)
    (ha : 0 < a) (hd : c^2 <= a*b)
    (hv : 0 <= v^2) (hsq : 0 <= (a*u-c*v)^2) :
    0 <= a*u^2 - 2*c*u*v + b*v^2 := by
  have hp : 0 <= (a*b-c^2)*v^2 := Rat.mul_nonneg (by grind) hv
  have hi := strip_completion_square a b c u v
  by_cases hn : 0 <= a*u^2 - 2*c*u*v + b*v^2
  · exact hn
  · have hh := Rat.mul_pos ha (show 0 < -(a*u^2 - 2*c*u*v + b*v^2) by grind)
    grind

#print axioms shifted_variance_gap
#print axioms factorial_moment_gap
#print axioms ray_separation
#print axioms strip_completion_square
#print axioms strip_nonnegative
end WeightedExterior5
