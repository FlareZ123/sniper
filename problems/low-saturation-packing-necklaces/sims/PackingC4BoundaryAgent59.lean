import Std

/- Independent finite boundary verification for the C4 star-core proof.
   R = Fin 3, P = Fin 4; target Fin 5 value 4 is absence of a forbidden color.
   A palette is a two-element subset of R, encoded by its omitted element. -/
namespace PackingC4BoundaryAgent59

abbrev R := Fin 3
abbrev P := Fin 4
abbrev T := Fin 5

def inPalette (a : R) (c : Nat) : Prop := c < 3 ∧ c ≠ a.val
instance (a : R) (c : Nat) : Decidable (inPalette a c) := by
  unfold inPalette
  infer_instance

def pairOK (b a : R) (t d : T) (x : R) (h : P) : Prop :=
  x ≠ b ∧ h.val ≠ b.val ∧ h.val ≠ x.val ∧
  (inPalette a h.val ∨ inPalette a x.val) ∧
  h.val ≠ t.val ∧ x.val ≠ d.val
instance (b a : R) (t d : T) (x : R) (h : P) : Decidable (pairOK b a t d x h) := by
  unfold pairOK
  infer_instance

def tripleOK (a e : R) (t u d : T) (x : R) (h j : P) : Prop :=
  x.val ≠ d.val ∧ h.val ≠ x.val ∧ j.val ≠ x.val ∧ h ≠ j ∧
  (inPalette a h.val ∨ inPalette a x.val) ∧
  (inPalette e j.val ∨ inPalette e x.val) ∧
  h.val ≠ t.val ∧ j.val ≠ u.val
instance (a e : R) (t u d : T) (x : R) (h j : P) : Decidable (tripleOK a e t u d x h j) := by
  unfold tripleOK
  infer_instance

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_message : ∀ (b a : R) (t d : T),
    (t.val = 4 ∨ d ≠ t) → ∃ (x : R) (h : P), pairOK b a t d x h := by decide

-- Exact failure classification, stronger than the conservative pair message.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_failure_exact : ∀ (b a : R) (t d : T),
    (¬ ∃ (x : R) (h : P), pairOK b a t d x h) ↔
    (a ≠ b ∧ t.val < 3 ∧ t.val ≠ a.val ∧ t.val ≠ b.val ∧ d = t) := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triple_message : ∀ (a e : R) (t u d : T),
    ∃ (x : R) (h j : P), tripleOK a e t u d x h j := by decide

-- A cycle middle is chosen before its successor color is known.
theorem pair_middle_exists : ∀ (b a : R), ∃ x : R, x ≠ b ∧ inPalette a x.val := by decide

theorem cycle_pair_extension : ∀ (b a x : R) (s : P),
    x ≠ b → inPalette a x.val →
    ∃ h : P, h.val ≠ b.val ∧ h.val ≠ x.val ∧ h ≠ s := by decide

set_option maxHeartbeats 0 in
theorem cycle_triple_extension : ∀ (a e x : R) (u : T) (s : P),
    inPalette a x.val →
    ∃ h j : P, h.val ≠ x.val ∧ j.val ≠ x.val ∧ h ≠ j ∧ h ≠ s ∧
      j.val ≠ u.val ∧ (inPalette e x.val ∨ inPalette e j.val) := by decide

theorem safe_single : ∀ (t d : T), ∃ x : R, x.val ≠ t.val ∧ x.val ≠ d.val := by decide

theorem safe_pair : ∀ (t u : T), ∃ x y : R, x ≠ y ∧ x.val ≠ t.val ∧ y.val ≠ u.val := by decide

-- Isolated three-arm center with two zero leaves (the remaining leaf color p).
set_option maxHeartbeats 0 in
theorem two_zero_leaves : ∀ (a e : R) (p : P),
    ∃ h s t : P, h ≠ p ∧ s ≠ t ∧ s ≠ h ∧ t ≠ h ∧
      ¬ inPalette a s.val ∧ ¬ inPalette e t.val := by decide

#print axioms pair_message
#print axioms pair_failure_exact
#print axioms triple_message
#print axioms pair_middle_exists
#print axioms cycle_pair_extension
#print axioms cycle_triple_extension
#print axioms safe_single
#print axioms safe_pair
#print axioms two_zero_leaves
end PackingC4BoundaryAgent59
