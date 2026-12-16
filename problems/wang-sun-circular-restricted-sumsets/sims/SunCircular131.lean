import Std

namespace SunCircular131

def A1 (x : Fin 7) : Prop := x.val = 0 ∨ x.val = 1
def A2 (x : Fin 7) : Prop := x.val = 0 ∨ x.val = 1 ∨ x.val = 3 ∨ x.val = 4
def A3 (x : Fin 7) : Prop := x.val = 3 ∨ x.val = 4 ∨ x.val = 6
def A4 (x : Fin 7) : Prop := x.val = 0 ∨ x.val = 1 ∨ x.val = 3 ∨ x.val = 4 ∨ x.val = 6
instance (x : Fin 7) : Decidable (A1 x) := by unfold A1; infer_instance
instance (x : Fin 7) : Decidable (A2 x) := by unfold A2; infer_instance
instance (x : Fin 7) : Decidable (A3 x) := by unfold A3; infer_instance
instance (x : Fin 7) : Decidable (A4 x) := by unfold A4; infer_instance

def occurs (s : Fin 7) : Prop := ∃ a b c d : Fin 7,
  A1 a ∧ A2 b ∧ A3 c ∧ A4 d ∧ a ≠ b ∧ b ≠ c ∧ c ≠ d ∧ d ≠ a ∧
  (a.val+b.val+c.val+d.val)%7 = s.val
instance (s : Fin 7) : Decidable (occurs s) := by unfold occurs; infer_instance

theorem exactImage : ∀ s : Fin 7, occurs s ↔ s.val ≠ 2 := by decide

theorem missingTwo : ¬ occurs (2 : Fin 7) := by decide

def count (P : Fin 7 → Prop) [DecidablePred P] : Nat :=
  ((List.finRange 7).filter fun a => decide (P a)).length

theorem sizes : count A1 = 2 ∧ count A2 = 4 ∧ count A3 = 3 ∧ count A4 = 5 := by decide

theorem sizeImage : count occurs = 6 := by decide

theorem strictFailure : count occurs < min 7 (count A1 + count A2 + count A3 + count A4 - 2*4 + 1) := by decide

#print axioms exactImage
#print axioms missingTwo
#print axioms sizes
#print axioms sizeImage
#print axioms strictFailure
end SunCircular131
