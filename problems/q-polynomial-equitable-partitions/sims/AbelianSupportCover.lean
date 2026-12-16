import Std
set_option warningAsError true

namespace AbelianSupportCover

variable {X R : Type} [Mul R] [One R]

def pointwise (f g : X → R) : X → R := fun x => f x * g x

def monomial : List (X → R) → X → R
  | [] => fun _ => 1
  | f :: fs => pointwise (monomial fs) f

theorem monomials_mem_of_generator_stability
    (V : List (X → R)) (F : (X → R) → Prop)
    (hone : F (fun _ => (1 : R)))
    (hmul : ∀ f, F f → ∀ v, v ∈ V → F (pointwise f v)) :
    ∀ fs : List (X → R), (∀ v, v ∈ fs → v ∈ V) → F (monomial fs) := by
  intro fs
  induction fs with
  | nil =>
      intro _
      simpa [monomial] using hone
  | cons f fs ih =>
      intro hmem
      have htail : ∀ v, v ∈ fs → v ∈ V := by
        intro v hv
        exact hmem v (by simp [hv])
      have hrest : F (monomial fs) := ih htail
      have hfirst : f ∈ V := hmem f (by simp)
      have hnext := hmul (monomial fs) hrest f hfirst
      simpa [monomial, pointwise] using hnext

/-- If a monomial in the generators is outside F, then some single
    multiplication by a generator leaves F. -/
theorem one_step_escape
    (V : List (X → R)) (F : (X → R) → Prop)
    (hone : F (fun _ => (1 : R)))
    (hnot : ∃ fs : List (X → R),
      (∀ v, v ∈ fs → v ∈ V) ∧ ¬ F (monomial fs)) :
    ∃ f, F f ∧ ∃ v, v ∈ V ∧ ¬ F (pointwise f v) := by
  apply Classical.byContradiction
  intro h
  have hstable : ∀ f, F f → ∀ v, v ∈ V → F (pointwise f v) := by
    intro f hf v hv
    apply Classical.byContradiction
    intro hbad
    exact h ⟨f, hf, v, hv, hbad⟩
  obtain ⟨fs, hmem, hnotfs⟩ := hnot
  have hmemF := monomials_mem_of_generator_stability V F hone hstable fs hmem
  exact hnotfs hmemF

end AbelianSupportCover

namespace AbelianSupportCover

variable {R : Type} [Mul R]

/-- Coordinatewise multiplication by a vector with two nonzero coordinates
    is injective whenever multiplication by each coordinate is cancellative. -/
theorem pairwise_nonzero_diagonal_injective
    (v : Fin 2 → R)
    (hcancel : ∀ i (a b : R), a * v i = b * v i → a = b) :
    Function.Injective (fun u : Fin 2 → R => fun i => u i * v i) := by
  intro u w h
  funext i
  exact hcancel i (u i) (w i) (by simpa using congrFun h i)

end AbelianSupportCover

#print axioms AbelianSupportCover.monomials_mem_of_generator_stability
#print axioms AbelianSupportCover.one_step_escape
#print axioms AbelianSupportCover.pairwise_nonzero_diagonal_injective
