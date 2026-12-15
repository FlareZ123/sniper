import Lean
namespace AwanSquareReduction63

def A (n : Int) : Int := n^2 + 5*n + 5
def C4 (n : Int) : Int := (n+1)*(n+2)*(n+3)*(n+4)

theorem square_identity (n : Int) : A n * A n = C4 n + 1 := by
  unfold A C4
  grind

theorem difference_identity (a b : Int) : A b - A a = (b-a)*(b+a+5) := by
  unfold A
  grind

theorem positive (a : Int) (ha : 0 ≤ a) : 0 < A a := by
  unfold A
  have h1 : 0 ≤ a^2 := Int.sq_nonneg a
  have h2 : 0 ≤ 5*a := by omega
  omega

theorem monotone_nonneg (a b : Int) (ha : 0 ≤ a) (hab : a ≤ b) : A a ≤ A b := by
  by_cases heq : a = b
  · simp [heq]
  · have hlt : a < b := by omega
    have hpos : 0 < (b-a)*(b+a+5) := Int.mul_pos (Int.sub_pos_of_lt hlt) (by omega)
    have hd := difference_identity a b
    omega

theorem injective_nonneg : ∀ a b : Int, 0 ≤ a → 0 ≤ b → A a = A b → a = b := by
  intro a b ha hb hab
  by_cases hlt : a < b
  · have hpos : 0 < (b-a)*(b+a+5) := Int.mul_pos (Int.sub_pos_of_lt hlt) (by omega)
    have hd := difference_identity a b
    rw [hab] at hd
    omega
  · by_cases hgt : b < a
    · have hpos : 0 < (a-b)*(a+b+5) := Int.mul_pos (Int.sub_pos_of_lt hgt) (by omega)
      have hd := difference_identity b a
      rw [hab] at hd
      omega
    · omega

theorem sum_of_squares (a b D : Int)
    (h : C4 a + C4 b = 24*D) :
    A a * A a + A b * A b = 24*D + 2 := by
  rw [square_identity, square_identity]
  omega

theorem encoding_injective_nonneg : ∀ a b c d : Int,
    0 ≤ a → 0 ≤ b → 0 ≤ c → 0 ≤ d →
    (A a, A b) = (A c, A d) → a = c ∧ b = d := by
  intro a b c d ha hb hc hd h
  have hx : A a = A c := congrArg Prod.fst h
  have hy : A b = A d := congrArg Prod.snd h
  exact ⟨injective_nonneg a c ha hc hx, injective_nonneg b d hb hd hy⟩

end AwanSquareReduction63


namespace AwanFiveAdic

def A (n : Nat) : Nat := n^2 + 5*n + 5
def C (n : Nat) : Nat := 5*n^2 + 5*n + 1

theorem A_mod_five (n : Nat) : A n % 5 = (n % 5)^2 % 5 := by
  unfold A
  simp [Nat.add_mod, Nat.mul_mod, Nat.pow_mod]

theorem A_square_mod_five (n : Nat) : A n * A n % 5 = if n % 5 = 0 then 0 else 1 := by
  rw [Nat.mul_mod, A_mod_five]
  have hlt : n % 5 < 5 := Nat.mod_lt _ (by decide)
  have hr : n % 5 = 0 ∨ n % 5 = 1 ∨ n % 5 = 2 ∨ n % 5 = 3 ∨ n % 5 = 4 := by omega
  rcases hr with h | h | h | h | h <;> simp [h]

theorem five_dvd_sum_squares (a b : Nat)
    (h : 5 ∣ A a * A a + A b * A b) : 5 ∣ a ∧ 5 ∣ b := by
  have hmod : (A a * A a + A b * A b) % 5 = 0 := (Nat.dvd_iff_mod_eq_zero).mp h
  rw [Nat.add_mod, A_square_mod_five, A_square_mod_five] at hmod
  by_cases ha : a % 5 = 0
  · by_cases hb : b % 5 = 0
    · exact ⟨(Nat.dvd_iff_mod_eq_zero).mpr ha, (Nat.dvd_iff_mod_eq_zero).mpr hb⟩
    · simp [ha, hb] at hmod
  · by_cases hb : b % 5 = 0
    · simp [ha, hb] at hmod
    · simp [ha, hb] at hmod

theorem A_five (n : Nat) : A (5*n) = 5 * C n := by
  unfold A C
  grind

theorem C_mod_five (n : Nat) : C n % 5 = 1 := by
  unfold C
  simp [Nat.add_mod, Nat.mul_mod]

theorem five_scaled_sum_mod_125 (u v : Nat) :
    (A (5*u) * A (5*u) + A (5*v) * A (5*v)) % 125 = 50 := by
  rw [A_five, A_five]
  have hsum : (C u * C u + C v * C v) % 5 = 2 := by
    simp [Nat.add_mod, Nat.mul_mod, C_mod_five]
  have hpoly : (5*C u)*(5*C u) + (5*C v)*(5*C v) =
      25*(C u*C u + C v*C v) := by ring
  rw [hpoly]
  omega

