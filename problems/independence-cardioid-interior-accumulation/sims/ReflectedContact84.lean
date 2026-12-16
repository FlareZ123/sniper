import Std
set_option warningAsError true

namespace ReflectedContact84
open Lean.Grind

section Algebra
variable {F : Type} [Field F]

def R (x : F) : F := 1-x
def g (t x : F) : F := 1+t/x

theorem R_invol (x : F) : R (R x) = x := by
  simp only [R]
  grind

theorem reversal (t x : F) (hx : x ≠ 1) : R (g t (R x)) = t/(x-1) := by
  simp only [R, g]
  grind

theorem reversible_algebra (t x : F) (ht : t ≠ 0) (hx : x ≠ 0) :
    g t (R (g t x)) = R x := by
  simp only [R, g]
  grind

theorem triple_product (lam a b w : F) (ha : a ≠ 0) (hb : b ≠ 0)
    (h : w = 1+lam/(a*b)) : a*b*(1-w) = -lam := by
  grind

theorem complement_child (lam a b w : F) (hb : b ≠ 0) (hw : w ≠ 1)
    (h : a*b*(1-w) = -lam) : g (lam/b) (R w) = R a := by
  simp only [g, R]
  grind

theorem complement_sibling (lam a b w : F) (ha : a ≠ 0) (hw : w ≠ 1)
    (h : a*b*(1-w) = -lam) : g (lam/a) (R w) = R b := by
  simp only [g, R]
  grind
end Algebra

section Abstract
variable {X : Type}

/-- The reflected complement is forward invariant under a map whose
    inverse is its reflection conjugate. No topology is used. -/
theorem reflected_exclusion (P : X → Prop) (r f : X → X)
    (hpres : ∀ x, P x → P (f x))
    (hrev : ∀ x, f (r (f x)) = r x) (x : X) (hx : ¬ P (r x)) :
    ¬ P (r (f x)) := by
  intro h
  have h' := hpres _ h
  rw [hrev] at h'
  exact hx h'

/-- Two-letter reversal is the prototype of reversal of any word. -/
theorem reverse_two (r f g : X → X)
    (hf : ∀ x, f (r (f x)) = r x)
    (hg : ∀ x, g (r (g x)) = r x) (x : X) :
    g (f (r (f (g x)))) = r x := by
  rw [hf, hg]

end Abstract

#print axioms R_invol
#print axioms reversal
#print axioms reversible_algebra
#print axioms triple_product
#print axioms complement_child
#print axioms complement_sibling
#print axioms reflected_exclusion
#print axioms reverse_two
end ReflectedContact84
