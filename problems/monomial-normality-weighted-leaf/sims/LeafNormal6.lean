import Std

namespace LeafNormal6

/-- c old factors already carry x; a is the x budget; t is a witness
    for membership in (x,H)^k. Allocate r fresh-ideal factors. -/
theorem allocation (k a c t : Nat) (hc : c ≤ k) (hca : c ≤ a)
    (ht : t ≤ k) (hat : k - t ≤ a) :
    ∃ r : Nat, r ≤ t ∧ r ≤ k - c ∧ k - r ≤ a ∧
      c + (k - c - r) = k - r := by
  refine ⟨k-a, ?_, ?_, ?_, ?_⟩ <;> omega

theorem capacity (k a t : Nat) (ht : t ≤ k) :
    k - t ≤ a ↔ k - a ≤ t := by omega

theorem scale_deficit (k a q : Nat) : k*q-a*q = (k-a)*q := by
  exact (Nat.sub_mul k a q).symm

end LeafNormal6

#print axioms LeafNormal6.allocation
#print axioms LeafNormal6.capacity
#print axioms LeafNormal6.scale_deficit
