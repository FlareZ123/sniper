import Std
set_option warningAsError true
set_option maxHeartbeats 1000000
namespace StableHorizontal66
theorem unequalEvenCenter (t s : Int) :
    t*(2*s)^3 + s*(-2*t)^3 = 8*t*s*(s-t)*(s+t) := by grind
theorem varianceGap (P : Int) :
    4*(P^2-1)-3*(P-2)^2 = (P-2)^2+16*(P-2)+12 := by grind
theorem oddFivePair (a : Int) :
    (1+a)^5+(1-a)^5 = 10*(a^2+1)^2-8 := by grind
theorem oddFiveSquareShift (a m : Int) :
    ((1+a)^5+(1-a)^5)+8*m = 10*(a^2+1)^2+8*(m-1) := by grind
theorem oddFiveOtherShift (a m : Int) :
    2*m-((1+a)^5+(1-a)^5) = -10*(a^2+1)^2+2*m+8 := by grind
theorem centerLeft (Y a r ell S : Int) :
    (Y+r*S)+(a+(2*ell-r)*S) = Y+a+ell*(2*S) := by grind
theorem centerRight (Y X a r ell m S : Int) (h : ell+m=r-1) :
    (Y+r*S)+(X-(a+(2*ell-r)*S)) = Y+(X-a)+(m+1)*(2*S) := by grind
theorem pairQuartic (w a z : Int) :
    (w^2-a^2)*(w^2+a^2+2*z^2) = w^4+2*w^2*z^2-a^4-2*a^2*z^2 := by grind
#print axioms unequalEvenCenter
#print axioms varianceGap
#print axioms oddFivePair
#print axioms oddFiveSquareShift
#print axioms oddFiveOtherShift
#print axioms centerLeft
#print axioms centerRight
#print axioms pairQuartic
end StableHorizontal66
