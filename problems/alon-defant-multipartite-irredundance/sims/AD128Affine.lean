import Std
namespace AD128Affine

/-- The order-five affine-plane point code, one coordinate per direction. -/
def pointLabel (p : Fin 25) (i : Fin 6) : Nat :=
  if i.val = 0 then p.val / 5
  else (p.val % 5 + 25 - (i.val-1)*(p.val/5)) % 5

def wordLabel (w : Fin 15625) (i : Fin 6) : Nat := (w.val / 5^i.val) % 5

def agrees (w : Fin 15625) (p : Fin 25) : Prop :=
  ∃ i : Fin 6, wordLabel w i = pointLabel p i
instance (w p) : Decidable (agrees w p) := by unfold agrees; infer_instance

def compatible (w : Fin 15625) : Prop := ∀ p : Fin 25, agrees w p
instance (w) : Decidable (compatible w) := by unfold compatible; infer_instance

def isPointWord (w : Fin 15625) : Prop := ∃ p : Fin 25, ∀ i : Fin 6, wordLabel w i = pointLabel p i
instance (w) : Decidable (isPointWord w) := by unfold isPointWord; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem point_code_intersects : ∀ p q : Fin 25, ∃ i : Fin 6, pointLabel p i = pointLabel q i := by decide

def normalizedWordLabel (w : Fin 625) (i : Fin 6) : Nat :=
  if i.val < 2 then 0 else (w.val / 5^(i.val-2)) % 5

def normalizedCompatible (w : Fin 625) : Prop :=
  ∀ p : Fin 25, ∃ i : Fin 6, normalizedWordLabel w i = pointLabel p i
instance (w) : Decidable (normalizedCompatible w) := by unfold normalizedCompatible; infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem point_code_normalized_maximal : ∀ w : Fin 625, normalizedCompatible w → w.val = 0 := by decide

theorem pointLabel_lt : ∀ p : Fin 25, ∀ i : Fin 6, pointLabel p i < 5 := by decide

def wordFin (w : Fin 15625) (i : Fin 6) : Fin 5 :=
  ⟨wordLabel w i, Nat.mod_lt _ (by decide)⟩

def mkPoint (x y : Fin 5) : Fin 25 := ⟨5*x.val+y.val, by omega⟩

def pointAdd (p c : Fin 25) : Fin 25 :=
  ⟨5*((p.val/5+c.val/5)%5)+((p.val%5+c.val%5)%5), by omega⟩

theorem mkPoint_zero : ∀ x y : Fin 5, pointLabel (mkPoint x y) 0 = x.val := by decide
theorem mkPoint_one : ∀ x y : Fin 5, pointLabel (mkPoint x y) 1 = y.val := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem label_add : ∀ p c : Fin 25, ∀ i : Fin 6,
    pointLabel (pointAdd p c) i = (pointLabel p i + pointLabel c i) % 5 := by decide

def center (w : Fin 15625) : Fin 25 := mkPoint (wordFin w 0) (wordFin w 1)

def diffLabel (w : Fin 15625) (i : Fin 6) : Nat :=
  (wordLabel w i + 5 - pointLabel (center w) i) % 5

def diffFin (w : Fin 15625) (i : Fin 6) : Fin 5 := ⟨diffLabel w i, Nat.mod_lt _ (by decide)⟩

def pack (a b c d : Fin 5) : Fin 625 :=
  ⟨a.val + 5*b.val + 25*c.val + 125*d.val, by omega⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pack_labels : ∀ a b c d : Fin 5,
    normalizedWordLabel (pack a b c d) 2 = a.val ∧
    normalizedWordLabel (pack a b c d) 3 = b.val ∧
    normalizedWordLabel (pack a b c d) 4 = c.val ∧
    normalizedWordLabel (pack a b c d) 5 = d.val := by decide

def normalize (w : Fin 15625) : Fin 625 := pack (diffFin w 2) (diffFin w 3) (diffFin w 4) (diffFin w 5)

theorem sub_self_mod : ∀ a : Fin 5, (a.val + 5 - a.val) % 5 = 0 := by decide

theorem normalization_labels (w : Fin 15625) (i : Fin 6) :
    normalizedWordLabel (normalize w) i = diffLabel w i := by
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by omega
  have hp := pack_labels (diffFin w 2) (diffFin w 3) (diffFin w 4) (diffFin w 5)
  rcases hi with hi | hi | hi | hi | hi | hi
  · subst i
    unfold diffLabel center
    rw [mkPoint_zero]
    change 0 = (wordLabel w 0 + 5 - wordLabel w 0) % 5
    exact (sub_self_mod (wordFin w 0)).symm
  · subst i
    unfold diffLabel center
    rw [mkPoint_one]
    change 0 = (wordLabel w 1 + 5 - wordLabel w 1) % 5
    exact (sub_self_mod (wordFin w 1)).symm
  · subst i; exact hp.1
  · subst i; exact hp.2.1
  · subst i; exact hp.2.2.1
  · subst i; exact hp.2.2.2

theorem sub_add_mod : ∀ a b : Fin 5, ((a.val+b.val)%5+5-b.val)%5=a.val := by decide

theorem normalize_compatible (w : Fin 15625) (h : compatible w) : normalizedCompatible (normalize w) := by
  intro p
  obtain ⟨i,hi⟩ := h (pointAdd p (center w))
  refine ⟨i, ?_⟩
  rw [normalization_labels]
  unfold diffLabel
  rw [hi, label_add]
  exact sub_add_mod ⟨pointLabel p i, pointLabel_lt p i⟩ ⟨pointLabel (center w) i, pointLabel_lt (center w) i⟩

theorem sub_zero_eq : ∀ a b : Fin 5, (a.val + 5 - b.val) % 5 = 0 → a.val = b.val := by decide

/-- Exact full-grid maximality, reduced to 625 normalized words by translation. -/
theorem point_code_maximal (w : Fin 15625) (h : compatible w) : isPointWord w := by
  have hn := point_code_normalized_maximal (normalize w) (normalize_compatible w h)
  have he : normalize w = 0 := Fin.ext hn
  refine ⟨center w, ?_⟩
  intro i
  have hd : diffLabel w i = 0 := by
    rw [← normalization_labels, he]
    simp [normalizedWordLabel]
  exact sub_zero_eq (wordFin w i) ⟨pointLabel (center w) i, pointLabel_lt (center w) i⟩ hd

#print axioms point_code_intersects
#print axioms point_code_normalized_maximal
#print axioms label_add
#print axioms pack_labels
#print axioms normalization_labels
#print axioms normalize_compatible
#print axioms point_code_maximal
end AD128Affine
