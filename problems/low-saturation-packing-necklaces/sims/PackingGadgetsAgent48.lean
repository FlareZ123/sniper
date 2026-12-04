import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxHeartbeats 0
set_option synthInstance.maxSize 100000

namespace PackingGadgetsAgent48

abbrev R := Fin 3
abbrev P := Fin 4
abbrev Target := Fin 5 -- 4 means absent; 0..3 forbid that positive color

def liftR (x : R) : P := Fin.castLE (by decide : 3 <= 4) x

def avoids (c : P) (t : Target) : Prop := t.val ≠ c.val

def hits (h x : P) (a b : R) : Prop :=
  h = liftR a ∨ h = liftR b ∨ x = liftR a ∨ x = liftR b

instance (c : P) (t : Target) : Decidable (avoids c t) := inferInstanceAs (Decidable (t.val ≠ c.val))
instance (h x : P) (a b : R) : Decidable (hits h x a b) :=
  inferInstanceAs (Decidable (h = liftR a ∨ h = liftR b ∨ x = liftR a ∨ x = liftR b))

theorem pair_message :
  ∀ (b a a' : R) (t d : Target), a ≠ a' → (t.val = 4 ∨ d ≠ t) →
    ∃ (x : R) (h : P), x ≠ b ∧ h ≠ liftR b ∧ h ≠ liftR x ∧
      hits h (liftR x) a a' ∧ avoids h t ∧ avoids (liftR x) d := by
  decide

theorem triple_message :
  ∀ (a a' b b' : R) (t u d : Target), a ≠ a' → b ≠ b' →
    ∃ (x : R) (h j : P), h ≠ liftR x ∧ j ≠ liftR x ∧ h ≠ j ∧
      hits h (liftR x) a a' ∧ hits j (liftR x) b b' ∧
      avoids h t ∧ avoids j u ∧ avoids (liftR x) d := by
  decide

-- A cycle's middle can be chosen first from its output center's zero-leaf palette.
-- Any next-middle color can then be forbidden at the output center.
theorem pair_cycle :
  ∀ (b a a' x : R) (d : P), a ≠ a' → x ≠ b → (x = a ∨ x = a') →
    ∃ h : P, h ≠ liftR b ∧ h ≠ liftR x ∧ h ≠ d ∧ hits h (liftR x) a a' := by
  decide

theorem triple_cycle :
  ∀ (a a' b b' x : R) (t : Target) (d : P), a ≠ a' → b ≠ b' → (x = a ∨ x = a') →
    ∃ h j : P, h ≠ liftR x ∧ j ≠ liftR x ∧ h ≠ j ∧
      hits h (liftR x) a a' ∧ hits j (liftR x) b b' ∧ h ≠ d ∧ avoids j t := by
  decide

#print axioms pair_message
#print axioms triple_message
#print axioms pair_cycle
#print axioms triple_cycle

end PackingGadgetsAgent48
