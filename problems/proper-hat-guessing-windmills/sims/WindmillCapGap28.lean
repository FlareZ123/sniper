import Std
namespace WindmillAgent28
-- Doubling all edge counts avoids division and rounding.
theorem capEdgeGap (r : Nat) (hr : 3 ≤ r) :
    2*(2*(3*r+1)+(r-2)*(r-1)) + (3*r+1)*(r+1) < (3*r+1)*(3*r) := by
  obtain ⟨k, hk⟩ : ∃ k : Nat, r = k+3 := ⟨r-3, by omega⟩
  subst r
  have h2 : k+3-2 = k+1 := by omega
  have h1 : k+3-1 = k+2 := by omega
  rw [h2,h1]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
  rw [Nat.mul_left_comm k 3 k]
  omega
#print axioms capEdgeGap
end WindmillAgent28
