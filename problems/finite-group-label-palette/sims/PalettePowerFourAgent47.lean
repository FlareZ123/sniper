import Std

namespace PalettePowerFourAgent47
abbrev Z4 := Fin 4

abbrev inPair (a b x : Z4) : Prop := x = a ∨ x = b

abbrev triOK (a b W : Z4) : Prop :=
  ∃ z : Z4, inPair a b z ∧ a+z ≠ b+z ∧ W ≠ a+z ∧ W ≠ b+z

def center (a b : Z4) (t : Nat) (x : Z4) : Z4 :=
  Fin.ofNat 4 t * (a+b) + x

abbrev gadgetOK (a b : Z4) (t : Nat) (W x : Z4) : Prop :=
  inPair a b x ∧ center a b t x ≠ W ∧ triOK a b (center a b t x)

abbrev pawOK (a b : Z4) : Prop := ∃ x : Z4, gadgetOK a b 1 x x

abbrev rootOK (a b W : Z4) : Prop :=
  (∃ x : Z4, gadgetOK a b 1 W x) ∧ (∃ y : Z4, gadgetOK a b 2 W y)

theorem triangle_forces_distinct (x y z : Z4) (h : x+z ≠ y+z) : x ≠ y := by
  intro hxy; subst y; exact h rfl

theorem forbidden_color_for_every_surviving_pair :
  ∀ a b : Z4, a < b → pawOK a b → ∃ W : Z4, ¬ rootOK a b W := by decide

theorem paw_excludes_order_two :
  ¬ pawOK (0:Z4) 2 ∧ ¬ pawOK (1:Z4) 3 := by decide

theorem canonical_nonzero_pair :
  pawOK (1:Z4) 2 ∧ (∀ W : Z4, W ≠ 0 → rootOK 1 2 W) := by
  constructor <;> decide

def addE (x y : Z4) : Z4 := Fin.ofNat 4 (Nat.xor x.val y.val)

def centerE (t : Nat) (x : Z4) : Z4 :=
  addE (Fin.ofNat 4 (t%2)) x

abbrev triE (W : Z4) : Prop :=
  ∃ z : Z4, inPair 2 3 z ∧ addE 2 z ≠ addE 3 z ∧ W ≠ addE 2 z ∧ W ≠ addE 3 z

abbrev gadgetE (t : Nat) (W x : Z4) : Prop :=
  inPair 2 3 x ∧ centerE t x ≠ W ∧ triE (centerE t x)

theorem elementary_root_unrestricted :
  ∀ W : Z4, (∃ x : Z4, gadgetE 1 W x) ∧ (∃ x : Z4, gadgetE 2 W x) := by decide

theorem elementary_paw : ∃ x : Z4, gadgetE 1 x x := by decide

abbrev anyTri (c W : Z4) : Prop :=
  ∃ a b z : Z4, a+b=c ∧ a≠b ∧ W≠a+z ∧ W≠b+z

theorem unrestricted_triangle_sums : ∀ c W : Z4, anyTri c W := by decide

theorem cyclic_ports : ∀ C W : Z4, ∃ j : Z4, C + 3 + j = W := by decide

theorem cyclic_port_closing :
  ∀ W x : Z4, inPair 1 2 x → ∃ y : Z4, inPair 1 2 y ∧ x+y≠W ∧ x+y≠y := by decide

theorem elementary_port_closing :
  ∀ W x : Z4, inPair 2 3 x → ∃ y : Z4, inPair 2 3 y ∧ addE x y≠W ∧ addE x y≠y := by decide

#print axioms triangle_forces_distinct
#print axioms forbidden_color_for_every_surviving_pair
#print axioms paw_excludes_order_two
#print axioms canonical_nonzero_pair
#print axioms elementary_root_unrestricted
#print axioms elementary_paw
#print axioms unrestricted_triangle_sums
#print axioms cyclic_ports
#print axioms cyclic_port_closing
#print axioms elementary_port_closing
end PalettePowerFourAgent47
