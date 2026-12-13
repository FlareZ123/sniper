import Std

namespace SignedNine25

theorem equality_budget (n m : Nat) (hn : n <= 9) (hm : 1 <= m)
    (h : 13 * (m + 1) <= 17 + n) : n = 9 ∧ m = 1 := by omega

theorem strict_budget (r m n : Nat) (hr : 10 <= r) (hm : 1 <= m)
    (hn : n <= r) (h : (r + 4) * (m + 1) <= 17 + n) : False := by
  have h2 : (r + 4) * 2 <= (r + 4) * (m + 1) :=
    Nat.mul_le_mul_left (r + 4) (by omega)
  omega

theorem progression_extensions :
    ([15, 8, 2, 9, 14, 3] : List Nat).Nodup := by decide

end SignedNine25
#print axioms SignedNine25.equality_budget
#print axioms SignedNine25.strict_budget
#print axioms SignedNine25.progression_extensions
