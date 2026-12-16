import Std
namespace DenseFourComplete61

-- The exact cubic kernel for the completely uncut block.
theorem kernel_expansion (z a b c : Rat) :
    (z-a)*(2*z-b)*(3*z-c) =
      6*z^3-(6*a+3*b+2*c)*z^2+(b*c+2*a*c+3*a*b)*z-a*b*c := by
  grind

-- Three-root comparison: multiply the fine cubic by a linear reserve.
-- This is the coefficient identity; the scalar inequalities below
-- establish its dominance in the specified dense range.
theorem cubic_reserve (z r1 r2 r3 e h : Rat) :
    (e+h*z)*(z+r1)*(z+r2)*(z+r3) =
      h*z^4+(e+h*(r1+r2+r3))*z^3+
      (e*(r1+r2+r3)+h*(r1*r2+r1*r3+r2*r3))*z^2+
      (e*(r1*r2+r1*r3+r2*r3)+h*r1*r2*r3)*z+e*r1*r2*r3 := by
  grind

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem root_bounds :
    (1-1/87 : Rat)*(1/2-1/87)*(1/3-1/87) >= 1/8 ∧
    (1-1/87 : Rat)*(1/2-1/87)+(1-1/87)*(1/3-1/87)+(1/2-1/87)*(1/3-1/87) >= 1/2 ∧
    (11/6-3/87 : Rat)>=5/3 ∧
    (3/5 : Rat)*87*87/8>=48 ∧ (3/5 : Rat)*87/2>=12 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem constant_margin :
    (30/118 : Rat)<=13/50 ∧ (30/88 : Rat)^4<1/60 ∧
    2*(88/87 : Rat)*(13/50)+(90/87 : Rat)^3/60<11/20 ∧
    (57/31 : Rat)-(11/20)*512/87^2>1 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem linear_margin :
    (48/343 : Rat)*(31/30)*(60/59)<3/20 ∧
    (6+8/87 : Rat)*(3/20)<23/25 ∧
    (9/16 : Rat)/(1+1/40)>27/50 ∧
    (2/25 : Rat)*(27/50)+1/2-2*(88/87)*(13/50)^2>2/5 ∧
    (2/5 : Rat)-(11/20)*(3/5)>=7/100 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quadratic_margin :
    (30/88 : Rat)*(71/99)^3<1/5 ∧
    ((6*88+3*89+2*90)/87 : Rat)/5<4 := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass_tail :
    (7 : Nat)^130 >=192*5^130*130^4*521^3 ∧
    (131/130 : Rat)^7<7/5 ∧
    (7/4 : Rat)^3>5 ∧ (256/175 : Rat)>7/5 := by decide +kernel

end DenseFourComplete61
#print axioms DenseFourComplete61.kernel_expansion
#print axioms DenseFourComplete61.cubic_reserve
#print axioms DenseFourComplete61.root_bounds
#print axioms DenseFourComplete61.constant_margin
#print axioms DenseFourComplete61.linear_margin
#print axioms DenseFourComplete61.quadratic_margin
#print axioms DenseFourComplete61.mass_tail
