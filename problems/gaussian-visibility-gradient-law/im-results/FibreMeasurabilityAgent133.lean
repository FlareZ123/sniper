import Lean

/-!
A Lean-core certificate for the countable-operation part of the Gaussian
visibility measurability argument. Mathlib is deliberately not imported:
the pinned Lean distribution is Lean-core-only. Concrete real/topological
measurability obligations are isolated in the companion note.
-/

universe u

/-- Minimal sigma-algebra interface needed for countable approximants. -/
structure SigmaAlgebraLike (alpha : Type u) where
  Measurable : (alpha -> Prop) -> Prop
  congr : forall {s t : alpha -> Prop}, (forall x, s x <-> t x) -> Measurable s -> Measurable t
  compl : forall s : alpha -> Prop, Measurable s -> Measurable (fun x => Not (s x))
  iUnion : forall f : Nat -> alpha -> Prop,
    (forall n, Measurable (f n)) -> Measurable (fun x => exists n, f n x)

namespace SigmaAlgebraLike

variable {alpha : Type u} (S : SigmaAlgebraLike alpha)

/-- Countable intersections follow from complements and countable unions. -/
theorem measurable_forall (P : Nat -> alpha -> Prop)
    (hP : forall n, S.Measurable (P n)) :
    S.Measurable (fun x => forall n, P n x) := by
  have hbad : S.Measurable (fun x => exists n, Not (P n x)) :=
    S.iUnion (fun n x => Not (P n x)) (fun n => S.compl (P n) (hP n))
  have hnotbad : S.Measurable (fun x => Not (exists n, Not (P n x))) :=
    S.compl (fun x => exists n, Not (P n x)) hbad
  exact S.congr (fun x => by simp) hnotbad

/-- A countable existential family is measurable. -/
theorem measurable_exists (P : Nat -> alpha -> Prop)
    (hP : forall n, S.Measurable (P n)) :
    S.Measurable (fun x => exists n, P n x) :=
  S.iUnion P hP

/--
The rational-infimum-zero pattern is forall tolerance, exists rational-index.
The rational index has already been enumerated by Nat.
-/
theorem measurable_zero_approximation (A : Nat -> Nat -> alpha -> Prop)
    (hA : forall tolerance rationalIndex, S.Measurable (A tolerance rationalIndex)) :
    S.Measurable (fun x => forall tolerance, exists rationalIndex,
      A tolerance rationalIndex x) := by
  apply S.measurable_forall
  intro tolerance
  apply S.measurable_exists
  intro rationalIndex
  exact hA tolerance rationalIndex

/-- The nonvisible-fibre approximation is a countable union over margins. -/
def NonvisibleApproximation {alpha : Type u}
    (A : Nat -> Nat -> Nat -> alpha -> Prop) : alpha -> Prop :=
  fun x => exists margin, forall tolerance, exists rationalIndex,
    A margin tolerance rationalIndex x

/-- The visible-fibre approximation is the complement of the nonvisible set. -/
def VisibleApproximation {alpha : Type u}
    (A : Nat -> Nat -> Nat -> alpha -> Prop) : alpha -> Prop :=
  fun x => Not (NonvisibleApproximation A x)

/--
The nonvisible-fibre pattern is a countable union over the interior margin k
of the zero-approximation condition.
-/
theorem measurable_nonvisible_approximation
    (A : Nat -> Nat -> Nat -> alpha -> Prop)
    (hA : forall margin tolerance rationalIndex,
      S.Measurable (A margin tolerance rationalIndex)) :
    S.Measurable (NonvisibleApproximation A) := by
  apply S.measurable_exists
  intro margin
  apply S.measurable_zero_approximation
  intro tolerance rationalIndex
  exact hA margin tolerance rationalIndex

/-- The visible complement is measurable once every rational approximant is. -/
theorem measurable_visible_approximation
    (A : Nat -> Nat -> Nat -> alpha -> Prop)
    (hA : forall margin tolerance rationalIndex,
      S.Measurable (A margin tolerance rationalIndex)) :
    S.Measurable (VisibleApproximation A) := by
  exact S.compl (NonvisibleApproximation A)
    (S.measurable_nonvisible_approximation A hA)

end SigmaAlgebraLike

#print axioms SigmaAlgebraLike.measurable_nonvisible_approximation
#print axioms SigmaAlgebraLike.measurable_visible_approximation
