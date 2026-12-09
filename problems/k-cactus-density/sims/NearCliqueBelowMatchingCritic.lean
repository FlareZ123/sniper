import Std

/-! Exact labelled deletion graphs for the pendant conversion.  This file does
not formalize the analytic sieve or asymptotic comparison. -/
namespace BelowMatchingCritic

inductive V (t m z : Nat) where
  | core : Fin t → V t m z
  | leaf : Fin m → V t m z
  | mate : Fin m → V t m z
  | iso : Fin z → V t m z
  deriving DecidableEq

abbrev PairLabel (t : Nat) := {p : Fin t × Fin t // p.1.val < p.2.val}
abbrev Label (t m : Nat) := Sum (PairLabel t) (Fin m)

def idx {t m : Nat} (hm : m ≤ t) (j : Fin m) : Fin t :=
  ⟨j.val, Nat.lt_of_lt_of_le j.isLt hm⟩

def ends {t m z : Nat} (hm : m ≤ t) (a : Nat) : Label t m → V t m z × V t m z
  | .inl p => (.core p.val.1, .core p.val.2)
  | .inr j => if j.val < a then (.core (idx hm j), .leaf j) else (.mate j, .leaf j)

def touch {t m z : Nat} (e : V t m z × V t m z) (v : V t m z) : Prop :=
  e.1 = v ∨ e.2 = v

def overlap {t m z : Nat} (e f : V t m z × V t m z) : Prop :=
  touch e f.1 ∨ touch e f.2

def deleted {t m z : Nat} (hm : m ≤ t) (a : Nat) (u v : V t m z) : Prop :=
  ∃ e : Label t m, let p := ends (z := z) hm a e;
    (p.1 = u ∧ p.2 = v) ∨ (p.1 = v ∧ p.2 = u)

theorem idx_injective {t m : Nat} (hm : m ≤ t) {i j : Fin m}
    (h : idx hm i = idx hm j) : i = j := by
  apply Fin.ext
  exact congrArg (fun x : Fin t => x.val) h

theorem ends_distinct {t m z : Nat} (hm : m ≤ t) (a : Nat) (e : Label t m) :
    (ends (z := z) hm a e).1 ≠ (ends hm a e).2 := by
  cases e with
  | inl p =>
    simp [ends]
    intro h
    have := congrArg Fin.val h
    have := p.property
    omega
  | inr j =>
    simp only [ends]
    split <;> simp

theorem unchanged {t m z : Nat} (hm : m ≤ t) (a : Fin m)
    (e : Label t m) (hne : e ≠ Sum.inr a) :
    ends (z := z) hm (a.val+1) e = ends hm a.val e := by
  cases e with
  | inl p => rfl
  | inr j =>
    have hv : j.val ≠ a.val := by
      intro h
      apply hne
      exact congrArg Sum.inr (Fin.ext h)
    have h : (j.val < a.val+1) ↔ (j.val < a.val) := by omega
    simp [ends, h]

theorem changed_before {t m z : Nat} (hm : m ≤ t) (a : Fin m) :
    ends (z := z) hm a.val (.inr a) = (.mate a, .leaf a) := by
  simp [ends]

theorem changed_after {t m z : Nat} (hm : m ≤ t) (a : Fin m) :
    ends (z := z) hm (a.val+1) (.inr a) = (.core (idx hm a), .leaf a) := by
  simp [ends]

theorem old_disjoint {t m z : Nat} (hm : m ≤ t) (a : Fin m)
    (e : Label t m) (hne : e ≠ Sum.inr a) :
    ¬ overlap (ends (z := z) hm a.val (.inr a)) (ends hm a.val e) := by
  rw [changed_before]
  cases e with
  | inl p => simp [ends, overlap, touch]
  | inr j =>
    have h : a ≠ j := by intro h; exact hne (congrArg Sum.inr h.symm)
    simp only [ends]
    split <;> simp [overlap, touch, h]

theorem new_overlap_core {t m z : Nat} (hm : m ≤ t) (a : Fin m)
    (p : PairLabel t) :
    overlap (ends (z := z) hm (a.val+1) (.inr a)) (ends hm (a.val+1) (.inl p)) ↔
    idx hm a = p.val.1 ∨ idx hm a = p.val.2 := by
  rw [changed_after]
  simp [ends, overlap, touch]

theorem new_disjoint_slots {t m z : Nat} (hm : m ≤ t) (a j : Fin m) (hne : j ≠ a) :
    ¬ overlap (ends (z := z) hm (a.val+1) (.inr a)) (ends hm (a.val+1) (.inr j)) := by
  rw [changed_after]
  have h : a ≠ j := Ne.symm hne
  have hi : idx hm a ≠ idx hm j := fun e => h (idx_injective hm e)
  simp only [ends]
  split <;> simp [overlap, touch, h, hi]

/-- The newly created overlap labels are precisely the other core endpoints.
The map is a bijection even when the changed core index is at a boundary. -/
def incidentLabel {t : Nat} (v w : Fin t) (h : w ≠ v) : PairLabel t :=
  if hl : v.val < w.val then ⟨(v,w), hl⟩ else
    ⟨(w,v), by change w.val < v.val; have hn : w.val ≠ v.val := fun e => h (Fin.ext e); omega⟩

theorem incidentLabel_touches {t : Nat} (v w : Fin t) (h : w ≠ v) :
    v = (incidentLabel v w h).val.1 ∨ v = (incidentLabel v w h).val.2 := by
  unfold incidentLabel
  split <;> simp

def otherEnd {t : Nat} (v : Fin t) (p : PairLabel t) : Fin t :=
  if p.val.1 = v then p.val.2 else p.val.1

theorem otherEnd_ne {t : Nat} (v : Fin t) (p : PairLabel t)
    (h : v = p.val.1 ∨ v = p.val.2) : otherEnd v p ≠ v := by
  unfold otherEnd
  split <;> rename_i hh
  · intro he
    have hh2 : p.val.1.val = p.val.2.val := by rw [hh, he]
    have := p.property
    omega
  · exact hh

theorem otherEnd_incident {t : Nat} (v w : Fin t) (h : w ≠ v) :
    otherEnd v (incidentLabel v w h) = w := by
  unfold incidentLabel
  split <;> simp [otherEnd, h]

theorem incident_otherEnd {t : Nat} (v : Fin t) (p : PairLabel t)
    (h : v = p.val.1 ∨ v = p.val.2) :
    incidentLabel v (otherEnd v p) (otherEnd_ne v p h) = p := by
  rcases h with h | h
  · subst v
    have hn : p.val.2 ≠ p.val.1 := by
      intro he
      have := p.property
      rw [he] at this
      omega
    apply Subtype.ext
    simp [otherEnd, incidentLabel, p.property]
  · subst v
    have hn : p.val.1 ≠ p.val.2 := by
      intro he
      have := p.property
      rw [he] at this
      omega
    have hl : ¬ p.val.2.val < p.val.1.val := by have := p.property; omega
    apply Subtype.ext
    simp [otherEnd, incidentLabel, hn, hl]

theorem anchor_marks_unchanged {t m z : Nat} (hm : m ≤ t) (a : Fin m)
    (u v : V t m z)
    (hu : u ≠ .mate a ∧ u ≠ .leaf a ∧ u ≠ .core (idx hm a))
    (hv : v ≠ .mate a ∧ v ≠ .leaf a ∧ v ≠ .core (idx hm a))
    (e : Label t m) :
    (touch (ends hm (a.val+1) e) u ∨ touch (ends hm (a.val+1) e) v) ↔
    (touch (ends hm a.val e) u ∨ touch (ends hm a.val e) v) := by
  by_cases he : e = Sum.inr a
  · subst e
    rw [changed_after, changed_before]
    simp [touch, Ne.symm hu.1, Ne.symm hu.2.1, Ne.symm hu.2.2,
      Ne.symm hv.1, Ne.symm hv.2.1, Ne.symm hv.2.2]
  · rw [unchanged hm a e he]

theorem surviving_anchor_unchanged {t m z : Nat} (hm : m ≤ t) (a : Fin m)
    (u v : V t m z)
    (hu : u ≠ .mate a ∧ u ≠ .leaf a ∧ u ≠ .core (idx hm a)) :
    deleted hm (a.val+1) u v ↔ deleted hm a.val u v := by
  unfold deleted
  constructor <;> rintro ⟨e, he⟩ <;> refine ⟨e, ?_⟩
  · by_cases h : e = Sum.inr a
    · subst e
      rw [changed_after] at he
      rcases he with he | he <;> exact False.elim (by
        first | exact hu.2.2 he.1.symm | exact hu.2.1 he.2.symm)
    · rw [unchanged hm a e h] at he
      exact he
  · by_cases h : e = Sum.inr a
    · subst e
      rw [changed_before] at he
      rcases he with he | he <;> exact False.elim (by
        first | exact hu.1 he.1.symm | exact hu.2.1 he.2.symm)
    · rw [unchanged hm a e h]
      exact he

#print axioms ends_distinct
#print axioms unchanged
#print axioms old_disjoint
#print axioms new_overlap_core
#print axioms new_disjoint_slots
#print axioms incidentLabel_touches
#print axioms otherEnd_ne
#print axioms otherEnd_incident
#print axioms incident_otherEnd
#print axioms anchor_marks_unchanged
#print axioms surviving_anchor_unchanged
end BelowMatchingCritic
