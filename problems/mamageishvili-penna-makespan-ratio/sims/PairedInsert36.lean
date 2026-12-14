import Std

-- Scalar charge for the last feasible triple before a discrete crossing.
theorem crossingCharge (d z : Rat) (hd : 0 ≤ d) (hz : d ≤ z) :
    (z-d)*(z-d) ≤ z*z-d*d := by
  have h : 0 ≤ d*(z-d) := Rat.mul_nonneg hd (by grind)
  grind

theorem directInsertion (p s T : Rat) (hs : 0 ≤ s) (hp : p ≤ T-s) :
    (p+s)*(p+s)-p*p ≤ 2*T*s-s*s := by
  have h : 0 ≤ s*(T-s-p) := Rat.mul_nonneg hs (by grind)
  grind

theorem endpointDominates (p q a s T : Rat) (hp : T-s < p)
    (hq : T-s < q) (ha : a ≤ T) : p < p+q+s-a ∧ q < p+q+s-a := by grind

theorem heavyPairSplit (a s T : Rat) (h : 2*a+s ≤ 2*T) :
    a+s ≤ T+s/2 := by grind

#print axioms crossingCharge
#print axioms directInsertion
#print axioms endpointDominates
#print axioms heavyPairSplit
