import Lean

namespace ParityLinear50

theorem threshold_margin (m t : Nat) :
  4*(2*m+3+t)^2 > 2*(1+3*m)*(2*m+3+t)+3*m^2+18*m := by
  have h : 4*(2*m+3+t)^2 =
      2*(1+3*m)*(2*m+3+t)+3*m^2+18*m +
      m^2+8*m+30+(10*m+22)*t+4*t^2 := by grind only
  rw [h]
  omega

theorem homogeneous_margin (a t : Nat) :
  8*(2*(a+2)+t)^2 > 4*(1+3*(a+2))*(2*(a+2)+t)+3*(a+2)^2 := by
  have h : 8*(2*(a+2)+t)^2 =
      4*(1+3*(a+2))*(2*(a+2)+t)+3*(a+2)^2 +
      5*a^2+12*a+4+(20*a+36)*t+8*t^2 := by grind only
  rw [h]
  omega

theorem derivative_cross (k j : Int) :
  (k-j)*(k-j-1)+j*(j-1)-2*j*(k-j) = (k-2*j)^2-k := by
  grind only

#print axioms threshold_margin
#print axioms homogeneous_margin
#print axioms derivative_cross
end ParityLinear50
