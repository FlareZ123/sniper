import Std
open Lean.Grind
namespace Monogene103

-- Multiplicative labels 0..5 denote 1,g,...,g^5; label 6 is additive zero.
abbrev H := Fin 7
def z : H := 6
def one : H := 0
def e : H := 3

def mulH (a b : H) : H :=
  if a = z || b = z then z else ⟨(a.val+b.val)%6, by omega⟩
def invH (a : H) : H :=
  if a=z then z else ⟨(6-a.val)%6, by omega⟩
def negH (a : H) : H := mulH e a

def row : H → Nat
  | 0 => 1
  | 1 => 3
  | 2 => 7
  | 3 => 127
  | 4 => 49
  | 5 => 33
  | _ => 1

def bit (a : H) : Nat := 2^a.val
def scale (a : H) (m : Nat) : Nat :=
  (List.finRange 7).foldl (fun u c => if m.testBit c.val then u ||| bit (mulH a c) else u) 0
def addH (a b : H) : Nat :=
  if a=z then bit b else if b=z then bit a
  else scale a (row (mulH (invH a) b))
def mem (a b c : H) : Prop := (addH a b).testBit c.val = true
instance (a b c : H) : Decidable (mem a b c) := inferInstanceAs (Decidable ((addH a b).testBit c.val = true))
def unionMap (m : Nat) (f : H → Nat) : Nat :=
  (List.finRange 7).foldl (fun u c => if m.testBit c.val then u ||| f c else u) 0

-- Check the complete operation, not just the normalized row.
theorem group_axioms :
  (one ≠ z) ∧ (∀ a, mulH a one = a ∧ mulH a z = z) ∧
  (∀ a b, mulH a b = mulH b a) ∧
  (∀ a b c, mulH (mulH a b) c = mulH a (mulH b c)) ∧
  (∀ a, a ≠ z → mulH a (invH a) = one ∧ invH a ≠ z) ∧
  (∀ a b, a ≠ z → b ≠ z → mulH a b ≠ z) := by decide

theorem addition_identity : ∀ a, addH a z = bit a ∧ addH z a = bit a := by decide
theorem addition_nonempty : ∀ a b, ∃ c, mem a b c := by decide
theorem addition_comm : ∀ a b, addH a b = addH b a := by decide
theorem addition_assoc : ∀ a b c,
  unionMap (addH a b) (fun d => addH d c) = unionMap (addH b c) (fun d => addH a d) := by decide
theorem inverse_unique : ∀ a b, mem a b z ↔ b = negH a := by decide
theorem reversible : ∀ a b c, mem a b c ↔ mem c (negH a) b := by decide
theorem distributive : ∀ a b c, scale a (addH b c) = addH (mulH a b) (mulH a c) := by decide
theorem monogene : ∀ a, a ≠ z → addH a (negH a) = 127 := by decide

theorem identity_closed : ∀ a, mem one one a → a = one := by decide
theorem required_witness : mem one 2 1 := by decide
theorem negative_square_ne_identity : ∀ a, mulH e (mulH a a) ≠ one := by decide

-- Every actual field quotient induces a map satisfying these hypotheses.
-- Strong normalized addition is the usual quotient lifting property: divide
-- a representative of the identity coset out of both summands.
structure QuotientColor (K : Type) [CommRing K] where
  label : K → H
  zero_label : label 0 = z
  one_label : label 1 = one
  neg_one_label : label (-1) = e
  multiplicative : ∀ a b, label (a*b) = mulH (label a) (label b)
  additive : ∀ a b, mem (label a) (label b) (label (a+b))
  strong_row : ∀ a b, mem one a b → ∃ x, label x = a ∧ label (1+x) = b

-- An elementary polynomial identity in arbitrary characteristic.
theorem polynomial_identity {K : Type} [CommRing K] (x : K) :
    (x*x*x + -((1+x)*(1+x)*(1+x))) + -(x*(1+x)) = -((1+x+x)*(1+x+x)) := by
  grind

theorem no_quotient_color {K : Type} [CommRing K] (C : QuotientColor K) : False := by
  obtain ⟨x, hx, hy⟩ := C.strong_row 2 1 required_witness
  have negLabel (a : K) : C.label (-a) = mulH e (C.label a) := by
    rw [Ring.neg_eq_neg_one_mul, C.multiplicative, C.neg_one_label]
  have hcube : C.label (x*x*x) = one := by
    rw [C.multiplicative, C.multiplicative, hx]
    decide
  have hycube : C.label (-((1+x)*(1+x)*(1+x))) = one := by
    rw [negLabel, C.multiplicative, C.multiplicative, hy]
    decide
  have hu : C.label (-(x*(1+x))) = one := by
    rw [negLabel, C.multiplicative, hx, hy]
    decide
  have hsum : C.label (x*x*x + -((1+x)*(1+x)*(1+x))) = one := by
    apply identity_closed
    have hh := C.additive (x*x*x) (-((1+x)*(1+x)*(1+x)))
    rwa [hcube, hycube] at hh
  have hfinal : C.label ((x*x*x + -((1+x)*(1+x)*(1+x))) + -(x*(1+x))) = one := by
    apply identity_closed
    have hh := C.additive (x*x*x + -((1+x)*(1+x)*(1+x))) (-(x*(1+x)))
    rwa [hsum, hu] at hh
  rw [polynomial_identity, negLabel, C.multiplicative] at hfinal
  exact negative_square_ne_identity (C.label (1+x+x)) hfinal

theorem no_quotient {K : Type} [CommRing K] : ¬ Nonempty (QuotientColor K) := by
  rintro ⟨C⟩
  exact no_quotient_color C

#print axioms group_axioms
#print axioms addition_identity
#print axioms addition_nonempty
#print axioms addition_comm
#print axioms addition_assoc
#print axioms inverse_unique
#print axioms reversible
#print axioms distributive
#print axioms monogene
#print axioms required_witness
#print axioms polynomial_identity
#print axioms no_quotient
end Monogene103
