import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind

namespace AdjointPowers24

variable {K : Type} [Field K]

/-- Coefficient form of (F(z)-F(0)D(z))/z, where D(0)=1. -/
def step (d f : Nat → K) (n : Nat) : K :=
  f (n+1) - f 0 * d (n+1)

/-- Rebuild F = c D + z G. -/
def prepend (d : Nat → K) (c : K) (g : Nat → K) : Nat → K
  | 0 => c * d 0
  | n+1 => c * d (n+1) + g n

/-- Finite product of D by a polynomial with fewer than k coefficients.
    Horner form, with coefficient c 0 as the constant term. -/
def polyProduct (d c : Nat → K) : Nat → Nat → K
  | 0 => fun _ => 0
  | k+1 => prepend d (c 0) (polyProduct d (fun j => c (j+1)) k)

/-- k iterations of the adjoint coefficient action. -/
def iter (d f : Nat → K) : Nat → Nat → K
  | 0 => f
  | k+1 => iter d (step d f) k

theorem prepend_step (d f : Nat → K) (hd : d 0 = 1) :
    prepend d (f 0) (step d f) = f := by
  funext n
  cases n with
  | zero => simp [prepend, hd, Semiring.mul_one]
  | succ n => simp only [prepend, step]; grind

theorem step_prepend (d g : Nat → K) (c : K) (hd : d 0 = 1) :
    step d (prepend d c g) = g := by
  funext n
  simp only [step, prepend, hd, Semiring.mul_one]
  grind

theorem step_product (d c : Nat → K) (hd : d 0 = 1) (k : Nat) :
    step d (polyProduct d c (k+1)) = polyProduct d (fun j => c (j+1)) k := by
  simp only [polyProduct]
  exact step_prepend d _ _ hd

theorem product_killed (d c : Nat → K) (hd : d 0 = 1) (k : Nat) :
    iter d (polyProduct d c k) k = (fun _ => 0) := by
  induction k generalizing c with
  | zero => rfl
  | succ k ih =>
    simp only [iter, step_product d c hd k]
    exact ih _

/-- Exact generalized zero kernel: annihilated after k iterations iff
    the transform is D times a polynomial of degree less than k.
    This is coefficient-level and does not assume any analytic growth
    or existence of zeros of D. -/
theorem killed_iff_polynomial (d f : Nat → K) (hd : d 0 = 1) (k : Nat) :
    iter d f k = (fun _ => 0) ↔ ∃ c : Nat → K, f = polyProduct d c k := by
  constructor
  · intro h
    induction k generalizing f with
    | zero => exact ⟨fun _ => 0, h⟩
    | succ k ih =>
      have h' : iter d (step d f) k = (fun _ => 0) := h
      obtain ⟨c, hc⟩ := ih (step d f) h'
      let c' : Nat → K := fun j => match j with
        | 0 => f 0
        | j+1 => c j
      refine ⟨c', ?_⟩
      change f = prepend d (f 0) (polyProduct d c k)
      rw [← hc]
      exact (prepend_step d f hd).symm
  · rintro ⟨c, rfl⟩
    exact product_killed d c hd k

/-- If all allowed polynomial transforms have at most m terms, all
    generalized zero kernels stabilize after m iterations. -/
theorem stabilized_kernel (d f : Nat → K) (hd : d 0 = 1) (n m : Nat)
    (hbound : ∀ c : Nat → K, f = polyProduct d c n →
      ∃ c' : Nat → K, f = polyProduct d c' m)
    (hn : iter d f n = (fun _ => 0)) : iter d f m = (fun _ => 0) := by
  obtain ⟨c, hc⟩ := (killed_iff_polynomial d f hd n).mp hn
  exact (killed_iff_polynomial d f hd m).mpr (hbound c hc)

#print axioms prepend_step
#print axioms step_prepend
#print axioms step_product
#print axioms product_killed
#print axioms killed_iff_polynomial
#print axioms stabilized_kernel

end AdjointPowers24
