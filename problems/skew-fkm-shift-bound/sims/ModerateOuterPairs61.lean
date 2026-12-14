import Std
namespace ModerateOuterPairs61

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem first_lift :
    (125/648 : Rat)*(1+2/160) ≤ 49/250 ∧
    (120*122/(16*119*121) : Rat)<8/125 ∧
    (8*49/250 : Rat)<2 ∧ (6*8/125 : Rat)<1 ∧
    (3+4/118+9/3200+4/2560000+6*49/250 : Rat)<17/4 ∧
    (2+2/118+3/1600+4/2560000+5*8/125 : Rat)<47/20 ∧
    (8/125+1/118^2+2/2560000 : Rat)<7/100 ∧
    (49/250+2/118^2+2/2560000 : Rat)<1 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem second_lift :
    (4 : Rat)/((5/2)^3-5/3200)<257/1000 ∧
    (4/27 : Rat)*(1+2/120)/(1-4/40000)<151/1000 ∧
    2*(17/12+481/2560000 : Rat)*(257/1000)<1 ∧
    (17/6+481/2560000 : Rat)*(151/1000)+(47/40+481/2560000)*(4/9)<1 := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem final_budget :
    (93/100-1/2560000 : Rat)>929/1000 ∧
    (4/9 : Rat)*(1+1/76)<1 ∧
    (929/1000 : Rat)*(4/9)*(1+1/76)<1+1/118+2/2560000 ∧
    1-(1+1/118+2/2560000 : Rat)*(2*(4/9)*(1+1/76)+40/158)+(929/1000)*((4/9)*(1+1/76))^2>1/50 := by decide +kernel

-- Exact disjoint product refund for local integer block counts.
theorem refund_identity (F G C D a b p q e f g z : Int) :
    z*F*G-e*p*C*G-f*q*F*D+g*p*q*C*D =
    (z-e*a-f*b+g*a*b)*F*G + (e-g*b)*(a*F-p*C)*G +
    (f-g*a)*F*(b*G-q*D)+g*(a*F-p*C)*(b*G-q*D) := by grind

end ModerateOuterPairs61
#print axioms ModerateOuterPairs61.first_lift
#print axioms ModerateOuterPairs61.second_lift
#print axioms ModerateOuterPairs61.final_budget
#print axioms ModerateOuterPairs61.refund_identity
