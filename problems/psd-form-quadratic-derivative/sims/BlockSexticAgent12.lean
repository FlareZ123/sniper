import Std

namespace BlockSexticAgent12

-- Algebraic core of the H_6 ⊕ H_6 certificate. The finite Bernstein
-- certificate and real-root extremum / group averaging proof are separate.

theorem block_sum_zero (k l h a b : Int) :
    k*(h*a)+l*(h*b)+h*(-k*a-l*b)=0 := by grind

theorem newton_six (e2 e3 e4 e6 : Int) :
    -e2*(2*e2^2-4*e4)+e3*(3*e3)-e4*(-2*e2)-6*e6 =
      -2*e2^3+6*e2*e4+3*e3^2-6*e6 := by grind

theorem newton_affine (e2 e3 e4 e6 a b t : Int) :
    (-2*e2^3+6*e2*(e4+t*a)+3*e3^2-6*(e6+t*b)) -
      (-2*e2^3+6*e2*e4+3*e3^2-6*e6) = t*(6*e2*a-6*b) := by grind

def A : Int := 1163
def B : Int := -7142
def C : Int := 10000
def D : Int := 10000
def E : Int := -1907
def F : Int := 10000

def cSq : Int := 54*A+10*B-3*D+10*E
def cFour : Int := 26*B+25*C+18*D+10*F
def cCross : Int := 56*E+20*F

theorem lap_coefficients : cSq = -57688 ∧ cFour = 344308 ∧ cCross = 93208 := by decide

theorem balanced_negative : 6*cSq+cFour = -1820 ∧ 6*cSq+cFour < 0 := by decide

theorem opposite_positive : 2*cSq+cFour = 228932 ∧ 0 < 2*cSq+cFour := by decide

theorem balanced_profile (x : Int) : 6*x^4*6=(6*x^2)^2 := by grind

theorem opposite_profile (x : Int) : 2*(2*x^4)=(2*x^2)^2 := by grind

theorem convex_pair_positive (a b t : Rat) (ha : 0 < a) (hb : 0 < b)
    (ht : 0 ≤ t) (ht1 : t ≤ 1) : 0 < t*a+(1-t)*b := by
  have h1 : 0 ≤ 1-t := by grind
  have h2 := Rat.mul_nonneg ht (Rat.le_of_lt ha)
  have h3 := Rat.mul_nonneg h1 (Rat.le_of_lt hb)
  by_cases hz : t=0
  · grind
  · have hp : 0 < t := by grind
    have hpos := Rat.mul_pos hp ha
    grind

#print axioms block_sum_zero
#print axioms newton_six
#print axioms newton_affine
#print axioms lap_coefficients
#print axioms balanced_negative
#print axioms opposite_positive
#print axioms balanced_profile
#print axioms opposite_profile
#print axioms convex_pair_positive

end BlockSexticAgent12
