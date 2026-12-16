import Std

namespace PhaseGap26

-- A compatible list contains at most one member of a pairwise incompatible
-- phase clique. Repeated phase slots are also forbidden by compatibility.
theorem clique_occupancy {α : Type} (R : α → α → Prop)
    (P : α → Bool) (xs : List α)
    (hpair : xs.Pairwise R)
    (hclique : ∀ a b, P a = true → P b = true → ¬ R a b) :
    (xs.filter P).length ≤ 1 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.pairwise_cons] at hpair
    cases h : P a with
    | false => simpa [List.filter_cons, h] using ih hpair.2
    | true =>
      have hn : ∀ b ∈ xs, P b = false := by
        intro b hb
        cases h' : P b with
        | false => rfl
        | true => exact False.elim (hclique a b h h' (hpair.1 b hb))
      have hempty : xs.filter P = [] := by
        apply List.eq_nil_iff_forall_not_mem.mpr
        intro b hb
        have hm := List.mem_filter.mp hb
        have hh := hn b hm.1
        simp [hh] at hm
      simp [h, hempty]

theorem omission_mass (total selected omitted cap : Nat)
    (h : total = selected + omitted) (hs : selected ≤ cap) :
    total - cap ≤ omitted := by omega

def mass (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum
def price (xs : List (Nat × Nat)) : Nat := (xs.map Prod.snd).sum

theorem weighted_sum (xs : List (Nat × Nat)) (M d : Nat)
    (h : ∀ e ∈ xs, M * e.1 ≤ d * e.2) :
    M * mass xs ≤ d * price xs := by
  induction xs with
  | nil => simp [mass, price]
  | cons e xs ih =>
    have he := h e (by simp)
    have ht := ih (fun z hz => h z (by simp [hz]))
    simpa [mass, price, Nat.mul_add, Nat.add_mul] using Nat.add_le_add he ht

theorem member_le_sum (xs : List Nat) (x : Nat) (h : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have h' := ih h
      omega

theorem disjunctive_cover (xs : List (Nat × Nat)) (M d : Nat)
    (hd : 0 < d) (hm : d ≤ mass xs)
    (h : ∀ e ∈ xs, M ≤ e.2 ∨ M * e.1 ≤ d * e.2) :
    M ≤ price xs := by
  by_cases H : ∃ e ∈ xs, M ≤ e.2
  · obtain ⟨e, he, hp⟩ := H
    have hmem : e.2 ∈ xs.map Prod.snd := List.mem_map.mpr ⟨e, he, rfl⟩
    exact Nat.le_trans hp (member_le_sum _ _ hmem)
  · have hh : ∀ e ∈ xs, M * e.1 ≤ d * e.2 := by
      intro e he
      rcases h e he with h1 | h2
      · exact False.elim (H ⟨e, he, h1⟩)
      · exact h2
    have hsum := weighted_sum xs M d hh
    have hmul := Nat.mul_le_mul_left M hm
    have hh2 : d * M ≤ d * price xs := by
      rw [Nat.mul_comm d M]
      exact Nat.le_trans hmul hsum
    exact Nat.le_of_mul_le_mul_left hh2 hd

theorem cover_to_packing (total selected omitted M : Nat)
    (h : total = selected + omitted) (hm : M ≤ omitted) :
    selected ≤ total - M := by omega

end PhaseGap26

#print axioms PhaseGap26.clique_occupancy
#print axioms PhaseGap26.omission_mass
#print axioms PhaseGap26.weighted_sum
#print axioms PhaseGap26.disjunctive_cover
#print axioms PhaseGap26.cover_to_packing
