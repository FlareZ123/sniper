import Std

namespace CyclicStarModAgent69

/-- Main center counts modulo seven never equal the marker residue. -/
theorem main_marker_separation (x : Nat) : (3*x*(x+4)) % 7 ≠ 6 := by
  have h : (3*x*(x+4)) % 7 = (3*(x%7)*((x%7)+4)) % 7 := by
    simp only [Nat.mul_mod, Nat.add_mod, Nat.mod_mod]
  rw [h]
  have b : x % 7 < 7 := Nat.mod_lt _ (by decide)
  have table : ∀ r : Fin 7, (3*r.val*(r.val+4)) % 7 ≠ 6 := by decide
  exact table ⟨x%7,b⟩

/-- Twice a leaf residue equals a consecutive product plus two modulo three. -/
theorem leaf_double_nonzero (x : Nat) : (x*(x+1)+2) % 3 ≠ 0 := by
  have h : (x*(x+1)+2) % 3 = ((x%3)*((x%3)+1)+2) % 3 := by
    simp only [Nat.mul_mod, Nat.add_mod, Nat.mod_mod]
  rw [h]
  have b : x % 3 < 3 := Nat.mod_lt _ (by decide)
  have table : ∀ r : Fin 3, (r.val*(r.val+1)+2) % 3 ≠ 0 := by decide
  exact table ⟨x%3,b⟩

/-- The gap between two adjacent leaf groups exceeds the full marker spread. -/
theorem adjacent_leaf_gap (a j : Nat) : 15*a < 21*a+6+2*j := by omega

/-- Each prefix total separates all later seed degrees. -/
theorem chain_block_separation (lo hi total later d : Nat)
    (positive : 0 < lo) (upper : hi+lo ≤ total) (sep : total < later)
    (bound : d ≤ hi) : d < hi+lo ∧ hi+lo < later := by omega

#print axioms main_marker_separation
#print axioms leaf_double_nonzero
#print axioms adjacent_leaf_gap
#print axioms chain_block_separation

end CyclicStarModAgent69