theorem five_dvd_sum_exact_mod_125 (a b : Nat)
    (h : 5 ∣ A a * A a + A b * A b) :
    (A a * A a + A b * A b) % 125 = 50 := by
  rcases (five_dvd_sum_squares a b h).1 with ⟨u, hu⟩
  rcases (five_dvd_sum_squares a b h).2 with ⟨v, hv⟩
  rw [hu, hv]
  exact five_scaled_sum_mod_125 u v

theorem level_mod_125 (a b D : Nat)
    (hlevel : A a * A a + A b * A b = 24*D+2)
    (h5 : 5 ∣ A a * A a + A b * A b) : D % 125 = 2 := by
  have h := five_dvd_sum_exact_mod_125 a b h5
  rw [hlevel] at h
  omega

theorem A_mod_13 (n : Nat) :
    A n % 13 = 1 ∨ A n % 13 = 2 ∨ A n % 13 = 3 ∨
    A n % 13 = 5 ∨ A n % 13 = 6 ∨ A n % 13 = 11 ∨ A n % 13 = 12 := by
  have hlt : n % 13 < 13 := Nat.mod_lt _ (by decide)
  have hcases : n % 13 = 0 ∨ n % 13 = 1 ∨ n % 13 = 2 ∨
      n % 13 = 3 ∨ n % 13 = 4 ∨ n % 13 = 5 ∨ n % 13 = 6 ∨
      n % 13 = 7 ∨ n % 13 = 8 ∨ n % 13 = 9 ∨ n % 13 = 10 ∨
      n % 13 = 11 ∨ n % 13 = 12 := by omega
  rcases hcases with h | h | h | h | h | h | h | h | h | h | h | h | h <;>
    simp [A, Nat.add_mod, Nat.mul_mod, Nat.pow_mod, h]

theorem A_pair_mod_13 (a b : Nat)
    (h : (A a * A a + A b * A b) % 13 = 2) :
    (A a % 13 = 1 ∨ A a % 13 = 12) ∧
    (A b % 13 = 1 ∨ A b % 13 = 12) := by
  have ha := A_mod_13 a
  have hb := A_mod_13 b
  have hsum : ((A a % 13) * (A a % 13) % 13 +
      (A b % 13) * (A b % 13) % 13) % 13 = 2 := by
    simpa [Nat.add_mod, Nat.mul_mod] using h
  rcases ha with ha | ha | ha | ha | ha | ha | ha
  all_goals rcases hb with hb | hb | hb | hb | hb | hb | hb
  all_goals
    simp [ha, hb] at hsum
    simp [ha, hb]

theorem represented_pair_mod_13 (a b D : Nat)
    (hlevel : A a * A a + A b * A b = 24*D+2)
    (hD : 13 ∣ D) :
    (A a % 13 = 1 ∨ A a % 13 = 12) ∧
    (A b % 13 = 1 ∨ A b % 13 = 12) := by
  apply A_pair_mod_13
  rw [hlevel]
  have hDmod : D % 13 = 0 := (Nat.dvd_iff_mod_eq_zero).mp hD
  omega

theorem A_mod_7 (n : Nat) :
    A n % 7 = 1 \/ A n % 7 = 4 \/ A n % 7 = 5 \/ A n % 7 = 6 := by
  have hlt : n % 7 < 7 := Nat.mod_lt _ (by decide)
  have hcases : n % 7 = 0 \/ n % 7 = 1 \/ n % 7 = 2 \/
      n % 7 = 3 \/ n % 7 = 4 \/ n % 7 = 5 \/ n % 7 = 6 := by omega
  rcases hcases with h | h | h | h | h | h | h <;>
    simp [A, Nat.add_mod, Nat.mul_mod, Nat.pow_mod, h]

theorem A_pair_mod_7 (a b : Nat)
    (h : (A a * A a + A b * A b) % 7 = 2) :
    (A a % 7 = 1 \/ A a % 7 = 6) /\
    (A b % 7 = 1 \/ A b % 7 = 6) := by
  have ha := A_mod_7 a
  have hb := A_mod_7 b
  have hsum : ((A a % 7) * (A a % 7) % 7 +
      (A b % 7) * (A b % 7) % 7) % 7 = 2 := by
    simpa [Nat.add_mod, Nat.mul_mod] using h
  rcases ha with ha | ha | ha | ha
  all_goals rcases hb with hb | hb | hb | hb
  all_goals
    simp [ha, hb] at hsum
    simp [ha, hb]

theorem represented_pair_mod_7 (a b D : Nat)
    (hlevel : A a * A a + A b * A b = 24*D+2)
    (hD : 7 ∣ D) :
    (A a % 7 = 1 \/ A a % 7 = 6) /\
    (A b % 7 = 1 \/ A b % 7 = 6) := by
  apply A_pair_mod_7
  rw [hlevel]
  have hDmod : D % 7 = 0 := (Nat.dvd_iff_mod_eq_zero).mp hD
  omega

end AwanFiveAdic
