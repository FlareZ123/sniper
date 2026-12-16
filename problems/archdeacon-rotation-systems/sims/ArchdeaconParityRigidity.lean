import Std
namespace ArchdeaconParityRigidity

-- A formal incidence row for the binary edge-vertex switch x_(ab,c).
-- Six vertices suffice for the disjoint-triangle product identity.
def switchVar (a b c : Nat) : Nat :=
  1 <<< (36 * min a b + 6 * max a b + c)
def pairRow (a b c d : Nat) : Nat :=
  switchVar a b c ^^^ switchVar a b d ^^^
  switchVar c d a ^^^ switchVar c d b

-- The XOR of all nine pairs of edges from two disjoint triangles is zero.
theorem triangle_product :
  pairRow 0 1 2 3 ^^^ pairRow 0 1 2 4 ^^^ pairRow 0 1 3 4 ^^^
  pairRow 0 5 2 3 ^^^ pairRow 0 5 2 4 ^^^ pairRow 0 5 3 4 ^^^
  pairRow 1 5 2 3 ^^^ pairRow 1 5 2 4 ^^^ pairRow 1 5 3 4 = 0 := by decide

-- The number of disagreeing unordered pairs for a binary profile of weight k.
-- This is at least ceil(m/2) times the minority size.
theorem minority_product (m k : Nat) (hk : k ≤ m) :
    ((m+1)/2) * min k (m-k) ≤ k*(m-k) := by
  by_cases h : k ≤ m-k
  · rw [Nat.min_eq_left h]
    have hb : (m+1)/2 ≤ m-k := by omega
    simpa [Nat.mul_comm] using Nat.mul_le_mul_right k hb
  · have hb : m-k ≤ k := by omega
    rw [Nat.min_eq_right hb]
    have hc : (m+1)/2 ≤ k := by omega
    exact Nat.mul_le_mul_right (m-k) hc

-- If the profile is balanced, one half of m must be saved beyond modal.
-- This arithmetic is the numerator of the quadratic even-flip obstruction.
theorem balanced_budget (m : Nat) (he : m%2=0) :
    4*((m+1)/2)*(m/2) = m*m := by
  have h : m=2*(m/2) := by omega
  have h' : (m+1)/2=m/2 := by omega
  rw [h']
  calc
    4*(m/2)*(m/2) = (2*(m/2))*(2*(m/2)) := by
      change (2*2)*(m/2)*(m/2) = (2*(m/2))*(2*(m/2))
      ac_rfl
    _ = m*m := by rw [← h]

end ArchdeaconParityRigidity
#print axioms ArchdeaconParityRigidity.triangle_product
#print axioms ArchdeaconParityRigidity.minority_product
#print axioms ArchdeaconParityRigidity.balanced_budget
