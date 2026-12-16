import Std
open Lean.Grind

/- Independent list-based encoding: 0 is additive zero, 1,...,6
   are 1,g,...,g^5. Exact quotient lifting is used without division. -/
namespace MonogeneReview24
abbrev H := Fin 7

def mul (a b : H) : H :=
  if a = 0 || b = 0 then 0 else ⟨(a.val + b.val - 2) % 6 + 1, by omega⟩
def inv (a : H) : H :=
  if a = 0 then 0 else ⟨(7 - a.val) % 6 + 1, by omega⟩
def neg (a : H) : H := mul 4 a

def normalized (b : H) : List H :=
  match b.val with
  | 0 => [1]
  | 1 => [1]
  | 2 => [1,2]
  | 3 => [1,2,3]
  | 4 => [0,1,2,3,4,5,6]
  | 5 => [1,5,6]
  | _ => [1,6]

def add (a b : H) : List H :=
  if a = 0 then [b] else if b = 0 then [a]
  else (normalized (mul (inv a) b)).map (mul a)
def mem (a b c : H) : Prop := c ∈ add a b
instance (a b c : H) : Decidable (mem a b c) := inferInstanceAs (Decidable (c ∈ add a b))

theorem group_axioms :
  (0 : H) ≠ 1 ∧
  (∀ a, mul a 1 = a ∧ mul a 0 = 0) ∧
  (∀ a b, mul a b = mul b a) ∧
  (∀ a b c, mul (mul a b) c = mul a (mul b c)) ∧
  (∀ a, a ≠ 0 → mul a (inv a) = 1 ∧ inv a ≠ 0) ∧
  (∀ a b, a ≠ 0 → b ≠ 0 → mul a b ≠ 0) := by decide

theorem identity : ∀ a c, (mem a 0 c ↔ c = a) ∧ (mem 0 a c ↔ c = a) := by decide

theorem nonempty_sum : ∀ a b, ∃ c, mem a b c := by decide

theorem comm : ∀ a b c, mem a b c ↔ mem b a c := by decide

theorem assoc : ∀ a b c d,
    (∃ x, mem a b x ∧ mem x c d) ↔ (∃ y, mem b c y ∧ mem a y d) := by decide

theorem inverse_unique : ∀ a b, mem a b 0 ↔ b = neg a := by decide

theorem reversible : ∀ a b c, mem a b c ↔ mem c (neg a) b := by decide

theorem distrib : ∀ a b c d,
    mem (mul a b) (mul a c) d ↔ ∃ x, mem b c x ∧ d = mul a x := by decide

theorem monogene : ∀ a, a ≠ 0 → ∀ c, mem a (neg a) c := by decide

theorem identity_fiber : ∀ c, mem 1 1 c → c = 1 := by decide

theorem witness : mem 1 3 2 := by decide

/- General parity obstruction. We do not assume any other addition row.
   This is strictly weaker data than an exact quotient representation. -/
def EvenLabel (a : H) : Prop := a = 1 ∨ a = 3 ∨ a = 5
instance (a : H) : Decidable (EvenLabel a) := inferInstanceAs (Decidable (a = 1 ∨ a = 3 ∨ a = 5))
def OddLabel (a : H) : Prop := a = 2 ∨ a = 4 ∨ a = 6
instance (a : H) : Decidable (OddLabel a) := inferInstanceAs (Decidable (a = 2 ∨ a = 4 ∨ a = 6))

theorem label_cases : ∀ a, a = 0 ∨ EvenLabel a ∨ OddLabel a := by decide

theorem even_cube : ∀ a, EvenLabel a → mul (mul a a) a = 1 := by decide

theorem odd_neg_cube : ∀ a, OddLabel a → mul 4 (mul (mul a a) a) = 1 := by decide

theorem forbidden_square : ∀ a b, EvenLabel a → mul 4 (mul a (mul b b)) ≠ 1 := by decide

theorem odd_not_even : ∀ a, OddLabel a → ¬ EvenLabel a := by decide

theorem mul_identity : ∀ a, mul 1 a = a := by decide

structure ClosedFiberColor (K : Type u) [CommRing K] where
  lab : K → H
  zero : lab 0 = 0
  one : lab 1 = 1
  minus_one : lab (-1) = 4
  prod : ∀ a b, lab (a*b) = mul (lab a) (lab b)
  plus_identity : ∀ a b, lab a = 1 → lab b = 1 → lab (a+b) = 1

namespace ClosedFiberColor
variable {K : Type u} [CommRing K] (C : ClosedFiberColor K)

theorem neg_lab (a : K) : C.lab (-a) = mul 4 (C.lab a) := by
  rw [Ring.neg_eq_neg_one_mul, C.prod, C.minus_one]

theorem cube_lab (a : K) : C.lab (a*a*a) = mul (mul (C.lab a) (C.lab a)) (C.lab a) := by
  rw [C.prod, C.prod]

