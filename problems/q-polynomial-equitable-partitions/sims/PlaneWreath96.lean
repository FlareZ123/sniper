import Std

namespace PlaneWreath96

theorem odd_square_mod_four (a : Int) (ha : a % 2 = 1) : a*a % 4 = 1 := by
  have h : a % 4 = 1 ∨ a % 4 = 3 := by omega
  rw [Int.mul_emod]
  rcases h with h | h <;> rw [h] <;> decide

theorem no_order_four_mod_four (a : Int) (ha : a % 2 = 1) :
    a*a % 4 ≠ (-1 : Int) % 4 := by
  rw [odd_square_mod_four a ha]
  decide

theorem parity_coupling_cancel (i j k : Int)
    (h : i % 2 = j % 2) (hk : k % 2 = 0) :
    (i + k) % 2 = j % 2 := by omega

-- A symmetric four-cycle circulant quotient has row (a,b,c,b).
-- Grouping two consecutive cells into each half is equitable.
def q (a b c : Nat) (i j : Nat) : Nat :=
  match (j + 4 - i) % 4 with
  | 0 => a
  | 2 => c
  | _ => b

theorem consecutive_halves (a b c : Nat) :
  q a b c 0 0 + q a b c 0 1 = q a b c 1 0 + q a b c 1 1 ∧
  q a b c 0 2 + q a b c 0 3 = q a b c 1 2 + q a b c 1 3 ∧
  q a b c 2 0 + q a b c 2 1 = q a b c 3 0 + q a b c 3 1 ∧
  q a b c 2 2 + q a b c 2 3 = q a b c 3 2 + q a b c 3 3 := by
  simp [q, Nat.add_comm]

#print axioms odd_square_mod_four
#print axioms no_order_four_mod_four
#print axioms parity_coupling_cancel
#print axioms consecutive_halves

end PlaneWreath96
