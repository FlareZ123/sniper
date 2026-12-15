import Lean

/-
The K3 allocation part with boundary B={b0,b1}, empty root set,
and D={z}. Deleting B leaves the singleton z, so its component
weight is two. The admissibility inequality is weak and attained.
-/
structure Deleted where
  b0 : Bool
  b1 : Bool
  z  : Bool
  deriving DecidableEq

def deletedCard (X : Deleted) : Nat :=
  (if X.b0 then 1 else 0) + (if X.b1 then 1 else 0) + (if X.z then 1 else 0)

def componentWeight (X : Deleted) : Nat :=
  if X.b0 && X.b1 && !X.z then 2 else 0

theorem triangle_part_admissible (X : Deleted) :
    componentWeight X <= deletedCard X := by
  cases X with
  | mk b0 b1 z => cases b0 <;> cases b1 <;> cases z <;> decide

theorem triangle_part_equality :
    componentWeight ⟨true, true, false⟩ = deletedCard ⟨true, true, false⟩ := by
  decide

theorem strict_bound_fails :
    ¬ componentWeight ⟨true, true, false⟩ < deletedCard ⟨true, true, false⟩ := by
  decide