/- In any characteristic, no pair of even-labelled elements can sum to an odd label or zero. -/
theorem even_sum (u v : K) (hu : EvenLabel (C.lab u)) (hv : EvenLabel (C.lab v)) :
    EvenLabel (C.lab (u+v)) := by
  have hu3 : C.lab (u*u*u) = 1 := by rw [C.cube_lab]; exact even_cube _ hu
  have hv3 : C.lab (v*v*v) = 1 := by rw [C.cube_lab]; exact even_cube _ hv
  rcases label_cases (C.lab (u+v)) with hzero | heven | hodd
  · have hnot : mul (mul (C.lab (u+v)) (C.lab (u+v))) (C.lab (u+v)) = 0 := by rw [hzero]; decide
    -- A zero label need not imply that the element is zero in this abstract data.
    -- The cubic factorization forces the sum to have nonzero label.
    have hsum : C.lab (u*u*u + v*v*v) = 1 := C.plus_identity _ _ hu3 hv3
    have hfactor : u*u*u+v*v*v = (u+v)*(u*u-u*v+v*v) := by grind
    rw [hfactor, C.prod, hzero] at hsum
    have habs : ∀ a : H, mul 0 a = 0 := by decide
    rw [habs] at hsum
    exact False.elim ((by decide : (0 : H) ≠ 1) hsum)
  · exact heven
  · have hc3 : C.lab (-((u+v)*(u+v)*(u+v))) = 1 := by
      rw [C.neg_lab, C.cube_lab]
      exact odd_neg_cube _ hodd
    have htwo : C.lab (1+1 : K) = 1 := C.plus_identity _ _ C.one C.one
    have hthree : C.lab ((1+1)+1 : K) = 1 := C.plus_identity _ _ htwo C.one
    have hsum : C.lab ((u*u*u+v*v*v) + -((u+v)*(u+v)*(u+v))) = 1 :=
      C.plus_identity _ _ (C.plus_identity _ _ hu3 hv3) hc3
    have hfactor : (u*u*u+v*v*v) + -((u+v)*(u+v)*(u+v)) =
        ((1+1)+1 : K) * -(u*v*(u+v)) := by grind
    rw [hfactor, C.prod, hthree, mul_identity] at hsum
    have hbad : C.lab ((v*v*v + -((u+v)*(u+v)*(u+v))) + -(u*v*(u+v))) = 1 :=
      C.plus_identity _ _ (C.plus_identity _ _ hv3 hc3) hsum
    have hid : (v*v*v + -((u+v)*(u+v)*(u+v))) + -(u*v*(u+v)) =
        -(u*((u+v+v)*(u+v+v))) := by grind
    rw [hid, C.neg_lab, C.prod, C.prod] at hbad
    exact False.elim (forbidden_square _ _ hu hbad)
end ClosedFiberColor

/- Full exact sum of coset representatives, without assuming the normalized
   witness, a fixed negative label, or any inverse operation. Every F/G
   hyperfield isomorphism induces such a map. -/
structure ExactQuotient (K : Type u) [CommRing K] where
  lab : K → H
  zero : lab 0 = 0
  one : lab 1 = 1
  prod : ∀ a b, lab (a*b) = mul (lab a) (lab b)
  exact_sum : ∀ a b c, mem a b c ↔ ∃ x y : K, lab x = a ∧ lab y = b ∧ lab (x+y) = c

theorem no_exact_quotient {K : Type u} [CommRing K] (Q : ExactQuotient K) : False := by
  have add_mem (a b : K) : mem (Q.lab a) (Q.lab b) (Q.lab (a+b)) :=
    (Q.exact_sum _ _ _).mpr ⟨a,b,rfl,rfl,rfl⟩
  have hn : Q.lab (-1) = 4 := by
    have hh := add_mem 1 (-1)
    have hz : (1 : K) + -1 = 0 := by grind
    rw [hz, Q.zero, Q.one] at hh
    have h := (inverse_unique _ _).mp hh
    exact h
  let C : ClosedFiberColor K := ⟨Q.lab, Q.zero, Q.one, hn, Q.prod, by
    intro a b ha hb
    have hh := add_mem a b
    rw [ha,hb] at hh
    exact identity_fiber _ hh⟩
  obtain ⟨u,v,hu,hv,hs⟩ := (Q.exact_sum 1 3 2).mp witness
  have hue : EvenLabel (C.lab u) := by change EvenLabel (Q.lab u); rw [hu]; decide
  have hve : EvenLabel (C.lab v) := by change EvenLabel (Q.lab v); rw [hv]; decide
  have he := C.even_sum u v hue hve
  change EvenLabel (Q.lab (u+v)) at he
  rw [hs] at he
  exact (by decide : ¬ EvenLabel (2 : H)) he

theorem no_quotient {K : Type u} [CommRing K] : ¬ Nonempty (ExactQuotient K) := by
  rintro ⟨Q⟩
  exact no_exact_quotient Q

#print axioms group_axioms
#print axioms identity
#print axioms nonempty_sum
#print axioms comm
#print axioms assoc
#print axioms inverse_unique
#print axioms reversible
#print axioms distrib
#print axioms monogene
#print axioms identity_fiber
#print axioms witness
#print axioms ClosedFiberColor.even_sum
#print axioms no_exact_quotient
#print axioms no_quotient
end MonogeneReview24
