import Std.Tactic

namespace OddStarCleanCharge61

theorem chargeForCenters (c s : Nat) (hc : 4 ≤ c)
    (h4 : c = 4 → s = 0)
    (h5 : c = 5 → s ≤ 1)
    (h6 : c = 6 → s ≤ 2)
    (hslots : 2*s ≤ c) : s ≤ c-4 := by
  by_cases a : c = 4
  · simp [a, h4 a]
  by_cases b : c = 5
  · simpa [b] using h5 b
  by_cases d : c = 6
  · simpa [d] using h6 d
  omega

theorem tightFive (u x r badzero s penalty : Nat)
    (hU : u ≤ 5) (heven : u % 2 = 0)
    (hslots : 2*s + penalty + x ≤ u)
    (hs : 2 ≤ s) (hcharge : u + badzero = 5)
    (hbad : r = s + badzero) :
    s = 2 ∧ u = 4 ∧ x = 0 ∧ penalty = 0 ∧ r = 3 := by omega

theorem tightSix (u x r badzero s penalty : Nat)
    (hU : u ≤ 6) (heven : u % 2 = 0)
    (hslots : 2*s + penalty + x ≤ u)
    (hs : 3 ≤ s) (hcharge : u + badzero = 6)
    (hbad : r = s + badzero) :
    s = 3 ∧ u = 6 ∧ x = 0 ∧ penalty = 0 ∧ r = 3 := by omega

theorem pathParity (t evenPaths oddPaths good cycleVertices : Nat)
    (ht : t % 2 = 1) (heven : evenPaths % 2 = 0)
    (hodd : (good - cycleVertices) % 2 = oddPaths % 2)
    (hcycles : cycleVertices % 2 = 0) (hsub : cycleVertices ≤ good)
    (hgood : good + 3 = 5*t) : evenPaths + oddPaths ≠ 3 := by omega

theorem deficitBound (K E J clean I delta : Nat)
    (hclean : K ≤ clean + 2*E + J)
    (hcenters : clean ≤ I)
    (hslack : 2*E + I + J ≤ delta) : K ≤ delta := by omega

theorem edgeBound (D n m K delta : Nat)
    (hK : K + 2*m = D*n)
    (hdelta : delta + 4*n = 12*K)
    (hslack : K ≤ delta) : 22*m + 4*n ≤ 11*(D*n) := by omega

end OddStarCleanCharge61

#print axioms OddStarCleanCharge61.chargeForCenters
#print axioms OddStarCleanCharge61.tightFive
#print axioms OddStarCleanCharge61.tightSix
#print axioms OddStarCleanCharge61.pathParity
#print axioms OddStarCleanCharge61.deficitBound
#print axioms OddStarCleanCharge61.edgeBound
