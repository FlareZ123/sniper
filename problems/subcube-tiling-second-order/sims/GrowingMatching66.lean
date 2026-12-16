import Std

namespace GrowingMatching66

-- Exact scalar sublemmas for the growing-activity cavity argument.
-- These are not a formalization of the probability or asymptotic estimates.
theorem fixed_interval_width (a b z eta : Rat)
    (ha : 1-a = z*a*b) (hb : 1-b = z*(1-eta)*a*b) :
    b-a = eta*(1-a) := by grind

theorem mobius_fixed_point_factor (p q u v t a : Rat)
    (ha : p+q*a = a*(u+v*a)) :
    p+q*t-a*(u+v*t) = (q-a*v)*(t-a) := by grind

theorem mobius_lower_derivative_numerator (a b z eta : Rat)
    (ha : 1-a = z*a*b) (hb : 1-b = z*(1-eta)*a*b) :
    (1-a)*(1-b) = z*z*(1-eta)*a*a*b*b := by grind

theorem mobius_cross_factor (a b c ap : Rat)
    (h : 1-b = c*a*b) (hn : c*a*ap = -1) :
    (1-b)*(1-ap) = 1 := by grind

theorem contraction_bound (a b r : Rat)
    (ha : 0 <= a) (hb : b <= 1) (hr : r <= b) :
    (1-a)*(1-b) <= 1-r := by
  have hnon : 0 <= 1-b := by grind
  have hone : 1-a <= 1 := by grind
  have h := Rat.mul_le_mul_of_nonneg_right hone hnon
  grind

theorem log_parent_reciprocal_lower (r z : Rat)
    (hz : r+z*r*r = 1) :
    r*(1+2*z*r) = 2-r := by grind

theorem deficit_count_product (l : Nat) :
    (l*(l-1))*((l+1)*l) = l*l*(l-1)*(l+1) := by grind

#print axioms fixed_interval_width
#print axioms mobius_fixed_point_factor
#print axioms mobius_lower_derivative_numerator
#print axioms mobius_cross_factor
#print axioms contraction_bound
#print axioms log_parent_reciprocal_lower
#print axioms deficit_count_product

end GrowingMatching66
