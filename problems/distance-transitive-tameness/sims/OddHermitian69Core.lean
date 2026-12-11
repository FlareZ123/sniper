import Std

namespace OddHermitian69Core

/-- The discriminant formula used for the norm rectangle. -/
theorem discriminant_rewrite (P R m : Int) :
    (P - R - m)^2 - 4 * R * m = (m - P - R)^2 - 4 * P * R := by
  grind

/-- Product of the two test discriminants for target norms g and -g. -/
theorem paired_discriminants_product (U R g : Int) :
    ((U - g)^2 - 4 * R * g) * ((U + g)^2 + 4 * R * g) =
      (U^2 + g^2)^2 - 4 * g^2 * (U + 2 * R)^2 := by
  grind

/-- The two test quadratics in U can have a common level only at -2R. -/
theorem paired_discriminants_difference (U R g : Int) :
    ((U - g)^2 - 4 * R * g) - ((U + g)^2 + 4 * R * g) =
      -4 * g * (U + 2 * R) := by
  grind

/-- The common level is a root precisely under the stated degeneracy equation. -/
theorem common_level_value (R g : Int) :
    ((-2 * R - g)^2 - 4 * R * g) = 4 * R^2 + g^2 := by
  grind

#print axioms discriminant_rewrite
#print axioms paired_discriminants_product
#print axioms paired_discriminants_difference
#print axioms common_level_value

end OddHermitian69Core
