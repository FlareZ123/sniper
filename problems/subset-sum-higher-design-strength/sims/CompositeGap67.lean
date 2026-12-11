import Std
namespace CompositeGap67
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k)/(k+1)

theorem base_four : 9*23^2*7^3*22^12 < 4*80^3*choose 65 21 := by decide
theorem base_three_repeated : 9*8*23^11 < 4*choose 65 21 := by decide
theorem base_three_distinct : 9*64*25^11 < 4*choose 71 23 := by decide
theorem growth_four : 25^2*24^12 < 15*23^2*22^12 := by decide
theorem growth_three_repeated : 25^11 < 15*23^11 := by decide
theorem growth_three_distinct : 27^11 < 15*25^11 := by decide

theorem gap_distinct_identity (p q r t : Int) :
    p*q*r*t*(r-q)*t = (p*q*r*t)*(r*t-q*t) := by grind
theorem gap_polynomial (q x : Int) :
    (x+2)^4*(q+2)-16*(q+x+2) =
      q*(x^4+8*x^3+24*x^2+32*x)+2*x^4+16*x^3+48*x^2+48*x := by grind

theorem parity_pair (a b c : Nat) :
    a%2=b%2 ∨ a%2=c%2 ∨ b%2=c%2 := by omega

theorem residual_quadratic (E a phi h u M : Int) :
    2*a*(M-1)*(M-2)-phi*h*((E+2*u)*M-4*u-2*E*h) =
    2*a*M*M-(6*a+phi*h*(E+2*u))*M+4*a+4*phi*h*u+2*phi*E*h*h := by grind

#print axioms base_four
#print axioms base_three_repeated
#print axioms base_three_distinct
#print axioms growth_four
#print axioms growth_three_repeated
#print axioms growth_three_distinct
#print axioms gap_distinct_identity
#print axioms gap_polynomial
#print axioms parity_pair
#print axioms residual_quadratic
end CompositeGap67
