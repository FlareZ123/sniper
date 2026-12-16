import Std

namespace Gadget143

def gadgetSize (K : Nat) : Nat := 1 + (2*K+2) + (K+1)*(K+1)
def rootChildrenAfter (K k : Nat) : Nat := 4*K+4-k
def rootDegreeAfter (K k : Nat) : Nat := rootChildrenAfter K k + 1

theorem gadget_size (K : Nat) :
    gadgetSize K = (K+2)*(K+2) := by
  simp [gadgetSize, Nat.add_mul, Nat.mul_add]
  omega

theorem enough_original_leaves (K k l : Nat) (_hk : 1 ≤ k) (_hK : k ≤ K) (hl : l < k) :
    l ≤ 2*K+2 := by omega

theorem enough_remaining_reservoirs (K k l : Nat) (_hk : 1 ≤ k) (_hK : k ≤ K) (hl : l < k) :
    k-1-l ≤ K := by omega

theorem target_vertex_degree (K k l : Nat) (_hk : 1 ≤ k) (_hK : k ≤ K) (hl : l < k) :
    1 + l + (k-1-l) = k := by omega

theorem reservoir_outside_cutoff (K : Nat) (_hK : 1 ≤ K) : K+1 > K := by omega

theorem root_children_accounting (K k l : Nat) (_hk : 1 ≤ k) (hKk : k ≤ K) (hl : l < k) :
    (3*K+3) - 1 + K + 1 - l - (k-1-l) = rootChildrenAfter K k := by
  simp [rootChildrenAfter]
  omega

theorem root_outside_cutoff (K k : Nat) (_hK : 1 ≤ K) (_hk : 1 ≤ k) (_hKk : k ≤ K) :
    rootDegreeAfter K k > K := by
  simp [rootDegreeAfter, rootChildrenAfter]
  omega

theorem root_children_nonnegative (K k : Nat) (_hk : 1 ≤ k) (_hKk : k ≤ K) :
    0 < rootChildrenAfter K k := by
  simp [rootChildrenAfter]
  omega

end Gadget143

#print axioms Gadget143.gadget_size
#print axioms Gadget143.enough_original_leaves
#print axioms Gadget143.enough_remaining_reservoirs
#print axioms Gadget143.target_vertex_degree
#print axioms Gadget143.reservoir_outside_cutoff
#print axioms Gadget143.root_children_accounting
#print axioms Gadget143.root_outside_cutoff
#print axioms Gadget143.root_children_nonnegative
