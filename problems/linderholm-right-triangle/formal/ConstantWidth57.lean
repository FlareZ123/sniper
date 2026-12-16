import Std.Tactic

set_option warningAsError true

theorem invisible_freq (n : Nat) (hn : 3 ≤ n)
    (hr : n % 8 = 1 ∨ n % 8 = 7) : 7 ≤ n := by omega

theorem visible_freq (n : Nat) (hr : n % 8 = 3 ∨ n % 8 = 5) : 3 ≤ n := by omega

theorem invisible_spectral_gap (n : Nat) (hn : 7 ≤ n) : 48 ≤ n*n-1 := by
  have h := Nat.mul_le_mul hn hn
  omega

theorem full_spectral_gap (n : Nat) (hn : 3 ≤ n) : 8 ≤ n*n-1 := by
  have h := Nat.mul_le_mul hn hn
  omega

theorem ratio_below_two_rational : 24 * (3415 : Nat)^2 < 2*47*3140*1000 := by decide

theorem monotone_bound_rational : 24*(1000+1415 : Nat) < 89*1000 := by decide

#print axioms invisible_freq
#print axioms visible_freq
#print axioms invisible_spectral_gap
#print axioms full_spectral_gap
#print axioms ratio_below_two_rational
#print axioms monotone_bound_rational

theorem remaining_invisible_freq (n : Nat) (hn : 7 < n)
    (hr : n % 8 = 1 ∨ n % 8 = 7) : 9 ≤ n := by omega

theorem remaining_invisible_gap (n : Nat) (hn : 9 ≤ n) : 80 ≤ n*n-1 := by
  have h := Nat.mul_le_mul hn hn
  omega

theorem refined_area_improvement_rational : 8*(1000 : Nat)^2 < 3140^2 := by decide

#print axioms remaining_invisible_freq
#print axioms remaining_invisible_gap
#print axioms refined_area_improvement_rational
