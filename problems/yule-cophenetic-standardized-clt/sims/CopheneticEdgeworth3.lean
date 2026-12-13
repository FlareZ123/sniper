import Lean

namespace CopheneticEdgeworth3

-- The bulk third centered moment of the product of two independent
-- geometric variables, multiplied by t^6 and written in x = 1-t.
theorem geometricThird (x : Int) :
  (6 - 6*(1-x) + (1-x)^2)^2 - 3*(2-(1-x))^2 + 2 =
    x^4+8*x^3+15*x^2+2*x := by grind

-- Combine the innovation and bracket terms of the topology skewness.
theorem combinedNumerator (v : Int) :
  (6-6*v+v^2)^2-3*(2-v)^2+2+12*(2-v)*(1-v)^2 =
    v^4-24*v^3+93*v^2-120*v+50 := by grind

theorem primitiveFactor (v : Int) :
  -v^4+12*v^3-31*v^2+30*v-10 = -(v-1)^2*(v^2-10*v+10) := by grind

-- After v=z^2, first integration by parts; clear z^6.
theorem firstParts (z : Int) :
  6*((1-z^2)*(z^4-10*z^2+10)+8*(2-z^2)*(1-z)^2) =
    -6*z^6+18*z^4+96*z^3-72*z^2-192*z+156 := by grind

-- Second integration by parts; clear 5*z*(1-z^2).
def uNum (z : Int) : Int := -30*z^6+156*z^5-90*z^4-240*z^3+120*z^2+240*z-156

theorem secondParts (z : Int) :
  -4*uNum z =
    (-120*z^3+624*z^2-480*z-336)*z*(1-z^2) - 624*z*(1-z) + 624*(1-z^2) := by
  unfold uNum
  grind

-- Coefficient collection for the elementary logarithm and zeta integrals.
-- Each identity has been cleared by its positive common denominator.
theorem topologyRational : (-432 : Int)-3640-2016+8232+4368=6512 := by decide
theorem topologyLog : (416 : Int)-672-1664=-1920 := by decide
theorem topologyPi : (624 : Int)=104*6 := by decide
theorem crossRational : (-360 : Int)-40-36-492=-928 := by decide
theorem totalRational : (6512 : Int)-6496+84=100 := by decide
theorem totalLog : (-384 : Int)+3*16=-336 := by decide
theorem totalPi : (104 : Int)+15=119 := by decide

#print axioms geometricThird
#print axioms combinedNumerator
#print axioms primitiveFactor
#print axioms firstParts
#print axioms secondParts
#print axioms topologyRational
#print axioms topologyLog
#print axioms topologyPi
#print axioms crossRational
#print axioms totalRational
#print axioms totalLog
#print axioms totalPi
end CopheneticEdgeworth3
