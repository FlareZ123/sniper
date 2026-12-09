import Std

namespace PivotDigitRigidity17

-- A binary additive rectangle cannot vary in two coordinate directions.
theorem binary_rectangle (a b c d : Int)
    (ha : 0 ≤ a ∧ a ≤ 1) (hb : 0 ≤ b ∧ b ≤ 1)
    (hc : 0 ≤ c ∧ c ≤ 1) (hd : 0 ≤ d ∧ d ≤ 1)
    (hr : a + d = b + c) : a = b ∨ a = c := by omega

-- The two outer categories are 0 and 2, the middle category is 1.
-- Independent pivot placements around x allow every combination of outer categories.
-- Reversing the roles of x and y in different rank gaps complements the coefficient.
theorem distinct_pivot_upper_constant (lo hi : Fin 3 → Bool)
    (h00 : lo 0 = !hi 0) (h02 : lo 0 = !hi 2)
    (hcross : lo 0 = !hi 1) : ∀ i : Fin 3, hi i = hi 0 := by
  have h1 : hi 1 = hi 0 := by
    cases h : hi 0 <;> cases h' : hi 1 <;> simp_all
  have h2 : hi 2 = hi 0 := by
    cases h : hi 0 <;> cases h' : hi 2 <;> simp_all
  intro i
  have hi' : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases hi' with h | h | h <;> subst i <;> simp_all

-- A single-pivot digit, with independent reversals and optional interval swap.
def digit (s l h : Bool) (m k t : Nat) : Nat :=
  if t < k then
    (if s then m + 1 - k else 0) + (if l then k - 1 - t else t)
  else
    (if s then 0 else k) + (if h then m - t else t - k)

theorem digit_bound (s l h : Bool) (m k t : Nat)
    (hk : 1 ≤ k ∧ k ≤ m) (ht : t ≤ m) : digit s l h m k t ≤ m := by
  cases s <;> cases l <;> cases h <;> simp [digit] <;> split <;> omega

theorem digit_injective (s l h : Bool) (m k t u : Nat)
    (hk : 1 ≤ k ∧ k ≤ m) (ht : t ≤ m) (hu : u ≤ m)
    (he : digit s l h m k t = digit s l h m k u) : t = u := by
  cases s <;> cases l <;> cases h <;> simp [digit] at he <;>
    split at he <;> split at he <;> omega

theorem digit_surjective (s l h : Bool) (m k d : Nat)
    (hk : 1 ≤ k ∧ k ≤ m) (hd : d ≤ m) :
    ∃ t, t ≤ m ∧ digit s l h m k t = d := by
  cases s <;> cases l <;> cases h
  all_goals
    first
    | by_cases hc : d < k
      · refine ⟨d, by omega, ?_⟩
        simp [digit, hc]
      · refine ⟨d, by omega, ?_⟩
        simp [digit, hc]; omega
    | by_cases hc : d < k
      · refine ⟨d, by omega, ?_⟩
        simp [digit, hc]
      · refine ⟨m + k - d, by omega, ?_⟩
        have ht : ¬ m + k - d < k := by omega
        simp [digit, ht]; omega
    | by_cases hc : d < k
      · refine ⟨k - 1 - d, by omega, ?_⟩
        have ht : k - 1 - d < k := by omega
        simp [digit, ht]; omega
      · refine ⟨d, by omega, ?_⟩
        simp [digit, hc]; omega
    | by_cases hc : d < k
      · refine ⟨k - 1 - d, by omega, ?_⟩
        have ht : k - 1 - d < k := by omega
        simp [digit, ht]; omega
      · refine ⟨m + k - d, by omega, ?_⟩
        have ht : ¬ m + k - d < k := by omega
        simp [digit, ht]; omega
    | by_cases hc : d < m + 1 - k
      · refine ⟨d + k, by omega, ?_⟩
        have ht : ¬ d + k < k := by omega
        simp [digit, ht]
      · refine ⟨d - (m + 1 - k), by omega, ?_⟩
        have ht : d - (m + 1 - k) < k := by omega
        simp [digit, ht]; omega
    | by_cases hc : d < m + 1 - k
      · refine ⟨m - d, by omega, ?_⟩
        have ht : ¬ m - d < k := by omega
        simp [digit, ht]; omega
      · refine ⟨d - (m + 1 - k), by omega, ?_⟩
        have ht : d - (m + 1 - k) < k := by omega
        simp [digit, ht]; omega
    | by_cases hc : d < m + 1 - k
      · refine ⟨d + k, by omega, ?_⟩
        have ht : ¬ d + k < k := by omega
        simp [digit, ht]
      · refine ⟨m - d, by omega, ?_⟩
        have ht : m - d < k := by omega
        simp [digit, ht]; omega
    | by_cases hc : d < m + 1 - k
      · refine ⟨m - d, by omega, ?_⟩
        have ht : ¬ m - d < k := by omega
        simp [digit, ht]; omega
      · refine ⟨m - d, by omega, ?_⟩
        have ht : m - d < k := by omega
        simp [digit, ht]; omega

-- Interval contributions are explicitly nonnegative.
theorem coeff_complement (a b : Bool) (h : a = !b) :
    (if a then 1 else 0 : Nat) + (if b then 1 else 0) = 1 := by
  cases a <;> cases b <;> simp_all

end PivotDigitRigidity17
#print axioms PivotDigitRigidity17.binary_rectangle
#print axioms PivotDigitRigidity17.distinct_pivot_upper_constant
#print axioms PivotDigitRigidity17.digit_bound
#print axioms PivotDigitRigidity17.digit_injective
#print axioms PivotDigitRigidity17.digit_surjective
#print axioms PivotDigitRigidity17.coeff_complement
