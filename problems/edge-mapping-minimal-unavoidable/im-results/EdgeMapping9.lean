import Std

namespace EdgeMapping9

/-- A total fixed-point-free map, in the source's sense. -/
def FPF {E : Type} (f : E → E) : Prop := ∀ e, f e ≠ e

def Hits {E : Type} (f : E → E) (C : E → Prop) : Prop :=
  ∃ e, C e ∧ C (f e)

def Linear {E I : Type} (C : I → E → Prop) : Prop :=
  ∀ i j a b, a ≠ b → C i a → C i b → C j a → C j b → i = j

def HasPartner {E I : Type} (C : I → E → Prop) : Prop :=
  ∀ i e, C i e → ∃ b, C i b ∧ b ≠ e

def SDR {E I : Type} (C : I → E → Prop) : Prop :=
  ∃ r : I → E, (∀ i j, r i = r j → i = j) ∧ ∀ i, C i (r i)

theorem sdr_of_avoider {E I : Type} {C : I → E → Prop}
    (hl : Linear C) (f : E → E) (hf : FPF f) (hh : ∀ i, Hits f (C i)) : SDR C := by
  classical
  let r : I → E := fun i => Classical.choose (hh i)
  have hr (i : I) : C i (r i) ∧ C i (f (r i)) := Classical.choose_spec (hh i)
  refine ⟨r, ?_, fun i => (hr i).1⟩
  intro i j h
  apply hl i j (r i) (f (r i)) (Ne.symm (hf (r i))) (hr i).1 (hr i).2
  · rw [h]; exact (hr j).1
  · rw [h]; exact (hr j).2

theorem avoider_of_sdr {E I : Type} {C : I → E → Prop}
    (he : ∀ e : E, ∃ b, b ≠ e) (hp : HasPartner C) (hs : SDR C) :
    ∃ f : E → E, FPF f ∧ ∀ i, Hits f (C i) := by
  classical
  obtain ⟨r, hi, hm⟩ := hs
  let f : E → E := fun e =>
    if h : ∃ i, r i = e then
      let i := Classical.choose h
      Classical.choose (hp i (r i) (hm i))
    else Classical.choose (he e)
  have f_at (i : I) : f (r i) = Classical.choose (hp i (r i) (hm i)) := by
    have h : ∃ j, r j = r i := ⟨i, rfl⟩
    have hji : Classical.choose h = i := hi _ _ (Classical.choose_spec h)
    simp only [f, dite_eq_left h]
    rw [hji]
  refine ⟨f, ?_, ?_⟩
  · intro e
    by_cases h : ∃ i, r i = e
    · obtain ⟨i, rfl⟩ := h
      rw [f_at]
      exact (Classical.choose_spec (hp i (r i) (hm i))).2
    · simp only [f, dite_eq_right h]
      exact Classical.choose_spec (he e)
  · intro i
    refine ⟨r i, hm i, ?_⟩
    rw [f_at]
    exact (Classical.choose_spec (hp i (r i) (hm i))).1

theorem linear_avoidance_iff_sdr {E I : Type} {C : I → E → Prop}
    (he : ∀ e : E, ∃ b, b ≠ e) (hp : HasPartner C) (hl : Linear C) :
    (∃ f : E → E, FPF f ∧ ∀ i, Hits f (C i)) ↔ SDR C := by
  constructor
  · rintro ⟨f, hf, hh⟩
    exact sdr_of_avoider hl f hf hh
  · exact avoider_of_sdr he hp

/-- Slot maps model set maps of size at most k, allowing duplicate slots. -/
def SlotAvoidance {E I : Type} (k : Nat) (C : I → E → Prop) : Prop :=
  ∃ f : E → Fin k → E, (∀ e t, f e t ≠ e) ∧
    ∀ i, ∃ e t, C i e ∧ C i (f e t)

def SlotSDR {E I : Type} (k : Nat) (C : I → E → Prop) : Prop :=
  ∃ r : I → E × Fin k, (∀ i j, r i = r j → i = j) ∧ ∀ i, C i (r i).1

theorem slot_sdr_of_avoider {E I : Type} {k : Nat} {C : I → E → Prop}
    (hl : Linear C) (ha : SlotAvoidance k C) : SlotSDR k C := by
  classical
  obtain ⟨f, hf, hh⟩ := ha
  have hw (i : I) : ∃ p : E × Fin k, C i p.1 ∧ C i (f p.1 p.2) := by
    obtain ⟨e, t, h1, h2⟩ := hh i
    exact ⟨(e,t), h1,h2⟩
  let r : I → E × Fin k := fun i => Classical.choose (hw i)
  have hr (i : I) : C i (r i).1 ∧ C i (f (r i).1 (r i).2) := Classical.choose_spec (hw i)
  refine ⟨r, ?_, fun i => (hr i).1⟩
  intro i j h
  apply hl i j (r i).1 (f (r i).1 (r i).2) (Ne.symm (hf _ _)) (hr i).1 (hr i).2
  · rw [h]; exact (hr j).1
  · rw [h]; exact (hr j).2

