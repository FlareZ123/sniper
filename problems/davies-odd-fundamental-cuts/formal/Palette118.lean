import Std

namespace Palette118
abbrev V := BitVec 3

def Fits (A S : V → Prop) : Prop := ∃ t, ∀ x, A x → S (x ^^^ t)
def Avoid (B : V → Prop) : V → Prop := fun x => ¬ B x

theorem xor_cancel (x y : V) : (x ^^^ y) ^^^ y = x := by
  rw [BitVec.xor_assoc]
  simp

theorem fit_complement (A B : V → Prop) :
    Fits A (Avoid B) ↔ Fits B (Avoid A) := by
  constructor <;> intro h
  · obtain ⟨t, ht⟩ := h
    refine ⟨t, ?_⟩
    intro b hb hab
    exact ht (b ^^^ t) hab (by simpa only [xor_cancel] using hb)
  · obtain ⟨t, ht⟩ := h
    refine ⟨t, ?_⟩
    intro a ha hba
    exact ht (a ^^^ t) hba (by simpa only [xor_cancel] using ha)

def pair (d : V) : V → Prop := fun x => x = 0 ∨ x = d
def triple (a b : V) : V → Prop := fun x => x = 0 ∨ x = a ∨ x = b

theorem six_fit (A : V → Prop) (d : V) :
    Fits A (Avoid (pair d)) ↔ ∃ u, ¬ A u ∧ ¬ A (u ^^^ d) := by
  rw [fit_complement]
  constructor
  · rintro ⟨t, ht⟩
    refine ⟨t, ?_, ?_⟩
    · simpa [Avoid] using ht 0 (Or.inl rfl)
    · simpa [Avoid, BitVec.xor_comm] using ht d (Or.inr rfl)
  · rintro ⟨t, h0, hd⟩
    refine ⟨t, ?_⟩
    intro x hx
    rcases hx with rfl | rfl
    · simpa [Avoid] using h0
    · simpa [Avoid, BitVec.xor_comm] using hd

theorem five_fit (A : V → Prop) (a b : V) :
    Fits A (Avoid (triple a b)) ↔ ∃ u, ¬ A u ∧ ¬ A (u ^^^ a) ∧ ¬ A (u ^^^ b) := by
  rw [fit_complement]
  constructor
  · rintro ⟨t, ht⟩
    refine ⟨t, ?_, ?_, ?_⟩
    · simpa [Avoid] using ht 0 (Or.inl rfl)
    · simpa [Avoid, BitVec.xor_comm] using ht a (Or.inr (Or.inl rfl))
    · simpa [Avoid, BitVec.xor_comm] using ht b (Or.inr (Or.inr rfl))
  · rintro ⟨t, h0, ha, hb⟩
    refine ⟨t, ?_⟩
    intro x hx
    rcases hx with rfl | rfl | rfl
    · simpa [Avoid] using h0
    · simpa [Avoid, BitVec.xor_comm] using ha
    · simpa [Avoid, BitVec.xor_comm] using hb

-- All-size parity semantics for the finite coloring certificate.
abbrev Color := Fin 4

def parity (c : Color) : List Color → Bool
  | [] => false
  | a :: xs => (a == c) ^^ parity c xs

def multiplicity (c : Color) : List Color → Nat
  | [] => 0
  | a :: xs => (if a = c then 1 else 0) + multiplicity c xs

theorem parity_eq_count (c : Color) (xs : List Color) :
    parity c xs = true ↔ multiplicity c xs % 2 = 1 := by
  induction xs with
  | nil => simp [parity, multiplicity]
  | cons a xs ih =>
    by_cases h : a = c
    · subst a
      simp [parity, multiplicity]
      have hm : multiplicity c xs % 2 < 2 := Nat.mod_lt _ (by decide)
      cases hp : parity c xs <;> simp [hp] at ih ⊢ <;> omega
    · have he : (a == c) = false := by simp [h]
      simpa [parity, multiplicity, h, he] using ih

theorem parity_append (c : Color) (xs ys : List Color) :
    parity c (xs ++ ys) = (parity c xs ^^ parity c ys) := by
  induction xs with
  | nil => simp [parity]
  | cons x xs ih =>
    simp only [List.cons_append, parity, ih]
    cases (x == c) <;> cases (parity c xs) <;> cases (parity c ys) <;> rfl

def good (xs : List Color) : Prop := ∃ c, multiplicity c xs % 2 = 1

theorem good_three (xs ys zs : List Color) :
    good (xs ++ ys ++ zs) ↔ ∃ c, ((parity c xs ^^ parity c ys) ^^ parity c zs) = true := by
  unfold good
  constructor
  · rintro ⟨c, hc⟩
    refine ⟨c, ?_⟩
    have hp := (parity_eq_count c (xs ++ ys ++ zs)).2 hc
    simpa only [parity_append] using hp
  · rintro ⟨c, hc⟩
    refine ⟨c, (parity_eq_count c (xs ++ ys ++ zs)).1 ?_⟩
    simpa only [parity_append] using hc

-- Literal row preservation under a chord injection, arbitrary row length and palette.
theorem pullback {E F : Type} (inj : E → F) (col : F → Color) (row : List E) :
    good (row.map (col ∘ inj)) ↔ good ((row.map inj).map col) := by
  rw [List.map_map]

#print axioms fit_complement
#print axioms six_fit
#print axioms five_fit
#print axioms parity_eq_count
#print axioms parity_append
#print axioms good_three
#print axioms pullback
end Palette118
