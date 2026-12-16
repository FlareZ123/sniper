import Std
namespace UpperPrimeMass67
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Exact hinge count for an integer triangle of period three.
theorem hinge3 (t r : Int) :
  6*(3*t*(t-1)+2*r*t) =
    2*(3*t+r)^2-6*(3*t+r)+2*r*(3-r) := by grind

def gap15 (q a : Int) : Int :=
  15*q*q*(a-1)-3*q-7*(q+a)^2+15*(q+a)-10-2*a*q*q

theorem gap15_left (x : Int) :
  gap15 (7+x) 2 = 4*x^2+40*x+76 := by
  unfold gap15
  grind

theorem gap15_right (x : Int) :
  gap15 (7+x) (7+x) = 13*x^3+230*x^2+1336*x+2531 := by
  unfold gap15
  grind

theorem gap15_concave (q a : Int) :
  (q-2)*gap15 q a = (q-a)*gap15 q 2+(a-2)*gap15 q q+
    7*(q-2)*(a-2)*(q-a) := by
  unfold gap15
  grind

def gap11 (q a : Int) : Int :=
  11*q*q*(a-1)-3*q-3*(q+a)^2-2*a*q*q

theorem gap11_left (x : Int) :
  gap11 (7+x) 2 = 4*x^2+41*x+79 := by
  unfold gap11
  grind

theorem gap11_right (x : Int) :
  gap11 (7+x) (7+x) = 9*x^3+166*x^2+998*x+1939 := by
  unfold gap11
  grind

theorem gap11_concave (q a : Int) :
  (q-2)*gap11 q a = (q-a)*gap11 q 2+(a-2)*gap11 q q+
    3*(q-2)*(a-2)*(q-a) := by
  unfold gap11
  grind

theorem l2_zero_15 : (225:Nat)+126+3 < 735 := by decide
theorem l2_zero_11 : (675:Nat)+882+21 < 3773 := by decide

theorem l2_positive (q m : Int) (hq : 7 <= q) (hm : 11*q*q <= m) :
  16*(51+6*q)<22*m := by
  have h : 0 <= (q-7)*(q-7) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem l3_lead (m : Int) (hm : 735 <= m) :
  21*(m-3)*(m-4)>20*m*m := by
  have h : 0 <= (m-735)*(m-735) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem l3_error : (68:Nat)*3 < 45*5 := by decide
theorem l45_margin (m : Int) (hm : 539 <= m) : 72*(m+6)<77*m := by omega

theorem l6_10_margin (m : Int) (hm : 539 <= m) : 96*(m+11)<7*m*m := by
  have h : 0 <= (m-539)*(m-539) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem small_lower_prime_margin (x : Int) :
  (7+x)^3-13*(5+x)*(4+x)-15 = x^3+8*x^2+30*x+68 := by grind

theorem lower_prime_vandermonde_base : (7:Nat)^7 > 2*14*384*26 := by decide
theorem digit_lift_base : (300:Nat)^2 > 8*3840 := by decide

theorem scalar_factor (s a m l : Int) :
  (m-2)*(a*(a-1)*(m-l-1)+(s-a)*(s-a-1)*l)
    -2*s*(s-1)*l*(m-l-1) =
  a*(a-1)*(m-1)*(m-2) - (s-1)*l*((s+2*a)*m-4*a-2*s*l) := by grind

theorem complement_factor (s a m l : Int) :
  (m-2)*(a*(a-1)*(m-l-1)+(s-a)*(s-a-1)*l)
    -2*s*(s-1)*l*(m-l-1) =
  (m-2)*((s-a)*(s-a-1)*(m-(m-l-1)-1)+(s-(s-a))*(s-(s-a)-1)*(m-l-1))
    -2*s*(s-1)*(m-l-1)*(m-(m-l-1)-1) := by grind

theorem bracket_factor (s a m l d : Int) :
  (s+2*(d*a))*(d*m)-4*(d*a)-2*s*(d*l) =
  d*((s+2*d*a)*m-4*a-2*s*l) := by grind

theorem product_bound (s a : Int) : s*s-4*a*(s-a)=(s-2*a)^2 := by grind

#print axioms hinge3
#print axioms gap15_left
#print axioms gap15_right
#print axioms gap15_concave
#print axioms gap11_left
#print axioms gap11_right
#print axioms gap11_concave
#print axioms l2_zero_15
#print axioms l2_zero_11
#print axioms l2_positive
#print axioms l3_lead
#print axioms l3_error
#print axioms l45_margin
#print axioms l6_10_margin
#print axioms small_lower_prime_margin
#print axioms lower_prime_vandermonde_base
#print axioms digit_lift_base
#print axioms scalar_factor
#print axioms complement_factor
#print axioms bracket_factor
#print axioms product_bound
end UpperPrimeMass67
