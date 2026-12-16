import Lean

/- Exact integer rounding used by the multi-level core-intersection threshold. -/
theorem div_add_one_mul_gt (x y : Nat) (hy : 0 < y) :
    (x / y + 1) * y > x := by
  have hmod : x % y < y := Nat.mod_lt x hy
  have hdiv : x % y + y * (x / y) = x := Nat.mod_add_div x y
  calc
    (x / y + 1) * y = y * (x / y) + y := by
      simp [Nat.mul_add, Nat.mul_comm]
    _ > y * (x / y) + x % y := by
      simpa [Nat.add_comm] using Nat.add_lt_add_right hmod (y * (x / y))
    _ = x := by simpa [Nat.add_comm] using hdiv

/- Core-only binomial recursion kernel-checks the numerical example. -/
def binom : Nat -> Nat -> Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => binom n k + binom n (k + 1)

example : binom 7 5 = 21 := by decide
example : binom 6 5 = 6 := by decide
example : (12 * binom 6 5) / binom 7 5 + 1 = 4 := by decide
example : binom 8 2 = 28 := by decide
example : 4 * binom 7 5 > 12 * binom 6 5 := by decide
