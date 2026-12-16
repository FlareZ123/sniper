import Std

namespace CoupledPath126

-- For 0<z<1, log((1+z)/(1-z)) is between these rational
-- partial sum / geometric remainder expressions. The analytic
-- series inequality is used in the paper, not formalized here.
def lo3 (z : Rat) : Rat := 2 * (z + z^3/3 + z^5/5)
def hi3 (z : Rat) : Rat := lo3 z + 2*z^7/(7*(1-z^2))

theorem qLower : 10/19 + (10/51 : Rat) < lo3 (5/14) := by decide +kernel

theorem sLower : 4*((2/5 : Rat) - (2/5)^2/2 + (2/5)^3/3 - 2/7) < 2/7 := by decide +kernel

theorem crossingLow : (19/10 : Rat)^2 * (hi3 (5/14) - 10/19) < 4/5 := by decide +kernel

theorem crossingMiddle : 4*(hi3 (1/3)-1/2) < 7/9 := by decide +kernel

theorem crossingHigh : (5/2 : Rat)^2 * (hi3 (1/4)-2/5) < 5/7 := by decide +kernel

theorem tangentTail : (5/7 : Rat)+(5/7)^2 < 2*((5/9 : Rat)+(5/9)^3/3) := by decide +kernel

#print axioms qLower
#print axioms sLower
#print axioms crossingLow
#print axioms crossingMiddle
#print axioms crossingHigh
#print axioms tangentTail

end CoupledPath126
