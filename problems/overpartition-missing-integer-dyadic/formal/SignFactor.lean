import Lean

/--
In a ring, an involution x satisfies (1 - x)^2 = 2(1 - x).
This is the exact group-ring identity behind repeated sign-difference
factors when the group element has order two.
-/
theorem sign_factor_square {R : Type} [Ring R] (x : R) (hx : x * x = 1) :
    (1 - x) * (1 - x) = 2 * (1 - x) := by
  calc
    (1 - x) * (1 - x) = 1 - x - x + x * x := by
      simp [sub_mul, mul_sub, mul_one, one_mul, sub_eq_add_neg, add_assoc, add_comm, add_left_comm]
    _ = 1 - x - x + 1 := by rw [hx]
    _ = 2 * (1 - x) := by
      simp [two_mul, sub_eq_add_neg, add_assoc, add_comm, add_left_comm]

/--
Consequently k+1 copies of the sign-difference factor equal
2^k times one copy. In a ring of characteristic 2^s this vanishes
for k >= s, but the first s layers can be nonzero.
-/
theorem sign_factor_pow {R : Type} [CommRing R] (x : R) (hx : x * x = 1) (k : Nat) :
    (1 - x) ^ (k + 1) = (2 : R) ^ k * (1 - x) := by
  induction k with
  | zero => simp
  | succ k ih =>
      rw [pow_succ, ih, sign_factor_square x hx]
      simp [pow_succ, mul_assoc]
