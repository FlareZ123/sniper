import Std
set_option autoImplicit false

namespace MonicBlowup57
open Lean.Grind
variable {R : Type} [CommRing R]

-- Coefficients in increasing order; synthetic quotient with trailing zeros.
def ev : List R → R → R
  | [], _ => 0
  | c :: cs, u => c + u * ev cs u

def syn : List R → R → List R
  | [], _ => []
  | _ :: cs, x => ev cs x :: syn cs x

def res (f : List R) : List R → List R
  | [] => f
  | x :: xs => res (syn f x) xs

def DD (f : List R) (xs : List R) (z : R) : R := ev (res f xs) z

theorem synthetic_eval (f : List R) (x z : R) :
    ev f z - ev f x = (z-x) * ev (syn f x) z := by
  induction f with
  | nil => simp [ev,syn]; grind
  | cons c cs ih =>
    simp only [ev,syn]
    grind

theorem synthetic_eval_symmetric (f : List R) (x z : R) :
    ev (syn f x) z = ev (syn f z) x := by
  induction f with
  | nil => rfl
  | cons c cs ih =>
    simp only [ev,syn]
    have h := synthetic_eval cs x z
    grind

theorem synthetic_commutes (f : List R) (x z : R) :
    syn (syn f x) z = syn (syn f z) x := by
  induction f with
  | nil => rfl
  | cons c cs ih =>
    simp only [syn]
    rw [synthetic_eval_symmetric cs x z, ih]

theorem residual_append (f xs ys : List R) :
    res f (xs ++ ys) = res (res f xs) ys := by
  induction xs generalizing f with
  | nil => rfl
  | cons x xs ih => simp only [List.cons_append,res]; exact ih _

theorem residual_swap (f pre suf : List R) (x z : R) :
    res f (pre ++ x :: z :: suf) = res f (pre ++ z :: x :: suf) := by
  simp only [residual_append,res]
  rw [synthetic_commutes]

theorem divided_difference (f pre : List R) (x z : R) :
    DD f pre z - DD f pre x = (z-x) * DD f (pre ++ [x]) z := by
  unfold DD
  rw [residual_append]
  exact synthetic_eval (res f pre) x z

theorem translated_difference (f pre : List R) (x a : R)
    (hx : DD f pre x = 0) :
    DD f pre (x+a) = a * DD f (pre ++ [x]) (x+a) := by
  have h := divided_difference f pre x (x+a)
  grind

/-- All prefix Newton conditions, invariant under an adjacent swap. -/
def Newton (f : List R) : List R → Prop
  | [] => True
  | x :: xs => ev f x = 0 ∧ Newton (syn f x) xs

theorem newton_two_swap (f : List R) (x z : R) (xs : List R) :
    Newton f (x :: z :: xs) ↔ Newton f (z :: x :: xs) := by
  simp only [Newton]
  have h := synthetic_eval f x z
  have hs := synthetic_eval_symmetric f x z
  have hc := synthetic_commutes f x z
  constructor
  · intro hn
    refine ⟨?_,?_,?_⟩
    · grind
    · rw [← hs]; exact hn.2.1
    · rw [← hc]; exact hn.2.2
  · intro hn
    refine ⟨?_,?_,?_⟩
    · grind
    · rw [hs]; exact hn.2.1
    · rw [hc]; exact hn.2.2

theorem newton_append (f pre suf : List R) :
    Newton f (pre ++ suf) ↔ Newton f pre ∧ Newton (res f pre) suf := by
  induction pre generalizing f with
  | nil => simp [Newton,res]
  | cons x xs ih =>
    simp only [List.cons_append,Newton,res]
    rw [ih]
    constructor <;> intro h
    · exact ⟨⟨h.1,h.2.1⟩,h.2.2⟩
    · exact ⟨h.1.1,h.1.2,h.2⟩

theorem newton_adjacent_swap (f pre suf : List R) (x z : R) :
    Newton f (pre ++ x :: z :: suf) ↔ Newton f (pre ++ z :: x :: suf) := by
  rw [newton_append,newton_append,newton_two_swap]

theorem newton_last (f pre : List R) (z : R) :
    Newton f (pre ++ [z]) ↔ Newton f pre ∧ DD f pre z=0 := by
  rw [newton_append]
  simp [Newton,DD]

theorem newton_translated (f pre : List R) (x a : R)
    (h : Newton f (pre ++ [x])) :
    Newton f (pre ++ [x+a]) ↔ a * DD f (pre ++ [x]) (x+a)=0 := by
  rw [newton_last] at h ⊢
  rw [translated_difference f pre x a h.2]
  simp [h.1]

end MonicBlowup57

#print axioms MonicBlowup57.synthetic_eval
#print axioms MonicBlowup57.synthetic_eval_symmetric
#print axioms MonicBlowup57.synthetic_commutes
#print axioms MonicBlowup57.residual_append
#print axioms MonicBlowup57.residual_swap
#print axioms MonicBlowup57.divided_difference
#print axioms MonicBlowup57.translated_difference
#print axioms MonicBlowup57.newton_two_swap
#print axioms MonicBlowup57.newton_append
#print axioms MonicBlowup57.newton_adjacent_swap
#print axioms MonicBlowup57.newton_last
#print axioms MonicBlowup57.newton_translated
