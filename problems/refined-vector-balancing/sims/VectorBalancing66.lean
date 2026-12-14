import Std

namespace RefinedVectorBalancing66

def oddCount : List Nat → Nat
  | [] => 0
  | x :: xs => (if x % 2 = 1 then 1 else 0) + oddCount xs

theorem oddCount_le_length (xs : List Nat) : oddCount xs ≤ xs.length := by
  induction xs with
  | nil => simp [oddCount]
  | cons x xs ih =>
      simp only [oddCount, List.length_cons]
      split <;> omega

theorem oddCount_mod_two_eq_sum_mod_two (xs : List Nat) :
    oddCount xs % 2 = xs.sum % 2 := by
  induction xs with
  | nil => simp [oddCount]
  | cons x xs ih =>
      simp only [oddCount, List.sum_cons]
      split <;> omega

theorem parity_mismatch_odd_count_lt_dimension
    (d : Nat) (xs : List Nat) (hlen : xs.length = d)
    (hpar : xs.sum % 2 ≠ d % 2) : oddCount xs ≤ d - 1 := by
  have hle := oddCount_le_length xs
  have hne : oddCount xs ≠ d := by
    intro heq
    have hp := oddCount_mod_two_eq_sum_mod_two xs
    rw [heq] at hp
    exact hpar hp.symm
  omega

end RefinedVectorBalancing66
