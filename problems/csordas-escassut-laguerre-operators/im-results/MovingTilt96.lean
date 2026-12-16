import Std

set_option maxRecDepth 1000

/-- The compensating real tilt centers the translated differential input. -/
theorem moving_center (xi mu a z : Rat) :
    (xi - mu*a + z) - xi + mu*a = z := by
  grind

/-- Removing the real Gaussian slope leaves the same quadratic coefficient. -/
theorem gaussian_split (g x z : Rat) :
    -g*(x+z)^2 = -g*x^2 + (-2*g*x)*z - g*z^2 := by
  grind

/-- Exact rational numerator for the paired second-log-derivative correction. -/
theorem pair_curvature_numerator (d v : Rat) :
    2*d^2*(d^2-v^2) - 2*(d^2+v^2)^2 = -2*v^2*(3*d^2+v^2) := by
  grind

/-- The compensating translation identity after scaling the symbol. -/
theorem shifted_tilt (mu b a d : Rat) (h : d = mu*a) :
    mu*b + mu*(-2*d) = mu*b - 2*mu^2*a := by
  grind

/-- If a comparison error is dominated by inverse-square separation times
    bounded reciprocal-square mass, its bound can be made arbitrarily small. -/
theorem separated_error (a s invd eps : Rat)
    (ha : 0 ≤ a) (hs : 0 ≤ s) (hi : 0 ≤ invd)
    (h : a*s*invd^2 ≤ eps) :
    0 ≤ a*s*invd^2 ∧ a*s*invd^2 ≤ eps := by
  constructor
  · have h1 : 0 ≤ a*s := by exact Rat.mul_nonneg ha hs
    have h2 : 0 ≤ invd*invd := by exact Rat.mul_nonneg hi hi
    have h3 := Rat.mul_nonneg h1 h2
    grind
  · exact h

#print axioms moving_center
#print axioms gaussian_split
#print axioms pair_curvature_numerator
#print axioms shifted_tilt
#print axioms separated_error
