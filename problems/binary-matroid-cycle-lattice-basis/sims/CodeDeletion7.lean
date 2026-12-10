import Lean

namespace CodeDeletion7

-- A vanished size-two support has residual exactly one iff both
-- its fundamental coordinates are selected.
theorem pair_residual (x y : Nat) (hx : x <= 1) (hy : y <= 1) :
    (x+y)/2=x*y := by
  have h1 : x=0 ∨ x=1 := by omega
  have h2 : y=0 ∨ y=1 := by omega
  rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> decide

-- Difference of nested supports S and S union {deleted coordinate}.
theorem nested_residual (n b : Nat) (hb : b<=1) :
    (n+b)/2-n/2=b*(n%2) := by
  have h : b=0 ∨ b=1 := by omega
  rcases h with rfl | rfl <;> simp <;> omega

-- If all coordinates of a subset residual vanish except one, a
-- realizing selected pair is supported on that single coordinate.
theorem residual_zero (n : Nat) : n/2=0 ↔ n<=1 := by omega
theorem residual_positive (n : Nat) : 0<n/2 ↔ 2<=n := by omega

-- Mod-two rank deficiency forces at least its power of two in any
-- integer lattice index. The elementary scalar step for counting cosets.
theorem pow_index (d r : Nat) (h : r<=d) :
    2^r * 2^(d-r)=2^d := by rw [← Nat.pow_add]; congr 1; omega

#print axioms pair_residual
#print axioms nested_residual
#print axioms residual_zero
#print axioms residual_positive
#print axioms pow_index
end CodeDeletion7
