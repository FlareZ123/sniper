import Std

namespace InvariantThreeFiber22

-- The rank moment on a five-dimensional output space.
theorem rankFour (k n : Nat) (h : 31 + 3*7 + n = 16*(31+k)) :
    n = 444 + 16*k := by omega

-- Separate carriers meeting the invariant three-space in dimensions 3 and 2.
theorem twoDimensionalCarrier (k e n m : Nat)
    (h : n + m = 444 + 16*(k+e)) (hm : m = 24+16*k) :
    n = 420 + 16*e := by omega

-- After projecting a fixed two-plane of the invariant three-space.
theorem fixedPlane (k e n m : Nat)
    (h : 7 + 3*7 + n + m = 16*(7+k+e))
    (hm : m = 24+16*k) : n = 60 + 16*e := by omega

-- Rank-one projections and top residuals in the two-output-plane case.
theorem residualLower (h s r : Nat) 
    (hr : 4 <= r) (hu : r + h <= 4+s) : h <= s := by omega

-- Six-output shortening for a=4 (K is the only rank-four subcode).
theorem sixOutputCounts (n5 n6 : Nat)
    (hs : 1+15+n5+n6=1024)
    (hm : 7*31+120*15 = 7*15+3*n5+n6) :
    n5=452 ∧ n6=556 := by omega

theorem numberOfPlanePairs : 155 * 15 = 2325 := by decide

theorem capacityHistogram : 180 + 1794 + 351 = 2325 := by decide

theorem sectionOrbitCount : (6 * 2^30 : Nat) / 2^20 = 6144 := by decide

end InvariantThreeFiber22

#print axioms InvariantThreeFiber22.rankFour
#print axioms InvariantThreeFiber22.twoDimensionalCarrier
#print axioms InvariantThreeFiber22.fixedPlane
#print axioms InvariantThreeFiber22.residualLower
#print axioms InvariantThreeFiber22.sixOutputCounts
#print axioms InvariantThreeFiber22.numberOfPlanePairs
#print axioms InvariantThreeFiber22.capacityHistogram
#print axioms InvariantThreeFiber22.sectionOrbitCount
