import Lean

namespace VariableGateAgent57
open Lean.Grind

variable {F I : Type} [CommRing F]
abbrev Vec (F I : Type) := I → F

def vs (a b : Vec F I) : Vec F I := fun i => a i - b i
def sm (a : F) (v : Vec F I) : Vec F I := fun i => a * v i

def D (e : Vec F I → F) (h : Vec F I) (C : Vec F I → Vec F I) (y : Vec F I) : Vec F I :=
  vs (C y) (sm (e y) (C h))

theorem scalar_D (e : Vec F I → F) (h : Vec F I)
    (C : Vec F I → Vec F I) (y : Vec F I)
    (el : ∀ a b t, e (vs a (sm t b)) = e a - t * e b)
    (eh : e (C h) = 0) : e (D e h C y) = e (C y) := by
  rw [D, el, eh]
  grind

theorem expansion (e : Vec F I → F) (h : Vec F I)
    (C B : Vec F I → Vec F I) (y : Vec F I) (i : I)
    (el : ∀ a b t, e (vs a (sm t b)) = e a - t * e b)
    (cl : ∀ a b t j, C (vs a (sm t b)) j = C a j - t * C b j)
    (eh : e (B h) = 0) :
    D e h C (D e h B y) i = C (B y) i - e y * C (B h) i - e (B y) * C h i := by
  have es := scalar_D e h B y el eh
  unfold D at es ⊢
  change C (vs (B y) (sm (e y) (B h))) i - e (vs (B y) (sm (e y) (B h))) * C h i = _
  rw [es, cl]

theorem anticommutator (e : Vec F I → F) (h : Vec F I)
    (C B : Vec F I → Vec F I) (y : Vec F I) (i : I)
    (el : ∀ a b t, e (vs a (sm t b)) = e a - t * e b)
    (cl : ∀ a b t j, C (vs a (sm t b)) j = C a j - t * C b j)
    (bl : ∀ a b t j, B (vs a (sm t b)) j = B a j - t * B b j)
    (ehC : e (C h) = 0) (ehB : e (B h) = 0)
    (anti : ∀ x j, C (B x) j + B (C x) j = 0) :
    D e h C (D e h B y) i + D e h B (D e h C y) i =
      - e (B y) * C h i - e (C y) * B h i := by
  rw [expansion e h C B y i el cl ehB, expansion e h B C y i el bl ehC]
  have a := anti y i
  have b := anti h i
  grind

theorem square (e : Vec F I → F) (h : Vec F I)
    (C : Vec F I → Vec F I) (y : Vec F I) (i : I)
    (el : ∀ a b t, e (vs a (sm t b)) = e a - t * e b)
    (cl : ∀ a b t j, C (vs a (sm t b)) j = C a j - t * C b j)
    (ehC : e (C h) = 0) (sq : ∀ x j, C (C x) j = 0) :
    D e h C (D e h C y) i = - e (C y) * C h i := by
  rw [expansion e h C C y i el cl ehC, sq y i, sq h i]
  grind

#print axioms scalar_D
#print axioms expansion
#print axioms anticommutator
#print axioms square
end VariableGateAgent57
