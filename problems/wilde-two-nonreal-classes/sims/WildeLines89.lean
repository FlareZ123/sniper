import Std

set_option warningAsError true

namespace WildeLines89

-- F_16 = F_2[T]/(T^4+T+1), coefficients in binary encoding.
def xt (a : Nat) : Nat :=
  let b := a * 2
  if b < 16 then b else b ^^^ 19

def mul (a b : Nat) : Nat :=
  (if b % 2 == 1 then a else 0) ^^^
  (if (b / 2) % 2 == 1 then xt a else 0) ^^^
  (if (b / 4) % 2 == 1 then xt (xt a) else 0) ^^^
  (if (b / 8) % 2 == 1 then xt (xt (xt a)) else 0)

def sq (a : Nat) : Nat := mul a a

def frob : Nat -> Nat -> Nat
  | 0, a => a
  | k+1, a => sq (frob k a)

theorem f16_obstruction :
    frob 0 8 = 8 ∧ frob 1 8 = 12 ∧ frob 2 8 = 15 ∧ frob 3 8 = 10 ∧
    (8 ^^^ 1) = 9 := by decide

theorem f16_not_translate (j : Fin 4) : frob j.val 8 ≠ (8 ^^^ 1) := by
  have h : ∀ j : Fin 4, frob j.val 8 ≠ (8 ^^^ 1) := by decide
  exact h j

-- F_4 = F_2[w]/(w^2+w+1), again binary encoded.
def sq4 (a : Nat) : Nat := if a < 2 then a else a ^^^ 1

theorem f4_principal_units : ∀ w : Fin 4,
    ((w.val ^^^ sq4 w.val) = 0 ↔ w.val < 2) ∧
    ((w.val ^^^ sq4 w.val) = 1 ↔ 2 ≤ w.val) := by decide

-- Literal 2x2 matrices over F_3, represented by four residues.
abbrev Mat := Nat × Nat × Nat × Nat

def mm (x y : Mat) : Mat :=
  ((x.1*y.1+x.2.1*y.2.2.1)%3,
   (x.1*y.2.1+x.2.1*y.2.2.2)%3,
   (x.2.2.1*y.1+x.2.2.2*y.2.2.1)%3,
   (x.2.2.1*y.2.1+x.2.2.2*y.2.2.2)%3)

def one : Mat := (1,0,0,1)
def negOne : Mat := (2,0,0,2)
def i : Mat := (0,1,2,0)
def j : Mat := (1,1,1,2)
def A : Mat := (0,1,1,2)
def Ai : Mat := (1,1,1,0)
def tr (m : Mat) : Nat := (m.1+m.2.2.2)%3

def mp : Nat -> Mat -> Mat
  | 0, _ => one
  | k+1, x => mm x (mp k x)

theorem quaternion_relations : mm i i = negOne ∧ mm j j = negOne ∧
    mm i j = mm negOne (mm j i) := by decide

theorem order_eight_nonreal : mp 4 A = negOne ∧ mp 8 A = one ∧
    mm A Ai = one ∧ mm Ai A = one ∧ tr A ≠ tr Ai := by decide

#print axioms f16_obstruction
#print axioms f16_not_translate
#print axioms f4_principal_units
#print axioms quaternion_relations
#print axioms order_eight_nonreal
end WildeLines89
