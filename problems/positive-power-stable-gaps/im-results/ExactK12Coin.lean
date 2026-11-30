import Std

/-!
Arithmetic kernel for the small normalized twelfth-power coin lemma.

This file formalizes only the three-coin statements below. It does not
formalize the full shifted-power monoid, unbounded-base coverage, Bennett's
theorem, the analytic bridge, or the full equality g(1,12) = 1215.

The three normalized coins are 9, 1168, and 36873 = 9 * 4097.
Only kernel-checked arithmetic tactics are used: no `sorry`, axioms, or
`native_decide`.
-/

namespace ExactK12Coin

def smallOnes (t : Nat) : Nat := t % 1168

def smallSeconds (c t : Nat) : Nat := c + 9 * (t / 1168)

def smallLength (c t : Nat) : Nat := smallOnes t + smallSeconds c t

theorem small_representation (c t : Nat) :
    9 * smallOnes t + 1168 * smallSeconds c t = 1168 * c + 9 * t := by
  unfold smallOnes smallSeconds
  omega

theorem small_length_le (c t : Nat) (hc : c ≤ 8) (ht : t < 4097) :
    smallLength c t ≤ 1193 := by
  unfold smallLength smallOnes smallSeconds
  by_cases h0 : t < 1168
  · have hq : t / 1168 = 0 := by omega
    omega
  · by_cases h1 : t < 2336
    · have hq : t / 1168 = 1 := by omega
      omega
    · by_cases h2 : t < 3504
      · have hq : t / 1168 = 2 := by omega
        omega
      · have hq : t / 1168 = 3 := by omega
        omega

theorem small_length_eq_iff (c t : Nat) (hc : c ≤ 8) (ht : t < 4097) :
    smallLength c t = 1193 ↔ c = 8 ∧ t = 3503 := by
  unfold smallLength smallOnes smallSeconds
  constructor
  · intro heq
    by_cases h0 : t < 1168
    · have hq : t / 1168 = 0 := by omega
      omega
    · by_cases h1 : t < 2336
      · have hq : t / 1168 = 1 := by omega
        omega
      · by_cases h2 : t < 3504
        · have hq : t / 1168 = 2 := by omega
          omega
        · have hq : t / 1168 = 3 := by omega
          omega
  · rintro ⟨rfl, rfl⟩
    decide

theorem small_length_strict (c t : Nat) (hc : c ≤ 8) (ht : t < 4097)
    (hne : c ≠ 8 ∨ t ≠ 3503) : smallLength c t ≤ 1192 := by
  have hb := small_length_le c t hc ht
  have he := small_length_eq_iff c t hc ht
  omega

theorem unique_normalized_offset (c t : Nat) (hc : c ≤ 8) (ht : t < 4097)
    (heq : smallLength c t = 1193) : 1168 * c + 9 * t = 40871 := by
  have h := (small_length_eq_iff c t hc ht).mp heq
  omega

theorem core_representations (a b d : Nat)
    (h : 9 * a + 1168 * b + 36873 * d = 40871) :
    (a = 3503 ∧ b = 8 ∧ d = 0) ∨
    (a = 2335 ∧ b = 17 ∧ d = 0) ∨
    (a = 1167 ∧ b = 26 ∧ d = 0) := by
  have hb : b ≤ 34 := by omega
  have hm := congrArg (fun n : Nat => n % 9) h
  simp [Nat.add_mod, Nat.mul_mod] at hm
  have hres : b % 9 = 8 := by omega
  have hbvals : b = 8 ∨ b = 17 ∨ b = 26 := by omega
  rcases hbvals with rfl | rfl | rfl
  · left
    omega
  · right
    left
    omega
  · right
    right
    omega

theorem core_length_lower (a b d : Nat)
    (h : 9 * a + 1168 * b + 36873 * d = 40871) :
    1193 ≤ a + b + d := by
  rcases core_representations a b d h with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ <;>
    decide

theorem core_length_equality (a b d : Nat)
    (h : 9 * a + 1168 * b + 36873 * d = 40871) :
    a + b + d = 1193 ↔ a = 1167 ∧ b = 26 ∧ d = 0 := by
  rcases core_representations a b d h with ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl⟩ <;>
    decide

theorem core_length_attained :
    9 * 1167 + 1168 * 26 + 36873 * 0 = 40871 ∧
    1167 + 26 + 0 = 1193 := by decide

end ExactK12Coin

#print axioms ExactK12Coin.small_representation
#print axioms ExactK12Coin.small_length_le
#print axioms ExactK12Coin.small_length_eq_iff
#print axioms ExactK12Coin.small_length_strict
#print axioms ExactK12Coin.unique_normalized_offset
#print axioms ExactK12Coin.core_representations
#print axioms ExactK12Coin.core_length_lower
#print axioms ExactK12Coin.core_length_equality
#print axioms ExactK12Coin.core_length_attained
