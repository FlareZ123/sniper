import Lean
open Lean
namespace EvenQuadratic55

-- Odd part of the shifted quartic, before division by 8*t.
theorem odd_part (u b t h : Rat) :
    ((u+b*t)^4-2*h*(u+b*t)^2)-((u-b*t)^4-2*h*(u-b*t)^2) =
      8*b*t*u*(u^2+b^2*t^2-h) := by grind

-- Eliminated odd-coefficient condition and its cyclotomic factorization.
theorem eliminated_denominator (r : Rat) :
    (r^8+2)*(r^8-1)+3 = r^16+r^8+1 := by grind

theorem numerator_factor (r : Rat) :
    (r^8-r^2)*(r^8-1) = r^2*(r^2-1)^2*(r^4+r^2+1)*(r^2+1)*(r^4+1) := by grind

theorem denominator_factor (r : Rat) :
    r^16+r^8+1 = (r^4+r^2+1)*(r^4-r^2+1)*(r^8-r^4+1) := by grind

-- C(T) is the conjugate-pair level divided by two, using the common cubic coefficient 4*m.
def cp (z m T h : Rat) : Rat :=
    (z+m-3*T/2)^4+6*T*z*(z+m-3*T/2)^2+T^2*z^2-2*h*(z+m-3*T/2)^2-2*h*T*z

theorem cpair_difference (z m T U h : Rat) :
    cp z m T h - cp z m U h =
      -(T-U)*(7*T+7*U+12*m)*z^2/2 +
      (T-U)*(9*(T+U)*m+4*h-12*m^2)*z +
      3*(T-U)*(-3*T-3*U+4*m)*(-9*T^2+12*T*m-9*U^2+12*U*m+8*h-8*m^2)/16 := by
  unfold cp
  grind

theorem cpair_linear_after_quad (T U h : Rat) :
    9*(T+U)*(-7*(T+U)/12)+4*h-12*(-7*(T+U)/12)^2 =
      4*(3*h-7*(T+U)^2)/3 := by grind

-- E is the equally sloped even pair; delta is the square of its half difference.
def ep (z m delta h : Rat) : Rat :=
    (z+m)^4+(6*delta-2*h)*(z+m)^2+delta^2-2*h*delta

theorem mixed_difference (z m T delta h : Rat) :
    ep z m delta h - cp z m T h =
      (6*delta+7*T^2/2+6*T*m)*z^2 +
      (12*delta*m-9*T^2*m-4*T*h+12*T*m^2)*z +
      delta^2-2*delta*h+6*delta*m^2-81*T^4/16+27*T^3*m/2+9*T^2*h/2-
        27*T^2*m^2/2-6*T*h*m+6*T*m^3 := by
  unfold ep cp
  grind

theorem mixed_linear_after_quad (m T h : Rat) :
    12*(-m*T-7*T^2/12)*m-9*T^2*m-4*T*h+12*T*m^2 =
      -4*T*(4*T*m+h) := by grind

-- Avoid variable division by T: this is the constant-term comparison multiplied by 18.
theorem mixed_constant_after_quad (m T h : Rat) :
    18*(ep 0 m (-m*T-7*T^2/12) h - cp 0 m T h) =
      -T*(85*T^3-264*T^2*m-102*T*h+288*T*m^2+72*h*m) := by
  unfold ep cp
  grind

theorem mixed_final_elimination (m T h : Rat) :
    -T*(85*T^3-264*T^2*m-102*T*h+288*T*m^2+72*h*m) - T^2*(36*h-85*T^2) =
      (4*T*m+h)*(66*T^2-72*T*m) := by grind

-- Classical fourth-power difference reduction when a^4+b^4=2*c^2.
theorem double_fourth_square (a b c : Int) (h : a^4+b^4=2*c^2) :
    4*(c^4-(a*b)^4) = (a^4-b^4)^2 := by grind

#print axioms odd_part
#print axioms eliminated_denominator
#print axioms numerator_factor
#print axioms denominator_factor
#print axioms cpair_difference
#print axioms cpair_linear_after_quad
#print axioms mixed_difference
#print axioms mixed_linear_after_quad
#print axioms mixed_constant_after_quad
#print axioms mixed_final_elimination
#print axioms double_fourth_square
end EvenQuadratic55
