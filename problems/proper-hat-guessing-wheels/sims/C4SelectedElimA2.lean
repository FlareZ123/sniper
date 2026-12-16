import Std

namespace C4SelectedElim
variable {Q : Type} [DecidableEq Q]

def needA (L : List Q) (S : Q → Bool) (F : Q → Q → Bool) (W : List Q) : List Q :=
  L.filter fun a => !S a && L.any (fun c => S c && decide (c ∉ W) && F a c)

def needC (L : List Q) (S : Q → Bool) (F : Q → Q → Bool) (U : List Q) : List Q :=
  needA L S (fun c a => F a c) U

def covers (L : List Q) (S : Q → Bool) (F : Q → Q → Bool) (A C : List Q) : Prop :=
  ∀ a ∈ L, ∀ c ∈ L, (S a = true ∨ S c = true) → F a c = true → a ∈ A ∨ c ∈ C

def exactSelected (S : Q → Bool) (A U : List Q) : Prop :=
  ∀ a, S a = true → (a ∈ A ↔ a ∈ U)

theorem needA_mem {L : List Q} {S : Q → Bool} {F : Q → Q → Bool} {W : List Q} {a : Q} :
    a ∈ needA L S F W ↔ a ∈ L ∧ S a = false ∧ ∃ c ∈ L, S c = true ∧ c ∉ W ∧ F a c = true := by
  simp [needA, Bool.and_eq_true, and_assoc]

theorem needC_mem {L : List Q} {S : Q → Bool} {F : Q → Q → Bool} {U : List Q} {c : Q} :
    c ∈ needC L S F U ↔ c ∈ L ∧ S c = false ∧ ∃ a ∈ L, S a = true ∧ a ∉ U ∧ F a c = true := by
  exact needA_mem

theorem forcedA {L : List Q} {S : Q → Bool} {F : Q → Q → Bool} {A C W : List Q}
    (hc : covers L S F A C) (hW : exactSelected S C W) : needA L S F W ⊆ A := by
  intro a ha
  obtain ⟨hal, _, c, hcl, hsc, hcw, hf⟩ := needA_mem.mp ha
  rcases hc a hal c hcl (Or.inr hsc) hf with h | h
  · exact h
  · exact False.elim (hcw ((hW c hsc).mp h))

theorem forcedC {L : List Q} {S : Q → Bool} {F : Q → Q → Bool} {A C U : List Q}
    (hc : covers L S F A C) (hU : exactSelected S A U) : needC L S F U ⊆ C := by
  intro c hc'
  obtain ⟨hcl, _, a, hal, hsa, hau, hf⟩ := needC_mem.mp hc'
  rcases hc a hal c hcl (Or.inl hsa) hf with h | h
  · exact False.elim (hau ((hU a hsa).mp h))
  · exact h

theorem complete_iff (L : List Q) (S : Q → Bool) (F : Q → Q → Bool)
    (U W : List Q) (s : Nat) (hL : L.Nodup) (hU : U.Nodup) (hW : W.Nodup)
    (uLegal : ∀ a ∈ U, a ∈ L ∧ S a = true)
    (wLegal : ∀ c ∈ W, c ∈ L ∧ S c = true) :
    (∃ A C : List Q, A.length ≤ s ∧ C.length ≤ s ∧ A ⊆ L ∧ C ⊆ L ∧
      exactSelected S A U ∧ exactSelected S C W ∧ covers L S F A C) ↔
    ((∀ a ∈ L, ∀ c ∈ L, S a = true → S c = true → F a c = true → a ∈ U ∨ c ∈ W) ∧
      U.length + (needA L S F W).length ≤ s ∧ W.length + (needC L S F U).length ≤ s) := by
  constructor
  · rintro ⟨A,C,ha,hc,_,_,eu,ew,cv⟩
    refine ⟨?_, ?_, ?_⟩
    · intro a hal c hcl hsa hsc hf
      rcases cv a hal c hcl (Or.inl hsa) hf with h | h
      · exact Or.inl ((eu a hsa).mp h)
      · exact Or.inr ((ew c hsc).mp h)
    · have nd : (U ++ needA L S F W).Nodup := by
        apply List.nodup_append.mpr
        refine ⟨hU, ?_, ?_⟩
        · exact List.Pairwise.sublist List.filter_sublist hL
        · intro a ha b hb he
          subst b
          have hs := (uLegal a ha).2
          have hs' := (needA_mem.mp hb).2.1
          simp [hs] at hs'
      have sub : U ++ needA L S F W ⊆ A := by
        intro a h
        rcases List.mem_append.mp h with h | h
        · exact (eu a (uLegal a h).2).mpr h
        · exact forcedA cv ew h
      simpa only [List.length_append] using Nat.le_trans (nd.length_le_of_subset sub) ha
    · have nd : (W ++ needC L S F U).Nodup := by
        apply List.nodup_append.mpr
        refine ⟨hW, ?_, ?_⟩
        · exact List.Pairwise.sublist List.filter_sublist hL
        · intro a ha b hb he
          subst b
          have hs := (wLegal a ha).2
          have hs' := (needC_mem.mp hb).2.1
          simp [hs] at hs'
      have sub : W ++ needC L S F U ⊆ C := by
        intro a h
        rcases List.mem_append.mp h with h | h
        · exact (ew a (wLegal a h).2).mpr h
        · exact forcedC cv eu h
      simpa only [List.length_append] using Nat.le_trans (nd.length_le_of_subset sub) hc
  · rintro ⟨diag,hu,hw⟩
    refine ⟨U ++ needA L S F W, W ++ needC L S F U, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simpa only [List.length_append] using hu
    · simpa only [List.length_append] using hw
    · intro a ha
      rcases List.mem_append.mp ha with h | h
      · exact (uLegal a h).1
      · exact (needA_mem.mp h).1
    · intro a ha
      rcases List.mem_append.mp ha with h | h
      · exact (wLegal a h).1
      · exact (needC_mem.mp h).1
    · intro a hs
      simp only [List.mem_append]
      constructor
      · rintro (h | h)
        · exact h
        · have hs' := (needA_mem.mp h).2.1
          simp [hs] at hs'
      · exact Or.inl
    · intro a hs
      simp only [List.mem_append]
      constructor
      · rintro (h | h)
        · exact h
        · have hs' := (needC_mem.mp h).2.1
          simp [hs] at hs'
      · exact Or.inl
    · intro a hal c hcl hs hf
      simp only [List.mem_append]
      cases hsa : S a <;> cases hsc : S c
      · simp [hsa,hsc] at hs
      · by_cases h : c ∈ W
        · exact Or.inr (Or.inl h)
        · exact Or.inl (Or.inr (needA_mem.mpr ⟨hal,hsa,c,hcl,hsc,h,hf⟩))
      · by_cases h : a ∈ U
        · exact Or.inl (Or.inl h)
        · exact Or.inr (Or.inr (needC_mem.mpr ⟨hcl,hsc,a,hal,hsa,h,hf⟩))
      · rcases diag a hal c hcl hsa hsc hf with h | h
        · exact Or.inl (Or.inl h)
        · exact Or.inr (Or.inl h)

#print axioms needA_mem
#print axioms forcedA
#print axioms forcedC
#print axioms complete_iff
end C4SelectedElim
