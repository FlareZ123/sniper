import Std

namespace Wheel53

-- Rational unit circle, epsilon = arctan(20/99), denominator 101.
def S : Int := 20
def C : Int := 99
def Q : Int := 101
def S2 : Int := 2*S*C
def C2 : Int := C*C-S*S

theorem unit_pair : S*S+C*C=Q*Q := by decide
theorem double_unit_pair : S2*S2+C2*C2=Q^4 := by decide
-- At signed p=2, all residual entries share denominator Q^4.
def D : Int := Q^4-C^4-S^4
def U : Int := S2^2-2*(S*C)^2
def V : Int := C2^2-C^4+S^4

theorem denominator_positive : 0 < Q^4 := by decide
theorem D_positive : 0<D := by decide
theorem signed_square_failure : 2*D*(D+V)-U^2 < 0 := by decide

#print axioms unit_pair
#print axioms double_unit_pair
#print axioms denominator_positive
#print axioms D_positive
#print axioms signed_square_failure

end Wheel53
