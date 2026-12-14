import Std

/-
Elementary arithmetic certificate for the proposed (d, ell, t) = (7, 23, 11)
local component in k5-order11-local-obstruction-agent46.md.

This file formalizes only the finite arithmetic. It does NOT formalize the
class-number, genus-theory, local-transform, or exact-order-isolation claims.
-/

theorem two_pow_eleven : 2 ^ 11 = 2048 := by decide

theorem factorization_two_pow_eleven :
    2 ^ 11 - 1 = 23 * 89 := by decide

theorem prime_eleven : Nat.Prime 11 := by decide

theorem prime_twenty_three : Nat.Prime 23 := by decide

theorem prime_eighty_nine : Nat.Prime 89 := by decide

theorem split_23_in_minus7_form :
    23 = 4 ^ 2 + 7 * 1 ^ 2 := by decide

theorem order_23_certificate :
    2 ^ 11 % 23 = 1 ∧ 2 % 23 ≠ 1 := by decide

theorem residue_89_mod7 : 89 % 7 = 5 := by decide

theorem five_not_a_square_mod7 :
    ∀ x : Fin 7, x * x ≠ 5 := by decide

theorem residue_23_mod7 : 23 % 7 = 2 := by decide

theorem two_not_one_mod23 : 2 % 23 ≠ 1 := by decide
