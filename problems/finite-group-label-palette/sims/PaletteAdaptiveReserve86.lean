import Std

namespace PaletteAdaptiveReserve86

/-- A genuine comparison is a safe selectable center pair. -/
theorem genuine_capacity (k c : Nat) (hc : c < k) : 1 ≤ k-c := by omega

/-- In a virtual-only bundle at least one of the two allowed neighbor
    high bits permits a single aligned pair. -/
theorem virtual_capacity (k c d : Nat) (hk : 1 ≤ k) (hcd : c+d ≤ k) :
    1 ≤ k-c ∨ 1 ≤ k-d := by omega

/-- Once a common boundary response fixes the center parity, either
    high bit matches its exact mod-four red residue. -/
theorem center_high_bit (D J : Nat) (hp : J%2=((D+1)/2)%2) :
    ∃ a : Nat, a<2 ∧ J%4=((D+1)/2+2*a)%4 := by
  by_cases h : J%4=((D+1)/2)%4
  · exact ⟨0,by omega,by omega⟩
  · exact ⟨1,by omega,by omega⟩

/-- Boundary output parity determines the least binary center count,
    regardless of the neighbor high bit. -/
theorem row_response_parity (C p b : Int) :
    ∃ j : Int, 0 ≤ j ∧ j ≤ 1 ∧ (C+j+2*b)%2=p%2 := by
  refine ⟨(p-C)%2,?_,?_,?_⟩ <;> omega

/-- The selected common row signatures remain compatible after adding
    an even number of high-bit-dependent shifts of size two. -/
theorem even_twist (J n a : Nat) (hn : n%2=0) (ha : a<2) :
    (J+2*n*a)%4=J%4 := by
  have h : a=0 ∨ a=1 := by omega
  rcases h with h | h <;> simp [h] <;> omega

#print axioms genuine_capacity
#print axioms virtual_capacity
#print axioms center_high_bit
#print axioms row_response_parity
#print axioms even_twist

end PaletteAdaptiveReserve86
