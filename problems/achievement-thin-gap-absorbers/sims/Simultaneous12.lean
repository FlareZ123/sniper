import Std

namespace SimultaneousAbsorber12

/-- A finite family of positive real-analogue bounds admits a common
    positive rational perturbation, with the factor two margin. -/
theorem commonPerturbation (bounds : List Rat)
    (hp : ∀ a ∈ bounds, 0 < a) :
    ∃ e : Rat, 0 < e ∧ ∀ a ∈ bounds, 2*e < a := by
  induction bounds with
  | nil => exact ⟨1, by decide, by simp⟩
  | cons a rest ih =>
    have ha := hp a (by simp)
    obtain ⟨e, he, hrest⟩ := ih (fun b hb => hp b (by simp [hb]))
    by_cases h : a/4 <= e
    · refine ⟨a/4, by grind, ?_⟩
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hb
      · grind
      · have hb' := hrest b hb
        grind
    · refine ⟨e, he, ?_⟩
      intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hb
      · grind
      · exact hrest b hb

/-- At stage n every fixed input with index i <= n is covered by the
    small perturbation. Monotonicity transfers the bound from p to t. -/
theorem diagonalThreshold (n i : Nat) (L : Nat → Rat → Rat)
    (mono : ∀ j p t, p ≤ t → L j p ≤ L j t)
    (e p t tail : Rat) (hindex : i ≤ n) (hpt : p ≤ t)
    (hsmall : ∀ j ≤ n, 2*e < L j p)
    (hdeficit : t-tail ≤ 2*e) : t < tail + L i t := by
  have h := hsmall i hindex
  have hm := mono i p t hpt
  grind

#print axioms commonPerturbation
#print axioms diagonalThreshold

end SimultaneousAbsorber12
