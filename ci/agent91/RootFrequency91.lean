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

/-- Clearing the factor-ratio denominator gives the reduced root numerator. -/
theorem numerator_factor_identity (a e P Q : Int) :
    2 * a * e * P + 2 * a^2 * (P - Q)
      = 2 * a * (P * (a + e) - Q * a) := by
  grind

/-- Clearing the common root denominator gives its exact scaled denominator. -/
theorem denominator_factor_identity (a e P Q : Int) :
    2 * a * e * P * Q + 2 * a^2 * (P - Q) * Q
      + 2 * (P * (a + e) - Q * a)^2
      = 2 * (a + e) * (P * (a + e) - Q * a) * P := by
  grind

/-- The reduced root ratio follows by cross-multiplication of the scaled numerator and denominator. -/
theorem root_ratio_cross_multiplication (a e P Q : Int) :
    (2 * a * (P * (a + e) - Q * a)) * Q * (P * (a + e))
      = (2 * (a + e) * (P * (a + e) - Q * a)) * P * (Q * a) := by
  grind

#print axioms factor_split_product
#print axioms delta_factor_identity
#print axioms numerator_factor_identity
#print axioms denominator_factor_identity
#print axioms root_ratio_cross_multiplication

/-- If m is idempotent modulo n, the corresponding CRT root is exact. -/
theorem idempotent_root_factor (n k e m l : Int)
    (hm : m*m - m = n*l) :
    (n*k - e*m)*(n*k + e*(1-m)) =
      n*(n*k*k + e*k*(1-2*m) - e*e*l) := by
  grind

/-- With e invertible modulo n, the corresponding CRT root forces idempotence. -/
theorem root_implies_idempotent (n k u e m l k2 : Int)
    (hroot : (n*k-e*m)*(n*k+e*(1-m)) = n*l)
    (hinv : e*u = 1+n*k2) :
    m*m-m = n*(u*u*(l - n*k*k - e*k*(1-2*m)) - (2*k2+n*k2*k2)*(m*m-m)) := by
  grind

end ScherbakIndependent91
