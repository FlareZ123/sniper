import Std
namespace RankSevenPrime37

/-- The order-seven 0/1 Hadamard bound has strict margin below 37;
    the seven inequalities are the exact squared bounds. -/
theorem hadamard_margin (k : Nat) (hk : 1 <= k) (hk7 : k <= 7) :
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

theorem determinant_abs_lt_37 (k d : Nat) (hk : 1 <= k) (hk7 : k <= 7)
    (h : d^2 * 4^k <= (k+1)^(k+1)) : d < 37 := by
  have hm := hadamard_margin k hk hk7
  by_cases hd0 : d < 37
  · exact hd0
  · have hd : 37 <= d := Nat.le_of_not_gt hd0
    have hp : 37^2 <= d^2 := Nat.pow_le_pow_left hd 2
    have hpow : 37^2 * 4^k <= d^2 * 4^k := Nat.mul_le_mul_right (4^k) hp
    have hchain : 37^2 * 4^k <= (k+1)^(k+1) := Nat.le_trans hpow h
    exfalso
    exact (Nat.not_le_of_gt hm) hchain

/-- A nonzero integer minor of order at most seven cannot vanish modulo 37
    when it satisfies the 0/1 Hadamard determinant bound. -/
theorem nonzero_minor_survives (k d : Nat) (hk : 1 <= k) (hk7 : k <= 7)
    (hd : 0 < d) (h : d^2 * 4^k <= (k+1)^(k+1)) : d % 37 ≠ 0 := by
  have hb := determinant_abs_lt_37 k d hk hk7 h
  rw [Nat.mod_eq_of_lt hb]
  exact Nat.ne_of_gt hd

end RankSevenPrime37

#print axioms RankSevenPrime37.hadamard_margin
#print axioms RankSevenPrime37.determinant_abs_lt_37
#print axioms RankSevenPrime37.nonzero_minor_survives
