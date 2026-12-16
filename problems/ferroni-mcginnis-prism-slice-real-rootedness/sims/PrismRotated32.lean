import Std.Tactic

namespace PrismRotated32

-- The nonnegative square underlying the uniform real-part bound on sqrt.
theorem square_identity (x c : Int) :
  (x*x-2*c*x+2)*(x*x-2*c*x+2)-x*x*(x*x-4*c*x+4) = 4*(c*x-1)*(c*x-1) := by grind

-- Twice the ellipse violation, after division by the deficit, factors into
-- two linear radial terms whenever s^2=1+1/D. Cleared-denominator audit.
theorem ellipse_identity (s c r : Int) :
  ((s-c)*(2*r)-1)*((s+c)*(2*r)+1) = 4*(s*s-c*c)*r*r-4*c*r-1 := by grind

theorem complete_square (s c : Int) :
  (s+1)*(s+1)-4*(1+c)*(s-c) = (2*c-(s-1))*(2*c-(s-1)) := by grind

theorem max_c_product (s c : Int) :
  s*s-4*c*(s-c) = (2*c-s)*(2*c-s) := by grind

-- sqrt(2)<36/25 and (3+2 sqrt(2))/48<49/400.
theorem sqrt2_bound : (36:Int)^2 > 2*25^2 := by decide

theorem rational_coefficient_bound : (3*25+2*36)*400 = 49*48*25 := by decide

theorem sqrt_range_constant : 20*7 > 2*(20+49) := by decide

#print axioms square_identity
#print axioms ellipse_identity
#print axioms complete_square
#print axioms max_c_product
#print axioms sqrt2_bound
#print axioms rational_coefficient_bound
#print axioms sqrt_range_constant

end PrismRotated32
