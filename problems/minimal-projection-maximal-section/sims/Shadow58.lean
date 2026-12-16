import Std
open Lean.Grind

namespace Shadow58
section
variable {F : Type} [Field F] [IsCharP F 2]

theorem cube_four (x y z : F) :
    x^3 + y^3 + z^3 + (x+y+z)^3 = (x+y)*(x+z)*(y+z) := by
  grind

theorem cube_translate (x a : F) :
    (x+a)^3 = x^3+a*x^2+a^2*x+a^3 := by
  grind

theorem sq_add (x y : F) : (x+y)^2=x^2+y^2 := by grind

theorem char_two_eq (x y : F) : x+y=0 ↔ x=y := by grind

theorem four_no_zero (x y z w : F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hs : x+y+z+w=0) : x^3+y^3+z^3+w^3≠0 := by
  have hw : w=x+y+z := by grind
  rw [hw, cube_four]
  intro h
  rcases Field.of_mul_eq_zero h with h | h
  · rcases Field.of_mul_eq_zero h with h | h
    · exact hxy ((char_two_eq x y).mp h)
    · exact hxz ((char_two_eq x z).mp h)
  · exact hyz ((char_two_eq y z).mp h)

def sel (b : Bool) (x : F) : F := if b then x else 0

/-- The selected sum of any four distinct columns (1,x,x^3) vanishes
    only when all Boolean coefficients are false. -/
theorem four_column_independent (x y z w : F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (a b c d : Bool)
    (h0 : sel a (1:F)+sel b 1+sel c 1+sel d 1=0)
    (h1 : sel a x+sel b y+sel c z+sel d w=0)
    (h3 : sel a (x^3)+sel b (y^3)+sel c (z^3)+sel d (w^3)=0) :
    a=false ∧ b=false ∧ c=false ∧ d=false := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [sel] at h0 h1 h3 ⊢ <;>
    try grind
end
end Shadow58
#print axioms Shadow58.cube_four
#print axioms Shadow58.cube_translate
#print axioms Shadow58.sq_add
#print axioms Shadow58.char_two_eq
#print axioms Shadow58.four_no_zero
#print axioms Shadow58.four_column_independent
