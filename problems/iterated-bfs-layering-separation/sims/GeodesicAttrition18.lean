import Std

namespace GeodesicAttrition18

-- A first failure to increase the radius cannot go farther than the
-- preceding radius + 1, and its next radius is either equal or one lower.
theorem firstFailure {i dx dy : Nat}
    (pre : dx = i) (edge₁ : dy ≤ dx + 1) (edge₂ : dx ≤ dy + 1)
    (failure : dy ≠ i + 1) : dy = i ∨ dy + 1 = i := by omega

-- A backward move after a geodesic prefix gives another predecessor;
-- nonbacktracking makes it distinct from the chosen predecessor.
theorem backwardAlternative {i dx dy oldRadius : Nat} {α : Type}
    {old new : α} (pre : dx = i) (backward : dy + 1 = dx)
    (oldGeodesic : oldRadius + 1 = i) (nb : old ≠ new) :
    dy = oldRadius ∧ old ≠ new := by
  exact ⟨by omega, nb⟩

-- Meeting positions in two equal-length geodesics with the same endpoint
-- coincide, since each terminal subpath realizes the same metric distance.
theorem meetingPosition {r i j d : Nat}
    (left : i + d = r) (right : j + d = r) : i = j := by omega

-- If the root-edge plus disjoint initial paths gives an odd cycle, the
-- forbidden length 2*r+1 forces the first meeting strictly before r.
theorem shorterMeeting {r i : Nat} (within : i ≤ r)
    (forbid : 2*i+1 ≠ 2*r+1) : i < r := by omega

-- Every overlapping endpoint receives one charge at a meeting level.
-- The power identity in the counting bound is exact.
theorem overlapPower (D r t : Nat) (ht : 1 ≤ t) (hr : t ≤ r) :
    D^(t-1) * D^(r-t) * D = D^r := by
  rw [← Nat.pow_add, ← Nat.pow_succ]
  congr 1
  omega

-- At a good adaptive step, missing either comparison child or sharing
-- a predecessor are the only exceptions to two distinct neighbors.
theorem twoNeighborBudget {a t g e : Nat}
    (charge : t + (g-e) ≤ a) (_good : g ≤ t) : t+g ≤ a+e := by omega

#print axioms firstFailure
#print axioms backwardAlternative
#print axioms meetingPosition
#print axioms shorterMeeting
#print axioms overlapPower
#print axioms twoNeighborBudget
end GeodesicAttrition18
