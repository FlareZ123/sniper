import Std

def bx (x y : Fin 2) : Fin 2 := ⟨(x.val+y.val)%2, by omega⟩
def phys (c f B a : Fin 2) : Nat := (bx c f).val + 2*(bx B a).val
def I (D t : Fin 2) : Nat := 2*D.val+t.val
def O (D t : Fin 2) : Nat := 2*(1-D.val)+1-t.val

theorem signed_credit : ∀ (c d x y : Fin 2),
  ((bx c d).val + (bx x y).val)%2=0 ↔ bx c x = bx d y := by decide

theorem genuine_pin_safe : ∀ (c B C a : Fin 2),
  phys c 1 B a ≠ phys (bx c 1) 0 C (bx (bx (bx a B) C) 1) := by decide

theorem cap_pin_safe : ∀ (c B C a D t : Fin 2),
  let X := phys c 1 B a
  let Y := phys c 0 C (bx (bx a B) C)
  ¬ (X=I D t ∧ Y=O D t) ∧ ¬ (X=O D t ∧ Y=I D t) := by decide

theorem h4_equality : ∀ b : Fin 5,
  -4*(b.val : Int)*(4-(b.val : Int)) ≤ -16 → b.val=2 := by decide

theorem h5_equality : ∀ b : Fin 6,
  32-4*(b.val : Int)*(7-(b.val : Int)) ≤ -16 → b.val=3 ∨ b.val=4 := by decide

theorem cap_two_root_sum : ∀ (x y : Fin 4) (D t : Fin 2),
  (x.val+y.val)%4=1 → ¬ (x.val=I D t ∧ y.val=O D t) ∧ ¬ (x.val=O D t ∧ y.val=I D t) := by decide

#print axioms signed_credit
#print axioms genuine_pin_safe
#print axioms cap_pin_safe
#print axioms h4_equality
#print axioms h5_equality
#print axioms cap_two_root_sum
