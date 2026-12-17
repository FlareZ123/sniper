import Lean
namespace AwanLocalPrime11

def A (n : Nat) : Nat := n^2 + 5*n + 5

theorem A_mod_11 (n : Nat) :
    A n % 11 = 0 ∨ A n % 11 = 1 ∨ A n % 11 = 5 ∨
    A n % 11 = 7 ∨ A n % 11 = 8 ∨ A n % 11 = 10 := by
  have hlt : n % 11 < 11 := Nat.mod_lt _ (by decide)
  have hcases : n % 11 = 0 ∨ n % 11 = 1 ∨ n % 11 = 2 ∨
      n % 11 = 3 ∨ n % 11 = 4 ∨ n % 11 = 5 ∨ n % 11 = 6 ∨
      n % 11 = 7 ∨ n % 11 = 8 ∨ n % 11 = 9 ∨ n % 11 = 10 := by omega
  rcases hcases with h | h | h | h | h | h | h | h | h | h | h <;>
    simp [A, Nat.add_mod, Nat.mul_mod, Nat.pow_mod, h]

theorem A_pair_mod_11 (a b : Nat)
    (h : (A a * A a + A b * A b) % 11 = 2) :
    (A a % 11 = 1 ∨ A a % 11 = 10) ∧
    (A b % 11 = 1 ∨ A b % 11 = 10) := by
  have ha := A_mod_11 a
  have hb := A_mod_11 b
  have hsum : ((A a % 11) * (A a % 11) % 11 +
      (A b % 11) * (A b % 11) % 11) % 11 = 2 := by
    simpa [Nat.add_mod, Nat.mul_mod] using h
  rcases ha with ha | ha | ha | ha | ha | ha
  all_goals rcases hb with hb | hb | hb | hb | hb | hb
  all_goals
    simp [ha, hb] at hsum
  all_goals simp [ha, hb]

theorem represented_pair_mod_11 (a b D : Nat)
    (hlevel : A a * A a + A b * A b = 24*D+2)
    (hD : 11 ∣ D) :
    (A a % 11 = 1 ∨ A a % 11 = 10) ∧
    (A b % 11 = 1 ∨ A b % 11 = 10) := by
  apply A_pair_mod_11
  rw [hlevel]
  have hDmod : D % 11 = 0 := (Nat.dvd_iff_mod_eq_zero).mp hD
  omega

end AwanLocalPrime11
