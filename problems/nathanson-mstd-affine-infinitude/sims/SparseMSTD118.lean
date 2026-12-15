import Std

namespace SparseMSTD118

-- The deterministic sparse common fringe consists of an initial interval
-- and a progression, both beginning at offset 7.
theorem sparse_basis (b T s : Nat) (hb : 0 < b) (hs : 14 ≤ s) (hT : s ≤ T) :
    ∃ x y : Nat, x + y = s ∧ 7 ≤ x ∧ x < 7+b ∧ x ≤ T ∧
      (∃ j : Nat, y = 7+j*b) ∧ y ≤ T := by
  let r := (s-14) % b
  let j := (s-14) / b
  have hr : r < b := Nat.mod_lt _ hb
  have he : r + j*b = s-14 := by
    simpa [r, j, Nat.mul_comm] using Nat.mod_add_div (s-14) b
  refine ⟨7+r, 7+j*b, ?_, ?_, ?_, ?_, ⟨j,rfl⟩, ?_⟩ <;> omega

-- A binomial summand with free positions M and current free chosen count J
-- has forward ratio (M-J)/(J+1); in the sparse band it is at least 3/2.
theorem sparse_binomial_margin (n M K J : Nat) (hM : 3*n ≤ 4*M)
    (hK : 4*K+4 ≤ n) (hJ : J ≤ K) : 3*(J+1) ≤ 2*(M-J) := by omega

-- Fixed positions are compatible with a remaining sample of density q/2.
theorem remaining_count (K a : Nat) (ha : 2*a ≤ K) : K ≤ 2*(K-a) := by omega

#print axioms sparse_basis
#print axioms sparse_binomial_margin
#print axioms remaining_count

end SparseMSTD118
