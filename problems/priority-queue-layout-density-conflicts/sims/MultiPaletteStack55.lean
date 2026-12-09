import Std

namespace MultiPaletteStack55

structure Copy where
  anchor : Nat
  color : Nat
  height : Nat
  finish : Nat
  deriving DecidableEq, Repr

def Live (p : Nat) (r : Copy) : Prop := r.anchor < p ∧ p ≤ r.finish

def Cross (a b : Copy) : Prop :=
  a.anchor < b.anchor ∧ b.anchor ≤ a.finish ∧ a.finish < b.finish ∧ a.color ≠ b.color

def EndOrder (s : List Copy) : Prop := s.Pairwise (fun a b => a.finish ≤ b.finish)

def ColorOrder (s : List Copy) : Prop :=
  s.Pairwise (fun a b => a.color = b.color → a.height < b.height)

/-- Remove the consecutive top records with ends strictly below a threshold. -/
def trim (d : Nat) : List Copy → List Copy
  | [] => []
  | r :: rs => if r.finish < d then trim d rs else r :: rs

theorem trim_mem {d : Nat} {s : List Copy} {r : Copy}
    (hr : r ∈ trim d s) : r ∈ s := by
  induction s with
  | nil => simp [trim] at hr
  | cons a as ih =>
    by_cases h : a.finish < d
    · simp [trim, h] at hr
      exact List.mem_cons_of_mem _ (ih hr)
    · simpa [trim, h] using hr

theorem trim_keeps_ge {d : Nat} {s : List Copy} {r : Copy}
    (hr : r ∈ s) (hd : d ≤ r.finish) : r ∈ trim d s := by
  induction s with
  | nil => simp at hr
  | cons a as ih =>
    by_cases h : a.finish < d
    · rw [trim, ite_eq_left h]
      rcases List.mem_cons.mp hr with he | hm
      · subst r
        omega
      · exact ih hm
    · simpa [trim, h] using hr

theorem trim_pairwise {R : Copy → Copy → Prop} {d : Nat} {s : List Copy}
    (hs : s.Pairwise R) : (trim d s).Pairwise R := by
  induction s with
  | nil => simp [trim]
  | cons a as ih =>
    by_cases h : a.finish < d
    · rw [trim, ite_eq_left h]
      exact ih (List.pairwise_cons.mp hs).2
    · simpa [trim, h] using hs

theorem trim_all_ge {d : Nat} {s : List Copy} (hs : EndOrder s)
    {r : Copy} (hr : r ∈ trim d s) : d ≤ r.finish := by
  induction s with
  | nil => simp [trim] at hr
  | cons a as ih =>
    have hp := List.pairwise_cons.mp hs
    by_cases h : a.finish < d
    · rw [trim, ite_eq_left h] at hr
      exact ih hp.2 hr
    · rw [trim, ite_eq_right h] at hr
      rcases List.mem_cons.mp hr with he | hm
      · subst r
        omega
      · have hh := hp.1 r hm
        omega

/-- The excluded cross-palette overlap is exactly the situation in which
    insertion would have to pop a live record of another free color. -/
theorem crossed_same_color (a b : Copy) (ha : Live b.anchor a)
    (he : a.finish < b.finish) (hx : ¬ Cross a b) : a.color = b.color := by
  by_cases hn : a.color = b.color
  · exact hn
  · exact False.elim (hx ⟨ha.1, ha.2, he, hn⟩)

/-- A legal newer copy dominating an older one preserves all future
    threshold witnesses of that color. -/
theorem future_dominance (a b : Copy) (p H : Nat)
    (hc : a.color = b.color) (hh : b.height < a.height)
    (he : a.finish < b.finish) (hp : Live p a) (hn : b.anchor < p)
    (hH : a.height ≤ H) : Live p b ∧ b.color = a.color ∧ b.height ≤ H := by
  have hpa := hp.2
  exact ⟨⟨hn, by omega⟩, hc.symm, by omega⟩

/-- After the expiry trim, every remaining copy covers the current probe
    provided all old anchors precede it. No previously live copy is lost. -/
theorem expiry_exact {s : List Copy} {p : Nat} (hs : EndOrder s)
    (ha : ∀ r ∈ s, r.anchor < p) (r : Copy) :
    r ∈ trim p s ↔ r ∈ s ∧ Live p r := by
  constructor
  · intro hm
    exact ⟨trim_mem hm, ha r (trim_mem hm), trim_all_ge hs hm⟩
  · intro h
    exact trim_keeps_ge h.1 h.2.2

/-- Insertion preserves the common endpoint stack order, even when equal
    ends of different colors remain on the stack. -/
theorem push_end_order {s : List Copy} (hs : EndOrder s) (b : Copy) :
    EndOrder (b :: trim b.finish s) := by
  apply List.pairwise_cons.mpr
  exact ⟨fun r hr => trim_all_ge hs hr, trim_pairwise hs⟩

