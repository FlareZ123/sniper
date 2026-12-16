import Std

/-! Independent finite switch charging for the Hobby--Rice path cuts.
An interior flag denotes at least one sign switch in an edge's open
interval; a boundary flag denotes a sign switch at its left endpoint.
The analytic step makes those locations disjoint across the path forest.
This file checks the actual deterministic choice of cuts and the budget.
-/
namespace CycleRankCuts20

inductive Grade where
  | up | down | unsaturated
  deriving DecidableEq, Repr

def opposed (a b : Grade) : Bool :=
  match a, b with
  | .up, .down | .down, .up => true
  | _, _ => false

def turn (prev : Option Grade) (curr : Grade) : Bool :=
  match prev with
  | none => false
  | some g => opposed g curr

def cut (prev : Option Grade) (curr : Grade) : Bool :=
  (curr == .unsaturated) || turn prev curr

structure EdgeSlot where
  grade : Grade
  interiorSwitch : Bool
  boundarySwitch : Bool
  deriving Repr

def justified (prev : Option Grade) (x : EdgeSlot) : Prop :=
  (x.grade = .unsaturated → x.interiorSwitch = true) ∧
  (turn prev x.grade = true → x.boundarySwitch = true)

def bit (b : Bool) : Nat := if b then 1 else 0

def switchBudget (xs : List EdgeSlot) : Nat :=
  match xs with
  | [] => 0
  | x :: rest => bit x.interiorSwitch + bit x.boundarySwitch + switchBudget rest

def cutCount (prev : Option Grade) (xs : List EdgeSlot) : Nat :=
  match xs with
  | [] => 0
  | x :: rest => bit (cut prev x.grade) + cutCount (some x.grade) rest

def valid (prev : Option Grade) (xs : List EdgeSlot) : Prop :=
  match xs with
  | [] => True
  | x :: rest => justified prev x ∧ valid (some x.grade) rest

theorem cutStepBound (prev : Option Grade) (x : EdgeSlot) (ok : justified prev x) :
    bit (cut prev x.grade) ≤ bit x.interiorSwitch + bit x.boundarySwitch := by
  rcases x with ⟨g,i,b⟩
  cases prev with
  | none => cases g <;> cases i <;> cases b <;> simp_all [justified, cut, turn, bit]
  | some a => cases a <;> cases g <;> cases i <;> cases b <;> simp_all [justified, cut, turn, opposed, bit]

theorem cutBound (prev : Option Grade) (xs : List EdgeSlot) (ok : valid prev xs) :
    cutCount prev xs ≤ switchBudget xs := by
  induction xs generalizing prev with
  | nil => simp [cutCount, switchBudget]
  | cons x rest ih =>
    have step := cutStepBound prev x ok.1
    have tail := ih (some x.grade) ok.2
    simp only [cutCount, switchBudget]
    omega

theorem keptSaturated (prev : Option Grade) (g : Grade) (keep : cut prev g = false) :
    g = .up ∨ g = .down := by
  cases g <;> simp_all [cut]

theorem keptPairSame (prev : Option Grade) (a b : Grade)
    (ka : cut prev a = false) (kb : cut (some a) b = false) : a = b := by
  have ha := keptSaturated prev a ka
  have hb := keptSaturated (some a) b kb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp_all [cut, turn, opposed]

/-- Sum over original paths; boundary switches between distinct paths
    are not needed. Singleton paths have empty edge lists. -/
def allCuts (paths : List (List EdgeSlot)) : Nat :=
  match paths with
  | [] => 0
  | p :: ps => cutCount none p + allCuts ps

def allBudget (paths : List (List EdgeSlot)) : Nat :=
  match paths with
  | [] => 0
  | p :: ps => switchBudget p + allBudget ps

theorem forestCutBound (paths : List (List EdgeSlot))
    (ok : ∀ p, p ∈ paths → valid none p) : allCuts paths ≤ allBudget paths := by
  induction paths with
  | nil => simp [allCuts, allBudget]
  | cons p ps ih =>
    have hp := cutBound none p (ok p (List.Mem.head ps))
    have ht := ih (fun q hq => ok q (List.Mem.tail p hq))
    simp only [allCuts, allBudget]
    omega

#print axioms cutStepBound
#print axioms cutBound
#print axioms keptSaturated
#print axioms keptPairSame
#print axioms forestCutBound

end CycleRankCuts20
