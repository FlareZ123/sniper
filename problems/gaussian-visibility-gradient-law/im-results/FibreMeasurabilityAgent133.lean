import Lean

/-
A Lean-core certificate for the countable-operation part of the Gaussian
visibility measurability argument. Concrete real/topological obligations
are deliberately outside this abstract closure theorem.
-/

universe u

structure SigmaAlgebraLike (alpha : Type u) where
  Measurable : (alpha -> Prop) -> Prop
  congr : forall {s t : alpha -> Prop}, (forall x, s x <-> t x) -> Measurable s -> Measurable t
  compl : forall s : alpha -> Prop, Measurable s -> Measurable (fun x => Not (s x))
  iUnion : forall f : Nat -> alpha -> Prop,
    (forall n, Measurable (f n)) -> Measurable (fun x => exists n, f n x)

namespace SigmaAlgebraLike
variable {alpha : Type u} (S : SigmaAlgebraLike alpha)

theorem measurable_forall (P : Nat -> alpha -> Prop)
    (hP : forall n, S.Measurable (P n)) :
    S.Measurable (fun x => forall n, P n x) := by
  have hbad : S.Measurable (fun x => exists n, Not (P n x)) :=
    S.iUnion (fun n x => Not (P n x)) (fun n => S.compl (P n) (hP n))
  have hnotbad : S.Measurable (fun x => Not (exists n, Not (P n x))) :=
    S.compl (fun x => exists n, Not (P n x)) hbad
  exact S.congr (fun x => by simp) hnotbad

theorem measurable_exists (P : Nat -> alpha -> Prop)
    (hP : forall n, S.Measurable (P n)) :
    S.Measurable (fun x => exists n, P n x) :=
  S.iUnion P hP

theorem measurable_zero_approximation (A : Nat -> Nat -> alpha -> Prop)
    (hA : forall tolerance rationalIndex, S.Measurable (A tolerance rationalIndex)) :
    S.Measurable (fun x => forall tolerance, exists rationalIndex,
      A tolerance rationalIndex x) := by
  apply S.measurable_forall
  intro tolerance
  apply S.measurable_exists
  intro rationalIndex
  exact hA tolerance rationalIndex

def NonvisibleApproximation {alpha : Type u}
    (A : Nat -> Nat -> Nat -> alpha -> Prop) : alpha -> Prop :=
  fun x => exists margin, forall tolerance, exists rationalIndex,
    A margin tolerance rationalIndex x

def VisibleApproximation {alpha : Type u}
    (A : Nat -> Nat -> Nat -> alpha -> Prop) : alpha -> Prop :=
  fun x => Not (NonvisibleApproximation A x)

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
