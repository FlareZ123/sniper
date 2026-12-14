import Std

/-
Finite arithmetic certificate for the proposed d=23, ell=8191, order-39
candidate. This file does not formalize class groups, splitting, genus theory,
or the A109 transform.
-/

theorem two_pow_thirteen : 2 ^ 13 = 8192 := by decide

theorem mersenne_8191 : 2 ^ 13 - 1 = 8191 := by decide

theorem prime_thirteen : Nat.Prime 13 := by decide

theorem prime_8191 : Nat.Prime 8191 := by decide

theorem prime_23 : Nat.Prime 23 := by decide

theorem order_8191_pow : 2 ^ 13 % 8191 = 1 := by decide

theorem residue_8191_mod23 : 8191 % 23 = 3 := by decide

theorem seven_squared_mod23 : 7 ^ 2 % 23 = 3 := by decide

theorem residue_8191_mod4 : 8191 % 4 = 3 := by decide

/-- No principal-form representation of 8191 by x^2 + x*y + 6*y^2.
    Completing the square gives z^2 + 23*y^2 = 32764, with
    0 <= y <= 37 and 0 <= z <= 181. -/
theorem no_discriminant_square :
    forall y : Fin 38, forall z : Fin 182,
      z.val * z.val + 23 * y.val * y.val = 32764 -> False := by decide
