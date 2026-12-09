import Std

/-! Finite incidence identity and arithmetic of the binary two-pair step.
This is a kernel check of the finite geometry/arithmetic, not a full
formalization of the semifield theorem. No native computation is used. -/

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace BinaryInversePairGeometry

-- A two-dimensional subspace of F_2^4 is represented by the mask of its
-- three nonzero vectors (coordinates are the binary digits of 1,...,15).
def lines : Array Nat := #[7, 25, 97, 385, 1537, 6145, 24577, 42, 82, 642, 1282, 10242, 20482, 76, 52, 1156, 772, 18436, 12292, 2184, 4360, 8712, 17416, 4240, 2320, 16912, 9232, 8352, 16672, 2592, 5152, 16576, 8512, 4672, 3136]

def mask (i : Fin 35) : Nat := lines[i.val]!
def member (i : Fin 35) (p : Fin 15) : Bool := (mask i).testBit p.val
def intersection (i j : Fin 35) : Nat :=
  ((List.finRange 15).filter (fun p => member i p && member j p)).length

theorem incidence_identity : ∀ i j : Fin 35,
    (if intersection i j = 0 then 1 else 0) + intersection i j =
      1 + (if i = j then 2 else 0) := by decide

theorem local_disjoint_bound (r G d w a b c : Nat)
    (hG : 6*r+1 ≤ G) (ha : a ≤ 2*r) (hb : b ≤ 2*r) (hc : c ≤ 2*r)
    (identity : d+a+b+c = G+2*w) : 2*w+1 ≤ d := by omega

#print axioms incidence_identity
#print axioms local_disjoint_bound

end BinaryInversePairGeometry
