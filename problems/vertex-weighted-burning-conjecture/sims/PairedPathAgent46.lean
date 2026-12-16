import Lean

namespace PairedPathAgent46

-- A pair of complementary radii j and L-1-j occupies 2L cells.
theorem pair_length (L j : Nat) (hj : j < L) :
    (2*j+1)+(2*(L-1-j)+1)=2*L := by omega

theorem center_separation (L j : Nat) (hj : j < L) :
    (2*j+1)+(L-1-j)=L+j := by omega

def off (L j : Nat) (rev half : Bool) : Nat :=
  (if rev then L-1-j else j) + (if half then L else 0)

-- All four possible center cells for each pair are disjoint from
-- those of every other pair whose smaller radius is below its mate.
theorem off_injective (L j k : Nat) (o p a b : Bool)
    (hj : 2*j+1 < L) (hk : 2*k+1 < L)
    (h : off L j o a = off L k p b) : j=k ∧ o=p ∧ a=b := by
  cases o <;> cases p <;> cases a <;> cases b <;>
    simp [off] at h ⊢ <;> omega

theorem off_in_slot (L j : Nat) (o a : Bool) (hj : j < L) :
    off L j o a < 2*L := by
  cases o <;> cases a <;> simp [off] <;> omega

-- Hall deficiency on x rows with fewer than x neighboring columns
-- forces at least m missing edges in the complete m-by-m graph.
theorem hall_missing (m x y : Nat) (hx : 1 ≤ x) (hxm : x ≤ m)
    (hy : y < x) : m ≤ x*(m-y) := by
  let z := m-x
  have hz : m = x+z := by omega
  have hzy : z+1 ≤ m-y := by omega
  have hmul : z ≤ x*z := by
    simpa using Nat.mul_le_mul_right z hx
  calc
    m = x+z := hz
    _ ≤ x+x*z := Nat.add_le_add_left hmul x
    _ = x*(z+1) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_comm]
    _ ≤ x*(m-y) := Nat.mul_le_mul_left x hzy

theorem no_deficiency (m missing H : Nat) (hc : 2*missing ≤ H)
    (hH : H < 2*m) : missing < m := by omega

-- Splitting repeated radii into full sets of lengths q or q+1.
theorem group_capacity (g q u : Nat) (hu : u ≤ g) :
    (g-u)*(q*q)+u*((q+1)*(q+1)) = g*(q*q)+u*(2*q+1) := by
  have hq : (q+1)*(q+1) = q*q+(2*q+1) := by
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    omega
  rw [hq, Nat.mul_add, ← Nat.add_assoc, ← Nat.add_mul, Nat.sub_add_cancel hu]

#print axioms pair_length
#print axioms center_separation
#print axioms off_injective
#print axioms off_in_slot
#print axioms hall_missing
#print axioms no_deficiency
#print axioms group_capacity
end PairedPathAgent46
