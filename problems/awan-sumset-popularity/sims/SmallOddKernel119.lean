import Lean
open Lean.Grind Std
namespace SmallOddKernel119
set_option maxHeartbeats 0
-- Derivative coefficients in x=T^2, with no numerical roots.
def p1_5 (x : Int) := 5*x^2-60*x+64
def p3_5 (x : Int) := 10*x-20
def p1_7 (x : Int) := 7*x^3-280*x^2+2352*x-2304
def p3_7 (x : Int) := 35*x^2-560*x+784

theorem centeredFive (T z : Int) :
 (T+z)^5-20*(T+z)^3+64*(T+z) =
 T^5-20*T^3+64*T + p1_5 (T^2)*z + 10*T*(T^2-6)*z^2 + p3_5 (T^2)*z^3 + 5*T*z^4+z^5 := by
  simp only [p1_5,p3_5]
  grind

theorem centeredSeven (T z : Int) :
 (T+z)^7-56*(T+z)^5+784*(T+z)^3-2304*(T+z) =
 T^7-56*T^5+784*T^3-2304*T + p1_7 (T^2)*z + (21*T^5-560*T^3+2352*T)*z^2 + p3_7 (T^2)*z^3 + 35*T*(T^2-8)*z^4 + (21*T^2-56)*z^5 + 7*T*z^6+z^7 := by
  simp only [p1_7,p3_7]
  grind

theorem mismatchFive : 2*p1_5 0*p3_5 6+p1_5 6*p3_5 0 = 7440 := by decide
theorem mismatchSeven : 2*p1_7 0*p3_7 8+p1_7 8*p3_7 0 = 8415232 := by decide
theorem p2SevenAtEightNonzero : 21*(8:Int)^2-560*8+2352 = -784 := by decide
theorem p3SevenAtZeroNonzero : p3_7 0 = 784 := by decide

#print axioms centeredFive
#print axioms centeredSeven
#print axioms mismatchFive
#print axioms mismatchSeven
#print axioms p2SevenAtEightNonzero
#print axioms p3SevenAtZeroNonzero
end SmallOddKernel119
