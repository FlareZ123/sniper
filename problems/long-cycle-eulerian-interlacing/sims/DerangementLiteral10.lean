import Std

namespace DerangementLiteral10

-- A literal enumeration: permutations of [0,n), no fixed point, ordinary
-- descent iff adjacent values decrease. Coefficients include t^0.
def insertEverywhere (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertEverywhere x ys).map (fun zs => y :: zs)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (permutations xs).flatMap (insertEverywhere x)

def derangement (p : List Nat) : Bool :=
  (p.zip (List.range p.length)).all (fun (x,i) => x != i)

def descents : List Nat → Nat
  | [] => 0
  | [_] => 0
  | x :: y :: ys => (if x > y then 1 else 0) + descents (y :: ys)

def descentRow (n : Nat) : List Nat :=
  let ds := ((permutations (List.range n)).filter derangement).map descents
  (List.range n).map fun j => (ds.filter (fun d => d == j)).length

def eulerianRow (n : Nat) : List Nat :=
  let ds := (permutations (List.range n)).map descents
  (List.range n).map fun j => (ds.filter (fun d => d == j)).length

theorem n2 : descentRow 2 = [0,1] := by decide +kernel
theorem n3 : descentRow 3 = [0,2,0] ∧ eulerianRow 2 = [1,1] := by decide +kernel
theorem n4 : descentRow 4 = [0,4,4,1] ∧ eulerianRow 3 = [1,4,1] := by decide +kernel
-- Coefficient comparisons on these additional cases link the literal statistic
-- to the exact alphabet implementation; no root-analysis theorem is asserted.
theorem n5 : descentRow 5 = [0,8,24,12,0] := by decide +kernel
theorem n6 : descentRow 6 = [0,16,104,120,24,1] := by decide +kernel
theorem n7 : descentRow 7 = [0,32,392,896,480,54,0] := by decide +kernel
#print axioms n2
#print axioms n3
#print axioms n4
#print axioms n5
#print axioms n6
#print axioms n7

end DerangementLiteral10
