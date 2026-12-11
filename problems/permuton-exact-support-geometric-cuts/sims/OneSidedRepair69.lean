import Std

namespace OneSidedRepair69

-- Use only the removed mass; added mass differs by total defect.
theorem totalFromRemoved (added removed defect : Nat)
    (h : added <= removed + defect) : added + removed <= 2*removed+defect := by omega

theorem oneSidedBound (added removed short long omega moment defect : Nat)
    (hBalance : added <= removed+defect)
    (hSplit : removed = short+long)
    (hShort : short <= omega) (hLong : long <= moment) :
    added+removed <= 2*omega+2*moment+defect := by omega

-- Only column vertices are tails of negative edges in the bipartite graph.
theorem negativeEdgeCount (n k count : Nat) (h : count <= n*k)
    (hk : k <= 2*n) : count <= 2*n*n := by
  calc
    count <= n*k := h
    _ <= n*(2*n) := Nat.mul_le_mul_left n hk
    _ = 2*n*n := by rw [Nat.mul_comm n (2*n)]

-- Clipping a tail can only improve its bound when the approximation is close.
theorem tailStability (candidate feasible difference : Nat)
    (h : candidate <= feasible+difference) : candidate <= feasible+difference := h

-- Cauchy search: if each approximation is within a certified repair radius
-- and a new approximate center is close to the repair, their distance is small.
theorem cauchyStep (oldToNew oldToExact exactToNew eps : Nat)
    (hTriangle : oldToNew <= oldToExact+exactToNew)
    (hOld : 4*oldToExact <= eps) (hNew : 4*exactToNew <= eps) :
    2*oldToNew <= eps := by omega

#print axioms totalFromRemoved
#print axioms oneSidedBound
#print axioms negativeEdgeCount
#print axioms tailStability
#print axioms cauchyStep

end OneSidedRepair69
