import Std

/- Finite checks for the three order-16 counterexamples. These are checks of
literal presentations on sixteen pairs, not a formalization of algebraic groups. -/
namespace SpeyerFinite

abbrev Elt := Fin 8 × Bool
abbrev Family := Fin 3 -- 0 dihedral, 1 quaternion, 2 semidihedral

def action (p : Family) : Fin 8 := if p.val = 2 then 3 else 7

def twist (p : Family) : Fin 8 := if p.val = 1 then 4 else 0

def mul (p : Family) (x y : Elt) : Elt :=
  (x.1 + (if x.2 then action p * y.1 else y.1) +
    (if x.2 && y.2 then twist p else 0), Bool.xor x.2 y.2)

def one : Elt := (0, false)
def r : Elt := (1, false)
def s : Elt := (0, true)
def r2 : Elt := (2, false)
def z : Elt := (4, false)

def inZ (x : Elt) : Prop := x.2 = false ∧ x.1.val % 4 = 0

def inB (x : Elt) : Prop := x.2 = false ∧ x.1.val % 2 = 0

def inRotation (x : Elt) : Prop := x.2 = false

def eqModZ (x y : Elt) : Prop := x.2 = y.2 ∧ x.1.val % 4 = y.1.val % 4

def eqModB (x y : Elt) : Prop := x.2 = y.2 ∧ x.1.val % 2 = y.1.val % 2

instance (x : Elt) : Decidable (inZ x) := inferInstanceAs (Decidable (_ ∧ _))
instance (x : Elt) : Decidable (inB x) := inferInstanceAs (Decidable (_ ∧ _))
instance (x : Elt) : Decidable (inRotation x) := inferInstanceAs (Decidable (_ = _))
instance (x y : Elt) : Decidable (eqModZ x y) := inferInstanceAs (Decidable (_ ∧ _))
instance (x y : Elt) : Decidable (eqModB x y) := inferInstanceAs (Decidable (_ ∧ _))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Quantify over the pair coordinates explicitly; Fin/Bool decidability is kernel-reduced.
theorem assoc_check : ∀ (p : Family) (a b c : Fin 8) (i j k : Bool),
    mul p (mul p (a,i) (b,j)) (c,k) = mul p (a,i) (mul p (b,j) (c,k)) := by decide

theorem identity_check : ∀ (p : Family) (a : Fin 8) (i : Bool),
    mul p one (a,i) = (a,i) ∧ mul p (a,i) one = (a,i) := by decide

theorem inverse_check : ∀ (p : Family) (a : Fin 8) (i : Bool),
    ∃ (b : Fin 8) (j : Bool), mul p (a,i) (b,j) = one ∧ mul p (b,j) (a,i) = one := by decide

theorem center_check : ∀ (p : Family) (a : Fin 8) (i : Bool),
    (∀ (b : Fin 8) (j : Bool), mul p (a,i) (b,j) = mul p (b,j) (a,i)) ↔ inZ (a,i) := by decide

theorem center_quotient_check : ∀ (p : Family) (a : Fin 8) (i : Bool),
    (∀ (b : Fin 8) (j : Bool), eqModZ (mul p (a,i) (b,j)) (mul p (b,j) (a,i))) ↔ inB (a,i) := by decide

theorem centralizer_check : ∀ (p : Family) (a : Fin 8) (i : Bool),
    mul p (a,i) r2 = mul p r2 (a,i) ↔ inRotation (a,i) := by decide

theorem quotient_klein_check : ∀ (p : Family) (a b : Fin 8) (i j : Bool),
    eqModB (mul p (a,i) (b,j)) (mul p (b,j) (a,i)) ∧ inB (mul p (a,i) (a,i)) := by decide

theorem r2_square_check : ∀ p : Family, mul p r r = r2 ∧ mul p r2 r2 = z := by decide

theorem outside_square_check : ∀ p : Family, inB (mul p s s) := by decide

def inv (p : Family) (x : Elt) : Elt :=
  ((if x.2 then action p * (0 - x.1 - twist p) else 0 - x.1), x.2)

def comm (p : Family) (x y : Elt) : Elt := mul p (mul p (mul p x y) (inv p x)) (inv p y)

theorem inverse_formula_check : ∀ (p : Family) (a : Fin 8) (i : Bool),
    mul p (a,i) (inv p (a,i)) = one ∧ mul p (inv p (a,i)) (a,i) = one := by decide

theorem reflection_comm_check : ∀ p : Family,
    inB (comm p s r) ∧ ¬ inZ (comm p s r) ∧ mul p (comm p s r) (comm p s r) = z := by decide

#print axioms assoc_check
#print axioms identity_check
#print axioms inverse_check
#print axioms center_check
#print axioms center_quotient_check
#print axioms centralizer_check
#print axioms quotient_klein_check
#print axioms r2_square_check
#print axioms outside_square_check
#print axioms inverse_formula_check
#print axioms reflection_comm_check

end SpeyerFinite
