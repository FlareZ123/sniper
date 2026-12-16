import Std
theorem eval_budget (m : Nat) (h1 : 4 ≤ m) (h2 : m ≤ 15) : 1 ≤ m - 3 ∧ m - 3 ≤ 12 := by omega
theorem active_budget (k n : Nat) (hk : k ≤ 8) (hn : 13 - (k - 4) ≤ n) : 9 ≤ n := by omega
theorem unit_slice_count (s t : Nat) (hs : s + 2 = 15) (ht : s + t = 17) : s = 13 ∧ t = 4 := by omega
theorem missing_count (s e : Nat) (hs : s + 2 = 15) (he : s + 1 + e = 18) : e = 4 := by omega
#print axioms eval_budget
#print axioms active_budget
#print axioms unit_slice_count
#print axioms missing_count
