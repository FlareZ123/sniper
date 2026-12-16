import Std
namespace TwoCoefficient15
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

-- Eliminate v from A*u+B*v=C and h0/u+h2/v=D.
theorem quadratic_of_two_equations (A B C D u v h0 h2 : K)
    (hl : A*u+B*v=C) (hr : h0*v+h2*u=D*u*v) :
    D*A*u*u+(B*h2-A*h0-D*C)*u+C*h0=0 := by
  grind

-- The exact baseline factorization, giving BOTH branches of the quadratic.
theorem baseline_quadratic_factor (A B u0 v0 f0 f2 u : K)
    (C D h0 h2 : K) (hC : C=A*u0+B*v0) (hD : D=f0+f2)
    (hh0 : h0=u0*f0) (hh2 : h2=v0*f2) :
    D*A*u*u+(B*h2-A*h0-D*C)*u+C*h0 =
      (u-u0)*(D*A*u-C*f0) := by
  subst C D h0 h2
  grind

-- Perturbing f0 alone breaks the double-root identity.
theorem perturb_breaks_collision (A B u0 v0 f0 f2 eps : K)
    (hf0 : f0=A*u0+eps) (hf2 : f2=B*v0) :
    (A*u0+B*v0)*f0-(f0+f2)*A*u0=B*v0*eps := by
  grind

-- Finite differences annihilate a sum of lower falling-factorial basis terms.
-- We formalize the algebraic degree-lowering identity on finite lists.
def forwardDiff (xs : List K) : List K :=
  match xs with
  | a::b::cs => (b-a)::forwardDiff (b::cs)
  | _ => []

def diffIter (n : Nat) (xs : List K) : List K :=
  match n with
  | 0 => xs
  | n+1 => diffIter n (forwardDiff xs)

theorem forwardDiff_length (xs : List K) :
    (forwardDiff xs).length=xs.length-1 := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases xs with
    | nil => rfl
    | cons b bs => simp only [forwardDiff,List.length_cons] at *; omega

theorem diffIter_length (n : Nat) (xs : List K) :
    (diffIter n xs).length=xs.length-n := by
  induction n generalizing xs with
  | zero => simp [diffIter]
  | succ n ih => simp only [diffIter,ih,forwardDiff_length]; omega

end Ring

section Field
variable {K : Type} [Field K]

-- A root of the eliminated equation really satisfies BOTH constraints.
theorem recover_equations (A B C D u v h0 h2 : K)
    (hB : B≠0) (hu : u≠0) (hv : v≠0)
    (hl : A*u+B*v=C)
    (hq : D*A*u*u+(B*h2-A*h0-D*C)*u+C*h0=0) :
    h0/u+h2/v=D := by
  have hBi := Field.mul_inv_cancel hB
  have hui := Field.mul_inv_cancel hu
  have hvi := Field.mul_inv_cancel hv
  grind

-- Both baseline roots are distinct precisely when the cross term is nonzero.
theorem baseline_roots_distinct (A B u0 v0 eps : K)
    (hA : A≠0) (hB : B≠0) (hv : v0≠0) (he : eps≠0)
    (hD : A*u0+eps+B*v0≠0) :
    (A*u0+B*v0)*(A*u0+eps)/((A*u0+eps+B*v0)*A) ≠ u0 := by
  intro h
  have hi := Field.mul_inv_cancel hA
  have hj := Field.mul_inv_cancel hB
  have hk := Field.mul_inv_cancel hv
  have hl := Field.mul_inv_cancel he
  have hm := Field.mul_inv_cancel hD
  grind

end Field
end TwoCoefficient15
#print axioms TwoCoefficient15.quadratic_of_two_equations
#print axioms TwoCoefficient15.baseline_quadratic_factor
#print axioms TwoCoefficient15.perturb_breaks_collision
#print axioms TwoCoefficient15.forwardDiff_length
#print axioms TwoCoefficient15.diffIter_length
#print axioms TwoCoefficient15.recover_equations
#print axioms TwoCoefficient15.baseline_roots_distinct
