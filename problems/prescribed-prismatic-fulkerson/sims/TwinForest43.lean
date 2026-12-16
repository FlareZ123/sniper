import Std

namespace TwinForest43

structure State where
  a0 : Nat
  a1 : Nat
  c0 : Nat
  c1 : Nat
  size : Nat
  deriving DecidableEq, Repr

def swap (a : Nat) : Nat := (a &&& 9) ||| ((a &&& 2) <<< 1) ||| ((a &&& 4) >>> 1)
def addMask (a b : Nat) : Nat :=
  (List.range 4).foldl (fun acc k =>
    if (List.range 4).any (fun i => a.testBit i && b.testBit (i ^^^ k))
    then acc + 2^k else acc) 0

def capSize (n : Nat) : Nat := if n ≤ 4 then n else if n % 2 = 0 then 6 else 5

def leaf : State := ⟨0,2,1,0,1⟩

def attach (s t : State) : State :=
  let sa := t.a0
  let da := swap t.a1 ||| t.c1
  let sc := t.c0
  let dc := t.a1 ||| swap t.a1
  ⟨addMask s.a0 sa ||| addMask s.a1 da,
   addMask s.a1 sa ||| addMask s.a0 da,
   addMask s.c0 sc ||| addMask s.c1 dc,
   addMask s.c1 sc ||| addMask s.c0 dc,
   capSize (s.size+t.size)⟩

def states : List State := [
  ⟨0,2,1,0,1⟩,
  ⟨0,2,9,6,3⟩,
  ⟨0,2,9,6,5⟩,
  ⟨0,6,9,6,5⟩,
  ⟨1,6,1,6,4⟩,
  ⟨1,6,9,6,6⟩,
  ⟨8,0,1,6,2⟩,
  ⟨8,0,9,6,4⟩,
  ⟨8,0,9,6,6⟩,
  ⟨8,6,9,6,6⟩,
  ⟨9,0,9,6,4⟩,
  ⟨9,0,9,6,6⟩,
  ⟨9,2,1,6,5⟩,
  ⟨9,2,9,6,5⟩,
  ⟨9,4,1,0,3⟩,
  ⟨9,4,9,0,5⟩,
  ⟨9,4,9,6,5⟩,
  ⟨9,6,1,0,5⟩,
  ⟨9,6,1,6,5⟩,
  ⟨9,6,1,6,6⟩,
  ⟨9,6,9,0,5⟩,
  ⟨9,6,9,6,5⟩,
  ⟨9,6,9,6,6⟩]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem closureCheck : states.all (fun s => states.all (fun t => decide (attach s t ∈ states))) = true := by decide

theorem closed (s t : State) (hs : s ∈ states) (ht : t ∈ states) : attach s t ∈ states := by
  have h := List.all_eq_true.mp closureCheck s hs
  exact of_decide_eq_true (List.all_eq_true.mp h t ht)

inductive Tree where
  | leaf
  | attach (a b : Tree)

def eval : Tree → State
  | .leaf => leaf
  | .attach a b => attach (eval a) (eval b)

theorem reachable (t : Tree) : eval t ∈ states := by
  induction t with
  | leaf => decide
  | attach a b ha hb => exact closed (eval a) (eval b) ha hb

def good (s : State) : Bool := (s.a0 ||| s.c0).testBit 3

theorem goodCheck : states.all (fun s => decide (s.size % 2 = 0) == false || good s || decide (s.size = 4)) = true := by decide

theorem evenExceptFour (t : Tree) (h : (eval t).size % 2 = 0) (h4 : (eval t).size ≠ 4) : good (eval t) = true := by
  have hc := List.all_eq_true.mp goodCheck (eval t) (reachable t)
  simp [h, h4] at hc
  exact hc

def edge : Tree := .attach .leaf .leaf
def path4 : Tree := .attach .leaf (.attach .leaf edge)
def star4 : Tree := .attach (.attach edge .leaf) .leaf

theorem smallCases : good (eval edge) = true ∧ good (eval path4) = false ∧ good (eval star4) = true := by decide

#print axioms closureCheck
#print axioms reachable
#print axioms evenExceptFour
#print axioms smallCases
end TwinForest43