/-- Legal insertion also preserves strictly decreasing heights within each
    color from the older to the newer live stack records. -/
theorem push_color_order {s : List Copy} (hs : ColorOrder s) (b : Copy)
    (hh : ∀ a ∈ s, a.color = b.color → b.height < a.height) :
    ColorOrder (b :: trim b.finish s) := by
  apply List.pairwise_cons.mpr
  exact ⟨fun r hr hc => hh r (trim_mem hr) hc.symm, trim_pairwise hs⟩

def Witness (s : List Copy) (c p H : Nat) : Prop :=
  ∃ r ∈ s, r.color = c ∧ Live p r ∧ r.height ≤ H

/-- Exact threshold preservation, simultaneously for EVERY color and
    every future probe, when the free-copy overlap cover has been removed. -/
theorem push_witness_exact {s : List Copy} (b : Copy)
    (ha : ∀ a ∈ s, Live b.anchor a)
    (hx : ∀ a ∈ s, ¬ Cross a b)
    (hh : ∀ a ∈ s, a.color = b.color → b.height < a.height)
    {c p H : Nat} (hp : b.anchor < p) :
    Witness (b :: s) c p H ↔ Witness (b :: trim b.finish s) c p H := by
  constructor
  · rintro ⟨r, hr, hc, hl, hH⟩
    rcases List.mem_cons.mp hr with he | hm
    · subst r
      exact ⟨b, by simp, hc, hl, hH⟩
    · by_cases he : b.finish ≤ r.finish
      · exact ⟨r, List.mem_cons_of_mem _ (trim_keeps_ge hm he), hc, hl, hH⟩
      · have he' : r.finish < b.finish := by omega
        have hc' := crossed_same_color r b (ha r hm) he' (hx r hm)
        have hd := future_dominance r b p H hc' (hh r hm hc') he' hl hp hH
        exact ⟨b, by simp, hd.2.1.trans hc, hd.1, hd.2.2⟩
  · rintro ⟨r, hr, hc, hl, hH⟩
    rcases List.mem_cons.mp hr with he | hm
    · subst r
      exact ⟨b, by simp, hc, hl, hH⟩
    · exact ⟨r, List.mem_cons_of_mem _ (trim_mem hm), hc, hl, hH⟩

/-- First record of a specified color in the shared stack. -/
def firstColor (c : Nat) : List Copy → Option Copy
  | [] => none
  | r :: rs => if r.color = c then some r else firstColor c rs

theorem firstColor_mem {c : Nat} {s : List Copy} {r : Copy}
    (hr : firstColor c s = some r) : r ∈ s ∧ r.color = c := by
  induction s with
  | nil => simp [firstColor] at hr
  | cons a as ih =>
    by_cases h : a.color = c
    · simp [firstColor, h] at hr
      subst r
      exact ⟨by simp, h⟩
    · rw [firstColor, ite_eq_right h] at hr
      exact ⟨List.mem_cons_of_mem _ (ih hr).1, (ih hr).2⟩

theorem firstColor_min {c : Nat} {s : List Copy} {r : Copy}
    (hs : ColorOrder s) (hr : firstColor c s = some r)
    (a : Copy) (ha : a ∈ s) (hc : a.color = c) : r.height ≤ a.height := by
  induction s with
  | nil => simp at ha
  | cons x xs ih =>
    have hpair := List.pairwise_cons.mp hs
    by_cases h : x.color = c
    · simp [firstColor, h] at hr
      subst r
      rcases List.mem_cons.mp ha with he | hm
      · subst a
        omega
      · have hl := hpair.1 a hm (h.trans hc.symm)
        omega
    · rw [firstColor, ite_eq_right h] at hr
      rcases List.mem_cons.mp ha with he | hm
      · subst a
        exact False.elim (h hc)
      · exact ih hpair.2 hr hm

theorem firstColor_push_same (s : List Copy) (r : Copy) :
    firstColor r.color (r :: s) = some r := by simp [firstColor]

theorem firstColor_push_other (s : List Copy) (r : Copy) (c : Nat)
    (h : r.color ≠ c) : firstColor c (r :: s) = firstColor c s := by
  simp [firstColor, h]

theorem firstColor_none_iff (c : Nat) (s : List Copy) :
    firstColor c s = none ↔ ∀ r ∈ s, r.color ≠ c := by
  induction s with
  | nil => simp [firstColor]
  | cons a as ih =>
    by_cases h : a.color = c
    · simp [firstColor, h]
    · simp [firstColor, h, ih]

#print axioms trim_mem
#print axioms trim_keeps_ge
#print axioms trim_pairwise
#print axioms trim_all_ge
#print axioms crossed_same_color
#print axioms future_dominance
#print axioms expiry_exact
#print axioms push_end_order
#print axioms push_color_order
#print axioms push_witness_exact
#print axioms firstColor_mem
#print axioms firstColor_min
#print axioms firstColor_push_same
#print axioms firstColor_push_other
#print axioms firstColor_none_iff

end MultiPaletteStack55
