import Std

namespace ShiftedPrefix32

/-- The BA virtual expansion pays the worst of the two AA-to-singleton
    kernel transitions with a strict gain above 121/100. -/
theorem virtual_gain_BA : 121*90*1000 < 309*353*100 := by omega

/-- The AB virtual expansion also has strict gain above 121/100. -/
theorem virtual_gain_AB : 121*90*1000 < 691*353*100 := by omega

/-- The BA-to-BB transition is paid by the second kernel ratio, again
    with strict gain above 121/100. -/
theorem virtual_gain_BB : 121*353*309 < 132*100*1000 := by omega

#print axioms virtual_gain_BA
#print axioms virtual_gain_AB
#print axioms virtual_gain_BB

end ShiftedPrefix32
