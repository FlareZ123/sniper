import Std
namespace BajnokInverse131

def member (a : Fin 11) : Prop := a.val = 0 ∨ a.val = 1 ∨ a.val = 2 ∨ a.val = 4 ∨ a.val = 5 ∨ a.val = 7
instance (a : Fin 11) : Decidable (member a) := by unfold member; infer_instance

def occurs (s : Fin 11) : Prop := ∃ a b c : Fin 11,
  member a ∧ member b ∧ member c ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
  (a.val+b.val+c.val)%11 = s.val
instance (s : Fin 11) : Decidable (occurs s) := by unfold occurs; infer_instance

def count (P : Fin 11 → Prop) [DecidablePred P] : Nat := ((List.finRange 11).filter fun a => decide (P a)).length

theorem exactImage : ∀ s : Fin 11, occurs s ↔ s.val ≠ 4 := by decide

theorem sizes : count member = 6 ∧ count occurs = 10 := by decide

theorem minimumValue : count occurs = 3 * (count member - 3) + 1 ∧ count occurs < 11 := by decide

def AP (a d : Fin 11) : Prop := d.val ≠ 0 ∧ ∀ x : Fin 11,
  member x ↔ ∃ i : Fin 6, (a.val+i.val*d.val)%11 = x.val
instance (a d : Fin 11) : Decidable (AP a d) := by unfold AP; infer_instance

theorem notAP : ¬ ∃ a d : Fin 11, AP a d := by decide

#print axioms exactImage
#print axioms sizes
#print axioms minimumValue
#print axioms notAP
end BajnokInverse131
