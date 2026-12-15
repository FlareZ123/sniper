import Std
namespace RankSevenPrime37

theorem prime_7 : Nat.Prime 7 := by decide
theorem prime_17 : Nat.Prime 17 := by decide
theorem prime_37 : Nat.Prime 37 := by decide

/-- Squared Hadamard margins for the exact threshold primes 7, 17, and 37. -/
theorem hadamard_margin_7 (k : Nat) (hk : 1 <= k) (hk5 : k <= 5) :
    (k+1)^(k+1) < 7^2 * 4^k := by
  have hcases : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 := by omega
  rcases hcases with h | h | h | h | h
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide

theorem hadamard_margin_17 (k : Nat) (hk : 1 <= k) (hk6 : k <= 6) :
    (k+1)^(k+1) < 17^2 * 4^k := by
  have hcases : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 := by omega
  rcases hcases with h | h | h | h | h | h
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide

theorem hadamard_margin_37 (k : Nat) (hk : 1 <= k) (hk7 : k <= 7) :
    (k+1)^(k+1) < 37^2 * 4^k := by
  have hcases : k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 := by omega
  rcases hcases with h | h | h | h | h | h | h
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide
  · subst k; decide

theorem determinant_abs_lt_of_margin (p k d : Nat)
    (hm : (k+1)^(k+1) < p^2 * 4^k)
    (h : d^2 * 4^k <= (k+1)^(k+1)) : d < p := by
  by_cases hd0 : d < p
  · exact hd0
  · have hd : p <= d := Nat.le_of_not_gt hd0
    have hp : p^2 <= d^2 := Nat.pow_le_pow_left hd 2
    have hpow : p^2 * 4^k <= d^2 * 4^k := Nat.mul_le_mul_right (4^k) hp
    have hchain : p^2 * 4^k <= (k+1)^(k+1) := Nat.le_trans hpow h
    exfalso
    exact (Nat.not_le_of_gt hm) hchain

theorem nonzero_minor_survives_of_margin (p k d : Nat)
    (hm : (k+1)^(k+1) < p^2 * 4^k)
    (hd : 0 < d)
    (h : d^2 * 4^k <= (k+1)^(k+1)) : d % p ≠ 0 := by
  have hb := determinant_abs_lt_of_margin p k d hm h
  rw [Nat.mod_eq_of_lt hb]
  exact Nat.ne_of_gt hd

theorem determinant_abs_lt_7 (k d : Nat) (hk : 1 <= k) (hk5 : k <= 5)
    (h : d^2 * 4^k <= (k+1)^(k+1)) : d < 7 :=
  determinant_abs_lt_of_margin 7 k d (hadamard_margin_7 k hk hk5) h

theorem determinant_abs_lt_17 (k d : Nat) (hk : 1 <= k) (hk6 : k <= 6)
    (h : d^2 * 4^k <= (k+1)^(k+1)) : d < 17 :=
  determinant_abs_lt_of_margin 17 k d (hadamard_margin_17 k hk hk6) h

theorem determinant_abs_lt_37 (k d : Nat) (hk : 1 <= k) (hk7 : k <= 7)
    (h : d^2 * 4^k <= (k+1)^(k+1)) : d < 37 :=
  determinant_abs_lt_of_margin 37 k d (hadamard_margin_37 k hk hk7) h

#print axioms RankSevenPrime37.prime_7
#print axioms RankSevenPrime37.prime_17
#print axioms RankSevenPrime37.prime_37
#print axioms RankSevenPrime37.hadamard_margin_7
#print axioms RankSevenPrime37.hadamard_margin_17
#print axioms RankSevenPrime37.hadamard_margin_37
#print axioms RankSevenPrime37.determinant_abs_lt_7
#print axioms RankSevenPrime37.determinant_abs_lt_17
#print axioms RankSevenPrime37.determinant_abs_lt_37
