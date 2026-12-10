import Std

namespace CycleAbs53

-- The endpoint coefficient inequality in the hyperbolic-series proof.
theorem pow3_ge (m : Nat) : 5 <= (3 : Nat) ^ (3 + m) := by
  induction m with
  | zero => decide
  | succ m ih =>
    simp only [Nat.add_succ, Nat.pow_succ]
    omega

theorem coefficient_ge (m : Nat) : 4 * (2 : Nat) ^ (3 + m) <= (3 : Nat) ^ (3 + m) + 5 := by
  induction m with
  | zero => decide
  | succ m ih =>
    have h := pow3_ge m
    simp only [Nat.add_succ, Nat.pow_succ]
    omega

theorem first_coefficient : 4 * (2 : Nat) ^ 1 = (3 : Nat) ^ 1 + 5 := by decide
theorem third_coefficient : 4 * (2 : Nat) ^ 3 = (3 : Nat) ^ 3 + 5 := by decide

-- (sqrt 3)^6 >= (2^(2/3))^6, the threshold-range check.
theorem threshold_range : (3 : Nat) ^ 3 >= 2 ^ 4 := by decide

#print axioms pow3_ge
#print axioms coefficient_ge
#print axioms first_coefficient
#print axioms third_coefficient
#print axioms threshold_range

end CycleAbs53
