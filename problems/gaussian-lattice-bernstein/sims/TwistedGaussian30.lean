import Std

namespace TwistedGaussian30

-- The sign change in a coordinate of the affine Gaussian tube line.
def sign (b : Bool) : Int := if b then -1 else 1

def lineCoord (sig centre t : Int) (b : Bool) : Int :=
  sign b * sig * (t - centre)

theorem same_parameter_gap (sig centre t : Int) (b : Bool) :
    lineCoord sig centre t false - lineCoord sig centre t b =
      if b then 2 * sig * (t - centre) else 0 := by
  cases b <;> simp [lineCoord, sign] <;> grind

theorem translated_offset (sig centre anchor : Int) (b : Bool) :
    lineCoord sig centre anchor b - lineCoord sig centre anchor false =
      if b then 2 * sig * (centre - anchor) else 0 := by
  cases b <;> simp [lineCoord, sign] <;> grind

-- The weighted change of Gaussian mean is independent of the vertex sign.
theorem tilt_sign_square (sig centre : Int) (b : Bool) :
    (sign b * sig) * (- sign b * centre * sig) = - centre * sig^2 := by
  cases b <;> simp [sign] <;> grind

-- Translation of a Gaussian-exponential kernel changes its exponent by
-- anchor/p.  This is the denominator-cleared quadratic identity, with
-- centre = p*lambda and arbitrary t, anchor.
theorem translate_exponent (t anchor centre : Int) :
    -(t-anchor)^2 + 2*centre*(t-anchor) =
      -t^2 + 2*(centre+anchor)*t - anchor^2 - 2*centre*anchor := by
  grind

-- Abstract squared projection estimate: if |a_J dot v|^2 <= S_J |v|^2,
-- and the omitted base mass is at least e, the perpendicular square is
-- at least e times the full square.  Here all quantities are scaled by D.
theorem projection_lower (D e mass normSq dotSq : Int)
    (hn : 0 <= normSq) (hm : mass <= D-e)
    (hc : D*dotSq <= mass*normSq) :
    e*normSq <= D*(normSq-dotSq) := by
  have h1 : mass*normSq <= (D-e)*normSq := Int.mul_le_mul_of_nonneg_right hm hn
  have h2 : (D-e)*normSq = D*normSq-e*normSq := by grind
  have h3 : D*(normSq-dotSq) = D*normSq-D*dotSq := by grind
  omega

-- Finite sign-toggle cancellation for an exponential-polynomial term:
-- after the twist removes the exponential, the remaining polynomial
-- differences commute.  The degree-one case reduces to a constant.
theorem affine_difference (a b t z : Int) :
    (a*(t+z)+b) - (a*(t-z)+b) = 2*a*z := by grind

theorem affine_second_difference (a b t z w : Int) :
    ((a*(t+w+z)+b)-(a*(t+w-z)+b)) -
      ((a*(t-w+z)+b)-(a*(t-w-z)+b)) = 0 := by grind

#print axioms same_parameter_gap
#print axioms translated_offset
#print axioms tilt_sign_square
#print axioms translate_exponent
#print axioms projection_lower
#print axioms affine_difference
#print axioms affine_second_difference
end TwistedGaussian30
