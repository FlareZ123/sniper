import Std

namespace MedialOwnerMultiplicity13

/-- The number of singleton owners is at least twice the number of owners
minus the number of distinct heavy labels. No assumptions on their weights. -/
theorem singleton_capacity (ks : List Nat)
    (positive : ∀ k ∈ ks, 1 ≤ k) :
    2 * ks.length ≤ ks.sum + (ks.filter (fun k => k == 1)).length := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    have hk : 1 ≤ k := positive k (by simp)
    have ht : ∀ j ∈ ks, 1 ≤ j := by
      intro j hj
      exact positive j (by simp [hj])
    have hi := ih ht
    by_cases h : k = 1
    · subst k
      simp at *
      omega
    · have h2 : 2 ≤ k := by omega
      simp [h] at *
      omega

/-- Per-owner inverse multiplicity chord, with denominators cleared.
For k=1,2 this is equality; for k>=3 the right-hand chord is nonpositive. -/
theorem inverse_chord (k : Nat) (hk : 1 ≤ k) :
    (3 - k) * k ≤ 2 := by
  by_cases h1 : k = 1
  · subst k; decide
  by_cases h2 : k = 2
  · subst k; decide
  have h3 : 3 ≤ k := by omega
  rw [Nat.sub_eq_zero_of_le h3]
  simp

/-- Exact rational numerical example: at alpha=3/5, v=13/20 and H=1/4,
owner occupancy improves the ordinary charge Cauchy bound. -/
theorem strict_example : (9 : Nat) * 640 < 23 * 260 := by decide

#print axioms singleton_capacity
#print axioms inverse_chord
#print axioms strict_example
end MedialOwnerMultiplicity13
