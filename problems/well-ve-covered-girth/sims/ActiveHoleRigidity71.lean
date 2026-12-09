import Std

namespace ActiveHoleRigidity71

abbrev Pos := Fin 7

def plus (x : Pos) (n : Nat) : Pos := Fin.ofNat 7 (x.val + n)
def Dist3 (x y : Pos) : Prop := y = plus x 3 ∨ y = plus x 4
def Sel (h x : Pos) : Prop := x = plus h 2 ∨ x = plus h 5
instance (x y : Pos) : Decidable (Dist3 x y) := inferInstanceAs (Decidable (_ ∨ _))
instance (h x : Pos) : Decidable (Sel h x) := inferInstanceAs (Decidable (_ ∨ _))

theorem select_one_avoid_other : ∀ x y : Pos, Dist3 x y →
    ∃ h : Pos, Sel h x ∧ ¬ Sel h y := by decide
theorem hole_at_old_center_removes_both : ∀ x y : Pos, Dist3 x y →
    ¬ Sel x x ∧ ¬ Sel x y := by decide

-- A two-by-two connector incidence has no incident vertex of degree one.
-- Thus all four entries agree (empty or full).
theorem connector_mask (a b c d : Bool)
    (r0 : a = b) (r1 : c = d) (c0 : a = c) :
    (a = false ∧ b = false ∧ c = false ∧ d = false) ∨
    (a = true ∧ b = true ∧ c = true ∧ d = true) := by
  cases a <;> simp_all

#print axioms select_one_avoid_other
#print axioms hole_at_old_center_removes_both
#print axioms connector_mask

end ActiveHoleRigidity71
