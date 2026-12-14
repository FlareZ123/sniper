import Std.Tactic

/- Arithmetic kernel companion for the E8 trace-moment obstruction.
   The Lie-theoretic and poset reductions are proved in the manuscript;
   this file checks the root-moment constants and divisibility deduction. -/

theorem e8_root_moments :
    28 + 128 * 1 / 4 = 60 ∧
    28 + 128 * 1 / 16 = 36 ∧
    28 + 128 * 1 / 64 = 30 := by
  decide

theorem e8_edge_count_divisible_30 (m : Nat)
    (h4 : 25 ∣ m ^ 2) (h6 : 900 ∣ m ^ 3) : 30 ∣ m := by
  have hm25 : m ^ 2 % 25 = 0 := Nat.mod_eq_zero_of_dvd h4
  have hmod25 : (m % 25) ^ 2 % 25 = 0 := by
    simpa [Nat.pow_mod] using hm25
  have hrem25 : m % 25 % 5 = 0 := by
    have hlt : m % 25 < 25 := Nat.mod_lt _ (by omega)
    have hcases : m % 25 = 0 ∨ m % 25 = 1 ∨ m % 25 = 2 ∨ m % 25 = 3 ∨ m % 25 = 4 ∨
        m % 25 = 5 ∨ m % 25 = 6 ∨ m % 25 = 7 ∨ m % 25 = 8 ∨ m % 25 = 9 ∨
        m % 25 = 10 ∨ m % 25 = 11 ∨ m % 25 = 12 ∨ m % 25 = 13 ∨ m % 25 = 14 ∨
        m % 25 = 15 ∨ m % 25 = 16 ∨ m % 25 = 17 ∨ m % 25 = 18 ∨ m % 25 = 19 ∨
        m % 25 = 20 ∨ m % 25 = 21 ∨ m % 25 = 22 ∨ m % 25 = 23 ∨ m % 25 = 24 := by omega
    rcases hcases with h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h | h
    all_goals subst_vars <;> simp_all
  have h5mod : m % 5 = 0 := by
    have hEq := Nat.mod_mul_right_mod m 5 5
    simpa [hrem25] using hEq.symm
  have h5 : 5 ∣ m := Nat.dvd_of_mod_eq_zero h5mod
  have h2cube : 2 ∣ m ^ 3 := Nat.dvd_trans (by decide) h6
  have h3cube : 3 ∣ m ^ 3 := Nat.dvd_trans (by decide) h6
  have hm2 : m ^ 3 % 2 = 0 := Nat.mod_eq_zero_of_dvd h2cube
  have hm3 : m ^ 3 % 3 = 0 := Nat.mod_eq_zero_of_dvd h3cube
  have hrem2 : m % 2 = 0 := by
    have hh : (m % 2) ^ 3 % 2 = 0 := by simpa [Nat.pow_mod] using hm2
    have hcases : m % 2 = 0 ∨ m % 2 = 1 := by omega
    rcases hcases with h | h <;> simp_all
  have hrem3 : m % 3 = 0 := by
    have hh : (m % 3) ^ 3 % 3 = 0 := by simpa [Nat.pow_mod] using hm3
    have hcases : m % 3 = 0 ∨ m % 3 = 1 ∨ m % 3 = 2 := by omega
    rcases hcases with h | h | h <;> simp_all
  have h2 : 2 ∣ m := Nat.dvd_of_mod_eq_zero hrem2
  have h3 : 3 ∣ m := Nat.dvd_of_mod_eq_zero hrem3
  have h6 : 6 ∣ m := by
    have hh := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 2 3) h2 h3
    simpa using hh
  exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 6 5) h6 h5

#print axioms e8_root_moments
#print axioms e8_edge_count_divisible_30
