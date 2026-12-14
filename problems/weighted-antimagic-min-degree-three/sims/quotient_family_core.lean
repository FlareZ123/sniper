import Std

namespace QuotientFamily

/-- The predecessor permutation on a finite cyclic index set. -/
def predFin (n : Nat) (hn : 0 < n) (i : Fin n) : Fin n :=
  ⟨if i.val = 0 then n - 1 else i.val - 1, by
    by_cases h : i.val = 0
    · simp [h]
      omega
    · simp [h]
      omega⟩

theorem predFin_injective (n : Nat) (hn : 0 < n) : Function.Injective (predFin n hn) := by
  intro i j hij
  apply Fin.ext
  by_cases hi : i.val = 0 <;> by_cases hj : j.val = 0
  · simp [predFin, hi, hj] at hij
    omega
  · simp [predFin, hi, hj] at hij
    omega
  · simp [predFin, hi, hj] at hij
    omega
  · simp [predFin, hi, hj] at hij
    omega

theorem predFin_surjective (n : Nat) (hn : 0 < n) : Function.Surjective (predFin n hn) := by
  intro j
  let i : Fin n := ⟨if j.val = n - 1 then 0 else j.val + 1, by
    by_cases h : j.val = n - 1
    · simp [h]
      omega
    · simp [h]
      omega⟩
  refine ⟨i, ?_⟩
  apply Fin.ext
  by_cases h : j.val = n - 1
  · simp [predFin, i, h]
  · simp [predFin, i, h]

/-- The predecessor map is a permutation: injective and surjective. -/
theorem predFin_bijective (n : Nat) (hn : 0 < n) :
    Function.Injective (predFin n hn) ∧ Function.Surjective (predFin n hn) :=
  ⟨predFin_injective n hn, predFin_surjective n hn⟩

def tri (b : Nat) := b * (b - 1) / 2
def extra (b : Nat) := max 1 (3 * b - 2 - tri b)

theorem tri_ge_three_mul (b : Nat) (hb : 7 <= b) : 3 * b <= tri b := by
  have h : 6 <= b - 1 := by omega
  have hm : b * 6 <= b * (b - 1) := Nat.mul_le_mul_left b h
  unfold tri
  omega

theorem extra_le_b (b : Nat) (hb : 4 <= b) : extra b <= b := by
  unfold extra
  apply Nat.max_le.mpr
  constructor
  · omega
  · by_cases h4 : b = 4
    · subst b; decide
    · by_cases h5 : b = 5
      · subst b; decide
      · by_cases h6 : b = 6
        · subst b; decide
        · have hb7 : 7 <= b := by omega
          have ht := tri_ge_three_mul b hb7
          omega

theorem residual_budget (b : Nat) (hb : 4 <= b) : tri b + extra b >= 3 * b - 2 := by
  unfold extra
  by_cases h4 : b = 4
  · subst b; decide
  · by_cases h5 : b = 5
    · subst b; decide
    · by_cases h6 : b = 6
      · subst b; decide
      · have hb7 : 7 <= b := by omega
        have ht := tri_ge_three_mul b hb7
        omega

end QuotientFamily
