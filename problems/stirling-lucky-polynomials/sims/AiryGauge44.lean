import Std

/-- The area-potential tilt is a telescoping monomial identity.
    Here v and u are bits, h' = h + u - v, encoded without subtraction. -/
theorem gauge_exponent (h h' u v : Nat) (balance : h' + v = h + u) :
    2 * v + h' = u + v + h := by omega

/-- The cooldown subeigenvalue comparison at each height is just
    a mixture estimate with a bounded loss. Integer-scaled form. -/
theorem cooldown_loss (eta D m : Nat) (hm : m <= D-eta) :
    (D-eta)*m <= (D-eta)*(D-eta) := by
  exact Nat.mul_le_mul_left _ hm

/-- A nonnegative weighted tridiagonal row preserves a pointwise lower
    comparison, after clearing denominators. -/
theorem row_comparison (a b c x y z u v w : Nat)
    (hx : x <= u) (hy : y <= v) (hz : z <= w) :
    a*x+b*y+c*z <= a*u+b*v+c*w := by
  exact Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_left _ hx) (Nat.mul_le_mul_left _ hy)) (Nat.mul_le_mul_left _ hz)

/-- Six times the segment norm integral, up to scale, equals twice the
    sum of endpoint squares plus twice their product. -/
theorem interpolation_norm (x y : Int) :
    3 * (x*x+y*y) - (y-x)*(y-x) = 2*(x*x+x*y+y*y) := by
  grind

#print axioms gauge_exponent
#print axioms cooldown_loss
#print axioms row_comparison
#print axioms interpolation_norm
