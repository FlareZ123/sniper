import MeetPairsCode31
set_option autoImplicit false
namespace DavenportExact42
open MeetPairs79

def codeTranslate (a : Nat) (old : Fin 625 → Bool) : Fin 625 → Bool :=
  fun i => (List.finRange 625).any (fun j => old j && decide (addCode5 a j.val = i.val))

theorem codeTranslate_spec (a : Nat) (old : Fin 625 → Bool) (i : Fin 625) :
    codeTranslate a old i = true ↔
      ∃ j, old j = true ∧ addCode5 a j.val = i.val := by
  simp [codeTranslate, List.any_eq_true]

def codeSumsBitsetRec : List Nat → Fin 625 → Bool
| [] => fun i => decide (i.val = 0)
| a::xs => fun i => codeSumsBitsetRec xs i || codeTranslate a (codeSumsBitsetRec xs) i

theorem codeSums_range_nat (xs : List Nat) (hrange : ∀ a ∈ xs, a < 625) :
    ∀ c ∈ codeSums xs, c < 625 := by
  induction xs with
  | nil =>
    intro c hc
    simp [codeSums] at hc
    subst c
    omega
  | cons a xs ih =>
    intro c hc
    change c ∈ codeSums xs ++ (codeSums xs).map (fun b => addCode5 a b) at hc
    rcases List.mem_append.mp hc with h | h
    · exact ih (by intro x hx; exact hrange x (List.mem_cons_of_mem _ hx)) c h
    · obtain ⟨b, hb, rfl⟩ := List.mem_map.mp h
      exact addCode5_lt a b (hrange a List.mem_cons_self)
        (ih (by intro x hx; exact hrange x (List.mem_cons_of_mem _ hx)) b hb)

theorem codeSumsBitsetRec_spec (xs : List Nat)
    (hrange : ∀ a ∈ xs, a < 625) (i : Fin 625) :
    codeSumsBitsetRec xs i = true ↔ i.val ∈ codeSums xs := by
  induction xs generalizing i with
  | nil => simp [codeSumsBitsetRec, codeSums]
  | cons a xs ih =>
    have htail : ∀ b ∈ xs, b < 625 := by
      intro b hb
      exact hrange b (List.mem_cons_of_mem _ hb)
    have hsumRange := codeSums_range_nat xs htail
    simp only [codeSumsBitsetRec, Bool.or_eq_true, codeTranslate_spec,
      codeSums, List.mem_append, List.mem_map]
    constructor
    · rintro (h | ⟨j, hj, hcode⟩)
      · exact Or.inl ((ih htail i).mp h)
      · exact Or.inr ⟨j.val, (ih htail j).mp hj, hcode⟩
    · rintro (h | ⟨b, hb, hcode⟩)
      · exact Or.inl ((ih htail i).mpr h)
      · exact Or.inr ⟨⟨b, hsumRange b hb⟩,
          (ih htail ⟨b, hsumRange b hb⟩).mpr hb, hcode⟩

def codeNonemptySumsBitsetRec : List Nat → Fin 625 → Bool
| [] => fun _ => false
| a::xs => fun i => codeNonemptySumsBitsetRec xs i || codeTranslate a (codeSumsBitsetRec xs) i

theorem codeNonemptySumsBitsetRec_spec (xs : List Nat)
    (hrange : ∀ a ∈ xs, a < 625) (i : Fin 625) :
    codeNonemptySumsBitsetRec xs i = true ↔ i.val ∈ codeNonemptySums xs := by
  induction xs generalizing i with
  | nil => simp [codeNonemptySumsBitsetRec, codeNonemptySums]
  | cons a xs ih =>
    have htail : ∀ b ∈ xs, b < 625 := by
      intro b hb
      exact hrange b (List.mem_cons_of_mem _ hb)
    have hsumRange := codeSums_range_nat xs htail
    simp only [codeNonemptySumsBitsetRec, Bool.or_eq_true, codeTranslate_spec,
      codeNonemptySums, List.mem_append, List.mem_map]
    constructor
    · rintro (h | ⟨j, hj, hcode⟩)
      · exact Or.inl ((ih htail i).mp h)
      · exact Or.inr ⟨j.val, (codeSumsBitsetRec_spec xs htail j).mp hj, hcode⟩
    · rintro (h | ⟨b, hb, hcode⟩)
      · exact Or.inl ((ih htail i).mpr h)
      · exact Or.inr ⟨⟨b, hsumRange b hb⟩,
          (codeSumsBitsetRec_spec xs htail ⟨b, hsumRange b hb⟩).mpr hb, hcode⟩

theorem codeSumsBitsetRec_vector_spec (xs : List MeetPairs79.V) (i : Fin 625) :
    codeSumsBitsetRec (xs.map meetCode) i = true ↔
      ∃ v, v ∈ MeetPairs79.sums xs ∧ meetCode v = i.val := by
  have hrange : ∀ a ∈ xs.map meetCode, a < 625 := by
    intro a ha
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp ha
    exact meetCode_lt v
  rw [codeSumsBitsetRec_spec (xs.map meetCode) hrange i]
  exact codeSums_membership xs i.val

theorem codeNonemptySumsBitsetRec_vector_spec (xs : List MeetPairs79.V) (i : Fin 625) :
    codeNonemptySumsBitsetRec (xs.map meetCode) i = true ↔
      ∃ v, v ∈ MeetPairs79.nonemptySums xs ∧ meetCode v = i.val := by
  have hrange : ∀ a ∈ xs.map meetCode, a < 625 := by
    intro a ha
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp ha
    exact meetCode_lt v
  rw [codeNonemptySumsBitsetRec_spec (xs.map meetCode) hrange i]
  exact codeNonemptySums_membership xs i.val

#print axioms codeTranslate_spec
#print axioms codeSumsBitsetRec_spec
#print axioms codeNonemptySumsBitsetRec_spec
#print axioms codeSumsBitsetRec_vector_spec
#print axioms codeNonemptySumsBitsetRec_vector_spec
end DavenportExact42
