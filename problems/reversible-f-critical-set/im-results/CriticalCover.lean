import Std

namespace CriticalCover

variable {U C : Type}

-- The lists enumerate the two disjoint parts of the incidence graph.
def degree (N : U → C → Bool) (cs : List C) (u : U) : Nat :=
  cs.countP (N u)

def selectedNeighbors (N : U → C → Bool) (cs : List C) (B : C → Bool) (u : U) : Nat :=
  cs.countP (fun c => N u c && B c)

def unselectedNeighbors (N : U → C → Bool) (cs : List C) (B : C → Bool) (u : U) : Nat :=
  cs.countP (fun c => N u c && !(B c))

theorem count_partition {α : Type} (l : List α) (p q : α → Bool) :
    l.countP (fun a => p a && q a) + l.countP (fun a => p a && !q a) = l.countP p := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp [hp,hq] <;> omega

theorem count_and_le {α : Type} (l : List α) (p q : α → Bool) :
    l.countP (fun a => p a && q a) ≤ l.countP q := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hq : q a <;> simp [hp,hq] <;> omega

theorem count_pos_iff {α : Type} (l : List α) (p : α → Bool) :
    0 < l.countP p ↔ ∃ a ∈ l, p a = true := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases h : p a <;> simp [List.countP_cons,h,ih]

-- Threshold equals degree on the U side; threshold one on the C side.
def Valid (N : U → C → Bool) (us : List U) (cs : List C)
    (A : U → Bool) (B : C → Bool) : Prop :=
  (∀ u ∈ us, if A u then unselectedNeighbors N cs B u < degree N cs u
      else degree N cs u ≤ selectedNeighbors N cs B u) ∧
  (∀ c ∈ cs, if B c then us.countP (fun u => N u c && !(A u)) < 1
      else 1 ≤ us.countP (fun u => N u c && A u))

def Covers (N : U → C → Bool) (us : List U) (cs : List C) (B : C → Bool) : Prop :=
  ∀ u ∈ us, ∃ c ∈ cs, N u c = true ∧ B c = true

theorem forced_rows (N : U → C → Bool) (us : List U) (cs : List C)
    (A : U → Bool) (B : C → Bool) (K : Nat)
    (hu : ∀ u ∈ us, K < degree N cs u)
    (hs : us.countP A + cs.countP B ≤ K)
    (hv : Valid N us cs A B) : ∀ u ∈ us, A u = true := by
  intro u hm
  have hd := hu u hm
  have h := hv.1 u hm
  cases ha : A u with
  | true => rfl
  | false =>
    simp only [ha, Bool.false_eq_true, ite_false] at h
    have hb := count_and_le cs (N u) B
    unfold selectedNeighbors at h
    omega

theorem stable_row_iff_cover (N : U → C → Bool) (cs : List C) (B : C → Bool) (u : U) :
    unselectedNeighbors N cs B u < degree N cs u ↔ ∃ c ∈ cs, N u c = true ∧ B c = true := by
  have hp := count_partition cs (N u) B
  have he := count_pos_iff cs (fun c => N u c && B c)
  unfold unselectedNeighbors degree
  constructor
  · intro h
    have hpos : 0 < cs.countP (fun c => N u c && B c) := by omega
    obtain ⟨c,hc,hb⟩ := he.mp hpos
    exact ⟨c,hc,by simpa using hb⟩
  · rintro ⟨c,hc,hN,hB⟩
    have hpos := he.mpr ⟨c,hc,by simp [hN,hB]⟩
    omega

theorem critical_cover_equiv (N : U → C → Bool) (us : List U) (cs : List C) (ell : Nat)
    (hu : ∀ u ∈ us, us.length + ell < degree N cs u)
    (hc : ∀ c ∈ cs, ∃ u ∈ us, N u c = true) :
    (∃ A B, us.countP A + cs.countP B ≤ us.length + ell ∧ Valid N us cs A B) ↔
    (∃ B, cs.countP B ≤ ell ∧ Covers N us cs B) := by
  constructor
  · rintro ⟨A,B,hs,hv⟩
    have ha := forced_rows N us cs A B (us.length+ell) hu hs hv
    have hcount := List.countP_eq_length.mpr ha
    refine ⟨B, by omega, ?_⟩
    intro u hm
    have h := hv.1 u hm
    rw [ha u hm] at h
    simp only [ite_true] at h
    exact (stable_row_iff_cover N cs B u).mp h
  · rintro ⟨B,hs,hcov⟩
    refine ⟨fun _ => true, B, ?_, ?_⟩
    · rw [List.countP_true]; omega
    · constructor
      · intro u hm
        simp only [ite_true]
        exact (stable_row_iff_cover N cs B u).mpr (hcov u hm)
      · intro c hm
        cases hB : B c with
        | true => simp [List.countP_eq_zero]
        | false =>
          simp only [Bool.false_eq_true, ite_false, Bool.and_true]
          obtain ⟨u,hu',hN⟩ := hc c hm
          have hp := (count_pos_iff us (fun u => N u c)).mpr ⟨u,hu',hN⟩
          omega

#print axioms forced_rows
#print axioms stable_row_iff_cover
#print axioms critical_cover_equiv
end CriticalCover
