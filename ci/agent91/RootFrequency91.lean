import Std
namespace ScherbakIndependent91

/-- The factor-ratio parametrization preserves the exact reduced discriminant factors. -/
theorem factor_split_product (a b P Q : Int) :
    (a^2 * Q) * (P * b^2) = a^2 * b^2 * P * Q := by
  grind

/-- The exact positive discriminant gap is the squared cross-difference. -/
theorem delta_factor_identity (a e P Q : Int) :
    P^2 * (a + e)^2 - P * Q * a^2 - 2 * a * e * P * Q
      - a^2 * (P - Q) * Q = (P * (a + e) - Q * a)^2 := by
  grind

/-- The reduced root ratio follows by cross-multiplication of the scaled numerator and denominator. -/
theorem root_ratio_cross_multiplication (a e P Q : Int) :
    (2 * a * (P * (a + e) - Q * a)) * Q * (P * (a + e))
      = (2 * (a + e) * (P * (a + e) - Q * a)) * P * (Q * a) := by
  grind

#print axioms factor_split_product
#print axioms delta_factor_identity
#print axioms root_ratio_cross_multiplication

end ScherbakIndependent91
