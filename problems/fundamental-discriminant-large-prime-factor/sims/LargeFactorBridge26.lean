import Lean

/-!
# Finite arithmetic bridge for the fundamental-discriminant large-factor proof

The analytic inputs (squarefree density in the progressions 4k±1 and
Mertens' reciprocal-prime theorem) are not formalized here. This file checks
the exact finite inequalities used after choosing the prime-factor cutoff.
-/

/-- A factor whose square exceeds the largest admissible d=4k+1 also
exceeds every discriminant in the progression up to X. -/
theorem large_factor_beats_plus_discriminant
    (X k p : Nat) (hk : k ≤ X)
    (hp : 4 * X + 1 < p * p) : 4 * k + 1 < p * p := by
  omega

/-- The same bound for the original norm convention d=4k-1. -/
theorem large_factor_beats_minus_discriminant
    (X k p : Nat) (hk : k ≤ X)
    (hp : 4 * X - 1 < p * p) : 4 * k - 1 < p * p := by
  omega

/-- If both factors exceed y and y² exceeds X+2, their product cannot divide
any positive m≤X+2. Primality is not needed for this arithmetic implication. -/
theorem no_two_large_factors_divide
    (X m y p q : Nat) (hmpos : 0 < m) (hmbound : m ≤ X + 2)
    (hcutoff : X + 2 < y * y) (hp : y < p) (hq : y < q)
    (hdiv : p * q ∣ m) : False := by
  have hyy : y * y < (y + 1) * (y + 1) :=
    Nat.mul_self_lt_mul_self (Nat.lt_succ_self y)
  have hpq : (y + 1) * (y + 1) ≤ p * q :=
    Nat.mul_le_mul (Nat.succ_le_of_lt hp) (Nat.succ_le_of_lt hq)
  have hlarge : X + 2 < p * q := by omega
  have hdivle : p * q ≤ m := Nat.le_of_dvd hmpos hdiv
  omega

#print axioms large_factor_beats_plus_discriminant
#print axioms large_factor_beats_minus_discriminant
#print axioms no_two_large_factors_divide
