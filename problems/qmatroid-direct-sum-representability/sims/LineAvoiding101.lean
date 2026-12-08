import Lean

def endpointTests (g r s required : Int) : Bool :=
  (List.range g.toNat).all fun k =>
    let t := s - (2 * (Int.ofNat k) - (g - 1)) * r
    if -r ≤ t && t ≤ r then (g-1)*r*r+t*t < required else true

-- All numbers are doubled coordinates, so squared sums are quadrupled.
theorem fiveGenusThree : endpointTests 3 9 12 224 = true := by decide
theorem fiveGenusFour : endpointTests 4 9 12 264 = true := by decide
theorem sevenGenusFour : endpointTests 4 11 16 424 = true := by decide
-- Strictly enlarged rational boxes bound all real Weil traces.
theorem boxBounds : 4*5*4 < 9*9 ∧ 4*7*4 < 11*11 := by decide
-- Hasse-Weil exclusion in lower genera for the exceptional fields.
theorem lowGenus : 5*5+1 > 2*2*5 ∧ 7*7+1 > 2*3*7 := by decide
#print axioms fiveGenusThree
#print axioms fiveGenusFour
#print axioms sevenGenusFour
#print axioms boxBounds
#print axioms lowGenus