theorem slot_avoider_of_sdr {E I : Type} {k : Nat} {C : I → E → Prop}
    (he : ∀ e : E, ∃ b, b ≠ e) (hp : HasPartner C) (hs : SlotSDR k C) : SlotAvoidance k C := by
  classical
  obtain ⟨r, hi, hm⟩ := hs
  let f : E → Fin k → E := fun e t =>
    if h : ∃ i, r i = (e,t) then
      let i := Classical.choose h
      Classical.choose (hp i (r i).1 (hm i))
    else Classical.choose (he e)
  have f_at (i : I) : f (r i).1 (r i).2 = Classical.choose (hp i (r i).1 (hm i)) := by
    have h : ∃ j, r j = ((r i).1,(r i).2) := ⟨i, by cases r i; rfl⟩
    have hji : Classical.choose h = i := hi _ _ (by simpa using Classical.choose_spec h)
    simp only [f, dite_eq_left h]
    rw [hji]
  refine ⟨f, ?_, ?_⟩
  · intro e t
    by_cases h : ∃ i, r i = (e,t)
    · obtain ⟨i, h⟩ := h
      have h' : (r i).1 = e := congrArg Prod.fst h
      have h'' : (r i).2 = t := congrArg Prod.snd h
      rw [← h', ← h'', f_at]
      exact (Classical.choose_spec (hp i (r i).1 (hm i))).2
    · simp only [f, dite_eq_right h]
      exact Classical.choose_spec (he e)
  · intro i
    refine ⟨(r i).1,(r i).2, hm i, ?_⟩
    rw [f_at]
    exact (Classical.choose_spec (hp i (r i).1 (hm i))).1

theorem linear_slot_avoidance_iff_sdr {E I : Type} {k : Nat} {C : I → E → Prop}
    (he : ∀ e : E, ∃ b, b ≠ e) (hp : HasPartner C) (hl : Linear C) :
    SlotAvoidance k C ↔ SlotSDR k C :=
  ⟨slot_sdr_of_avoider hl, slot_avoider_of_sdr he hp⟩

/-- The source's exact universal quantifier, including arbitrary functions. -/
def Unavoidable {E I : Type} (C : I → E → Prop) : Prop :=
  ∀ f : E → E, FPF f → ∃ i, ∀ e, C i e → ¬ C i (f e)

theorem unavoidable_iff_not_sdr {E I : Type} {C : I → E → Prop}
    (he : ∀ e : E, ∃ b, b ≠ e) (hp : HasPartner C) (hl : Linear C) :
    Unavoidable C ↔ ¬ SDR C := by
  classical
  rw [← linear_avoidance_iff_sdr he hp hl]
  constructor
  · intro hu ⟨f, hf, ha⟩
    obtain ⟨i, hi⟩ := hu f hf
    obtain ⟨e, he1, he2⟩ := ha i
    exact hi e he1 he2
  · intro h f hf
    apply Classical.byContradiction
    intro hn
    apply h
    refine ⟨f, hf, fun i => ?_⟩
    apply Classical.byContradiction
    intro hi
    apply hn
    refine ⟨i, fun e hm hfm => ?_⟩
    exact hi ⟨e, hm, hfm⟩

private theorem nodup_map_inj {A B : Type} (r : A → B)
    (hr : ∀ a b, r a = r b → a = b) (L : List A) (hn : L.Nodup) :
    (L.map r).Nodup := by
  induction L with
  | nil => simp
  | cons a L ih =>
    simp only [List.map_cons, List.nodup_cons] at hn ⊢
    refine ⟨?_, ih hn.2⟩
    intro hm
    obtain ⟨b, hb, hba⟩ := List.mem_map.mp hm
    exact hn.1 (hr b a hba ▸ hb)

theorem hall_necessary {E I : Type} {C : I → E → Prop} (hs : SDR C)
    (L : List I) (hn : L.Nodup) (U : List E)
    (hU : ∀ i, i ∈ L → ∀ e, C i e → e ∈ U) : L.length ≤ U.length := by
  obtain ⟨r, hr, hm⟩ := hs
  have hn' := nodup_map_inj r hr L hn
  have hsub : L.map r ⊆ U := by
    intro e he
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp he
    exact hU i hi (r i) (hm i)
  simpa only [List.length_map] using hn'.length_le_of_subset hsub

theorem finite_deficiency_unavoidable {E I : Type} {C : I → E → Prop}
    (he : ∀ e : E, ∃ b, b ≠ e) (hp : HasPartner C) (hl : Linear C)
    (L : List I) (hn : L.Nodup) (U : List E)
    (hU : ∀ i, i ∈ L → ∀ e, C i e → e ∈ U) (hd : U.length < L.length) :
    Unavoidable C := by
  apply (unavoidable_iff_not_sdr he hp hl).mpr
  intro hs
  have := hall_necessary hs L hn U hU
  omega

#print axioms sdr_of_avoider
#print axioms avoider_of_sdr
#print axioms linear_avoidance_iff_sdr
#print axioms slot_sdr_of_avoider
#print axioms slot_avoider_of_sdr
#print axioms linear_slot_avoidance_iff_sdr
#print axioms unavoidable_iff_not_sdr
#print axioms hall_necessary
#print axioms finite_deficiency_unavoidable

end EdgeMapping9
