import Std.Tactic

theorem sublist_all_iff_count {α : Type} (xs : List α) (p : α → Bool) (k : Nat) :
    (∃ ys : List α, ys.Sublist xs ∧ ys.length = k ∧
      ∀ a, a ∈ ys → p a = true) ↔ k ≤ xs.countP p := by
  rw [List.countP_eq_length_filter]
  constructor
  · rintro ⟨ys,hsub,hk,hall⟩
    have heq : ys.filter p = ys := List.filter_eq_self.mpr hall
    have hs := hsub.filter p
    rw [heq] at hs
    have hlen := hs.length_le
    omega
  · intro h
    let ys := (xs.filter p).take k
    refine ⟨ys, ?_, ?_, ?_⟩
    · exact (List.take_sublist k (xs.filter p)).trans List.filter_sublist
    · dsimp [ys]
      rw [List.length_take]
      omega
    · intro a ha
      exact (List.mem_filter.mp (List.mem_of_mem_take ha)).2

theorem count_complement {α : Type} (xs : List α) (p : α → Bool) :
    xs.countP p + xs.countP (fun a => !(p a)) = xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [List.countP_cons,List.length_cons]
    cases h : p a <;> simp <;> omega

def ThresholdClauses107 {α : Type} (xs : List α) (p : α → Bool)
    (k : Nat) (T : Prop) : Prop :=
    (∀ ys : List α, ys.Sublist xs → ys.length = k →
       (∀ a, a ∈ ys → p a = true) → T) ∧
    (∀ ys : List α, ys.Sublist xs → ys.length = xs.length-k+1 →
       (∀ a, a ∈ ys → p a = false) → ¬ T)

theorem threshold_clauses_exact {α : Type} (xs : List α) (p : α → Bool)
    (k : Nat) (T : Prop) (_hk₁ : 1 ≤ k) (hk₂ : k ≤ xs.length) :
    ThresholdClauses107 xs p k T ↔ (T ↔ k ≤ xs.countP p) := by
  have hc := count_complement xs p
  constructor
  · rintro ⟨hpos,hneg⟩
    constructor
    · intro ht
      by_cases h : k ≤ xs.countP p
      · exact h
      · have hb : xs.length-k+1 ≤ xs.countP (fun a => !(p a)) := by omega
        obtain ⟨ys,hs,hl,hall⟩ := (sublist_all_iff_count xs (fun a => !(p a)) _).mpr hb
        have hn := hneg ys hs hl (by
          intro a ha
          have hh := hall a ha
          cases hp : p a <;> simp_all)
        exact False.elim (hn ht)
    · intro h
      obtain ⟨ys,hs,hl,hall⟩ := (sublist_all_iff_count xs p k).mpr h
      exact hpos ys hs hl hall
  · intro h
    constructor
    · intro ys hs hl hall
      exact h.mpr ((sublist_all_iff_count xs p k).mp ⟨ys,hs,hl,hall⟩)
    · intro ys hs hl hall ht
      have hb := (sublist_all_iff_count xs (fun a => !(p a)) (xs.length-k+1)).mp
        ⟨ys,hs,hl,by intro a ha; simp [hall a ha]⟩
      have hp := h.mp ht
      omega

#print axioms sublist_all_iff_count
#print axioms count_complement
#print axioms threshold_clauses_exact
