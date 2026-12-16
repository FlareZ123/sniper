import Std

namespace Cluster39

-- Each edge constraint transports a sheet label along a rooted spanning tree.
-- The vertex order is parent-before-child. Extra cycle constraints only filter.
theorem treeLiftUnique {S : Type} (n : Nat) (parent : Nat → Nat)
    (transport : Nat → S → S) (a b : Nat → S)
    (hroot : a 0 = b 0)
    (hparent : ∀ i, 0 < i → i < n → parent i < i)
    (ha : ∀ i, 0 < i → i < n → a i = transport i (a (parent i)))
    (hb : ∀ i, 0 < i → i < n → b i = transport i (b (parent i))) :
    ∀ i, i < n → a i = b i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    by_cases h : i = 0
    · simpa [h] using hroot
    · have hp : 0 < i := Nat.pos_of_ne_zero h
      rw [ha i hp hi, hb i hp hi, ih (parent i) (hparent i hp hi) (Nat.lt_trans (hparent i hp hi) hi)]

-- A finite family of missing diagrams: zero below the first obstruction,
-- and positive at that obstruction when all its weights are positive.
def weightAt (k : Nat) (D : List (Nat × Int)) : Int :=
  ((D.filter fun d => d.1 == k).map Prod.snd).sum

theorem lowerWeightsZero (D : List (Nat × Int)) (r k : Nat)
    (hk : k < r) (hr : ∀ d ∈ D, r ≤ d.1) : weightAt k D = 0 := by
  induction D with
  | nil => rfl
  | cons d ds ih =>
    have hd := hr d (by simp)
    have hne : d.1 ≠ k := by omega
    have ht : ∀ e ∈ ds, r ≤ e.1 := by
      intro e he
      exact hr e (List.mem_cons_of_mem _ he)
    simp [weightAt, hne]
    exact ih ht

theorem sumPositive (D : List Int) (h : ∀ d ∈ D, 0 < d)
    (hn : D ≠ []) : 0 < D.sum := by
  induction D with
  | nil => contradiction
  | cons d ds ih =>
    have hd := h d (by simp)
    by_cases he : ds = []
    · simp [he, hd]
    · have ht : ∀ e ∈ ds, 0 < e := by
        intro e hm
        exact h e (List.mem_cons_of_mem _ hm)
      have hp := ih ht he
      simp only [List.sum_cons]
      omega

theorem firstWeightPositive (D : List (Nat × Int)) (r : Nat)
    (hpos : ∀ d ∈ D, d.1 = r → 0 < d.2)
    (hex : ∃ d ∈ D, d.1 = r) : 0 < weightAt r D := by
  unfold weightAt
  apply sumPositive
  · intro x hx
    simp only [List.mem_map, List.mem_filter, beq_iff_eq] at hx
    obtain ⟨d, ⟨hm, he⟩, hdx⟩ := hx
    rw [← hdx]
    exact hpos d hm he
  · obtain ⟨d, hd, he⟩ := hex
    have hm : d.2 ∈ ((D.filter fun e => e.1 == r).map Prod.snd) := by
      simp only [List.mem_map, List.mem_filter, beq_iff_eq]
      exact ⟨d, ⟨hd, he⟩, rfl⟩
    intro h
    rw [h] at hm
    contradiction

#print axioms treeLiftUnique
#print axioms lowerWeightsZero
#print axioms sumPositive
#print axioms firstWeightPositive
end Cluster39
