import Std
namespace HeinzCompression14

-- Scalar Gram determinant identity.
theorem gramDet (a b c d : Rat) :
    (a+b*c^2)*(a*d^2+b) - (a*d+b*c)^2 = a*b*(1-c*d)^2 := by grind

-- Positive-side Taylor majorant at t = 1/10; z = 2v-1.
theorem positiveExpansion (z : Rat) :
    (1-z/10-9*z^2/200)*(2+9*z/5+18*z^2/25) +
    (1-9*z/10-9*z^2/200)*(2+z/5-z^2/50) -
    (4+(1-z)*z^2/4) = z^2*(-9/100+53*z/500-63*z^2/2000) := by grind

theorem positiveBound (z : Rat) (_h0 : 0 <= z) (h1 : z <= 1) :
    -9/100+53*z/500-63*z^2/2000 <= -31/2000 := by
  have h2 : 0 <= (1-z)*(53/500-63*(z+1)/2000) :=
    Rat.mul_nonneg (by grind) (by grind)
  grind

theorem positiveCertificate (z : Rat) (h0 : 0 <= z) (h1 : z <= 1) :
    (1-z/10-9*z^2/200)*(2+9*z/5+18*z^2/25) +
    (1-9*z/10-9*z^2/200)*(2+z/5-z^2/50) <= 4+(1-z)*z^2/4 := by
  have h2 := positiveExpansion z
  have h3 := positiveBound z h0 h1
  have hz : 0 <= z^2 := Rat.pow_nonneg h0
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hz
  have h5 : 0 <= z^2*(31/2000) := Rat.mul_nonneg hz (by grind)
  grind

-- Negative-side Taylor majorant; w = 1-2v.
theorem negativeExpansion (w : Rat) :
    (1+w/10-9*w^2/800)*(2-9*w/5+18*w^2/25+2*w^3/25) +
    (1+9*w/10-9*w^2/800)*(2-w/5-2*w^2/25) -
    (4+(1+w)*w^2/4) = w^2*(-3/200-59*w/400+w^2/1250-9*w^3/10000) := by grind

theorem negativeBound (w : Rat) (h0 : 0 <= w) (h1 : w <= 1) :
    -3/200-59*w/400+w^2/1250-9*w^3/10000 <= -3/200 := by
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  have h3 : 0 <= w^3 := Rat.pow_nonneg h0
  have h4 := Rat.mul_le_mul_of_nonneg_right (show w*w <= w by grind) (show (0:Rat) <= 1/1250 by grind)
  have h5 : 0 <= (59/400-1/1250)*w := Rat.mul_nonneg (by grind) h0
  have h6 : 0 <= (9/10000)*w^3 := Rat.mul_nonneg (by grind) h3
  grind

theorem negativeCertificate (w : Rat) (h0 : 0 <= w) (h1 : w <= 1) :
    (1+w/10-9*w^2/800)*(2-9*w/5+18*w^2/25+2*w^3/25) +
    (1+9*w/10-9*w^2/800)*(2-w/5-2*w^2/25) <= 4+(1+w)*w^2/4 := by
  have h2 := negativeExpansion w
  have h3 := negativeBound w h0 h1
  have hw : 0 <= w^2 := Rat.pow_nonneg h0
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 hw
  have h5 : 0 <= w^2*(3/200) := Rat.mul_nonneg hw (by grind)
  grind

theorem midpoint (x : Rat) :
    4-(2-x)*(1+x)^2=(x-1)^2*(x+2) := by grind

#print axioms gramDet
#print axioms positiveExpansion
#print axioms positiveBound
#print axioms positiveCertificate
#print axioms negativeExpansion
#print axioms negativeBound
#print axioms negativeCertificate
#print axioms midpoint
end HeinzCompression14
