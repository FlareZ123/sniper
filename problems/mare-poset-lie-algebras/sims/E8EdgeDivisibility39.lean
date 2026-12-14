import Std.Tactic

/- Arithmetic kernel companion for the E8 trace-moment obstruction.
   The Lie-theoretic and poset reductions are proved in the manuscript;
   this file checks the root-moment constants and divisibility deduction. -/

theorem e8_integer_roots_with_nonzero_first_coordinate : 7 * 2 * 2 = 28 := by
  decide

theorem e8_half_roots_total : 2 * 2 ^ 6 = 128 := by
  decide

theorem e8_half_roots_each_first_sign : 2 ^ 6 = 64 := by
  decide

theorem e8_root_moments :
    28 + 128 * 1 / 4 = 60 ∧
    28 + 128 * 1 / 16 = 36 ∧
    28 + 128 * 1 / 64 = 30 := by
  decide

theorem e8_edge_count_divisible_30 (m : Nat)
    (h6 : 900 ∣ m ^ 3) : 30 ∣ m := by
  have h2cube : 2 ∣ m ^ 3 := Nat.dvd_trans (by decide) h6
  have h3cube : 3 ∣ m ^ 3 := Nat.dvd_trans (by decide) h6
  have h5cube : 5 ∣ m ^ 3 := Nat.dvd_trans (by decide) h6
  have hm2 : m ^ 3 % 2 = 0 := Nat.mod_eq_zero_of_dvd h2cube
  have hm3 : m ^ 3 % 3 = 0 := Nat.mod_eq_zero_of_dvd h3cube
  have hm5 : m ^ 3 % 5 = 0 := Nat.mod_eq_zero_of_dvd h5cube
  have hrem2 : m % 2 = 0 := by
    have hh : (m % 2) ^ 3 % 2 = 0 := by simpa [Nat.pow_mod] using hm2
    have hcases : m % 2 = 0 ∨ m % 2 = 1 := by omega
    rcases hcases with h | h <;> simp_all
  have hrem3 : m % 3 = 0 := by
    have hh : (m % 3) ^ 3 % 3 = 0 := by simpa [Nat.pow_mod] using hm3
    have hcases : m % 3 = 0 ∨ m % 3 = 1 ∨ m % 3 = 2 := by omega
    rcases hcases with h | h | h <;> simp_all
  have hrem5 : m % 5 = 0 := by
    have hh : (m % 5) ^ 3 % 5 = 0 := by simpa [Nat.pow_mod] using hm5
    have hcases : m % 5 = 0 ∨ m % 5 = 1 ∨ m % 5 = 2 ∨ m % 5 = 3 ∨ m % 5 = 4 := by omega
    rcases hcases with h | h | h | h | h <;> simp_all
  have h2 : 2 ∣ m := Nat.dvd_of_mod_eq_zero hrem2
  have h3 : 3 ∣ m := Nat.dvd_of_mod_eq_zero hrem3
  have h5 : 5 ∣ m := Nat.dvd_of_mod_eq_zero hrem5
  have h6' : 6 ∣ m := by
    have hh := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 2 3) h2 h3
    simpa using hh
  exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : Nat.Coprime 6 5) h6' h5

theorem e8_scaled_edge_count_divisible_30 (r m : Nat)
    (h6 : 900 * r ^ 2 ∣ m ^ 3) : 30 ∣ m := by
  apply e8_edge_count_divisible_30 m
  exact Nat.dvd_trans (Nat.dvd_mul_right 900 (r ^ 2)) h6

#print axioms e8_integer_roots_with_nonzero_first_coordinate
#print axioms e8_half_roots_total
#print axioms e8_half_roots_each_first_sign
#print axioms e8_root_moments
#print axioms e8_edge_count_divisible_30
#print axioms e8_scaled_edge_count_divisible_30

theorem e8_component_edge_count_bound (r c k m : Nat)
    (hk : 248 * r <= k) (hc : c <= r) (hm : k - c <= m) :
    247 * r <= m := by
  omega

#print axioms e8_component_edge_count_bound
