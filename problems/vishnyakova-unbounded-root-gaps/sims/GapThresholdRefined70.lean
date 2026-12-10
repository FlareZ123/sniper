import Std

namespace GapThresholdRefined70

-- All identities are over integers with denominators cleared. They are
-- the polynomial equalities used in the real asymptotic calculation.

theorem cusp_factorization (B g y : Int) :
    -B*y^3 + 3*B*g^2*y - 2*B*g^3 = -B*(y-g)^2*(y+2*g) := by grind

theorem shifted_cusp_factorization (B g h z : Int) :
    -B*(g+h^2*z)^3 + 3*B*g^2*(g+h^2*z) - 2*B*g^3 =
      -3*B*g*h^4*z^2-B*h^6*z^3 := by grind

-- R2 multiplied by 120: the coefficient of h^2 in the centered cusp.
def R2num (B g H7 w y : Int) : Int :=
    360*B*w*y + 15*H7*g^4*y - 10*H7*g^2*y^3 + H7*y^5
      - 240*B*g^2 - 20*H7*g^5 + 20*H7*g^3*y^2

def R2primeNum (B g H7 w y : Int) : Int :=
    360*B*w + 15*H7*g^4 - 30*H7*g^2*y^2 + 5*H7*y^4
      + 40*H7*g^3*y

theorem R2_at_cusp (B g H7 w : Int) :
    R2num B g H7 w g = 6*g*(60*B*w + H7*g^4 - 40*B*g) := by
  unfold R2num; grind

theorem R2prime_at_cusp (B g H7 w : Int) :
    R2primeNum B g H7 w g = 360*B*w + 30*H7*g^4 := by
  unfold R2primeNum; grind

theorem R2prime_reduction (B g H7 w : Int) :
    R2primeNum B g H7 w g - 24*g*(10*B+H7*g^3) =
      6*(60*B*w + H7*g^4 - 40*B*g) := by
  unfold R2primeNum; grind

-- R4 without the constant correction d, multiplied by 5040. Here b=a-1.
def R4num (B g H7 H9 b w y : Int) : Int :=
    1260*H7*g^2*w*y - 105*H9*g^6*y
    + (-420*H7*w + 105*H9*g^4)*y^3 - 21*H9*g^2*y^5 + H9*y^7
    + w*(-10080*B-840*H7*g^3)
    + g^4*(-840*H7+210*H9*g^3)
    + g^2*(840*H7-420*H9*g^3)*y^2 + 70*g^3*H9*y^4
    + y*(15120*B*b-1260*H7*g^3+280*H9*g^6)

theorem R4_at_cusp (B g H7 H9 b w : Int) :
    R4num B g H7 H9 b w g =
      15120*B*b*g - 10080*B*w - 1260*H7*g^4 + 120*H9*g^7 := by
  unfold R4num; grind

theorem R4_reduction (B g H7 H9 b w : Int) :
    R4num B g H7 H9 b w g -
      12*g*(1260*B*b-560*B-91*H7*g^3+10*H9*g^6) =
      -168*(60*B*w + H7*g^4 - 40*B*g) := by
  unfold R4num; grind

-- The completed-square maximum of the h^4 polynomial determines d.
-- Multiplying its value by 2100*B gives the identity below.
theorem constant_correction (B g H7 H9 b d : Int) :
    5*B*g*(1260*B*b - 560*B - 91*H7*g^3 + 10*H9*g^6)
      + 6300*B^2*g*d + 7*g*(10*B+H7*g^3)^2 =
    g*(6300*B^2*(b+d) - 2100*B^2 - 315*B*H7*g^3
      + 50*B*H9*g^6 + 7*H7^2*g^6) := by grind

-- Shift the quadratic by the exact maximum point; clear denominators.
theorem square_completion (B g R S z : Int) :
    12*B*g*(-3*B*g*z^2 + R*z + S) =
      -(6*B*g*z-R)^2 + R^2 + 12*B*g*S := by grind

-- Exact signs at the negative cusp sample.
theorem negative_sample (B g : Int) :
    -B*(-g)^3 + 3*B*g^2*(-g)-2*B*g^3 = -4*B*g^3 := by grind

#print axioms cusp_factorization
#print axioms shifted_cusp_factorization
#print axioms R2_at_cusp
#print axioms R2prime_at_cusp
#print axioms R2prime_reduction
#print axioms R4_at_cusp
#print axioms R4_reduction
#print axioms constant_correction
#print axioms square_completion
#print axioms negative_sample

end GapThresholdRefined70
