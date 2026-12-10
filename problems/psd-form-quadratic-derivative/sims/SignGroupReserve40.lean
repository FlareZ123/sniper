import Std

namespace SignGroupReserve40

theorem reserve_split (q a w eta alpha s : Rat) :
    q*a-eta*alpha*s = eta*(q*w-alpha*s)+q*(a-eta*w) := by grind

theorem ratio_condition (E eta R g : Rat) :
    R*(1-eta*g)-(E-eta*g)=R-E-eta*(R-1)*g := by grind

theorem conservative6 (R : Rat) :
    R-(9/8 : Rat)*(1+(3/5 : Rat)*(R-1)) = (13*R-18)/40 := by grind

theorem conservative7 (R : Rat) :
    R-(11/10 : Rat)*(1+(3/5 : Rat)*(R-1)) = (17*R-22)/50 := by grind

theorem radical6 : 183^2 < 26^2*51 := by decide
theorem radical7 : 224^2 < 85^2*7 := by decide
theorem budget6 : 8+8 = (16 : Nat) := by decide
theorem budget7 : 10+6 = (16 : Nat) := by decide

#print axioms reserve_split
#print axioms ratio_condition
#print axioms conservative6
#print axioms conservative7
#print axioms radical6
#print axioms radical7
#print axioms budget6
#print axioms budget7
end SignGroupReserve40
