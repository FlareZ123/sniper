import Std

namespace EventualMonotone69

theorem boundedMargin : (1 : Rat)-(9/7)/3>0 := by decide +kernel
theorem compactMargin : 3*(1-(17/24 : Rat))=7/8 := by decide +kernel
theorem uniformMargin : (2/3 : Rat)<15/16 ∧ (7/8 : Rat)<15/16 := by decide +kernel
theorem centeredSign : (9/10 : Rat)/16>1/32 := by decide +kernel

#print axioms boundedMargin
#print axioms compactMargin
#print axioms uniformMargin
#print axioms centeredSign
end EventualMonotone69
