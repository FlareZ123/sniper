import Std

namespace RankFour120

def ix (n i j : Nat) : Nat := i * (2*n-i-1)/2 + (j-i-1)
def edge (n z i j : Nat) : Bool :=
  if i < j then z.testBit (ix n i j) else if j < i then z.testBit (ix n j i) else false

def deg (n z i : Nat) : Nat := ((List.range n).filter (edge n z i)).length
def edges (n z : Nat) : Nat := ((List.range n).map (deg n z)).sum / 2
def lower (n z i : Nat) : Nat := ((List.range n).filter (fun j => edge n z i j && decide (deg n z j < deg n z i))).length
def higher (n z i : Nat) : Nat := ((List.range n).filter (fun j => edge n z i j && decide (deg n z i < deg n z j))).length
def tied (n z i : Nat) : Nat := ((List.range n).filter (fun j => edge n z i j && decide (deg n z i = deg n z j))).length
def paths (n z : Nat) : Nat := ((List.range n).map (fun i =>
  let l := lower n z i; let h := higher n z i; let q := tied n z i
  l*h+q*(l+h)+q*(q-1)/2)).sum
def repeats (n z : Nat) : Nat := ((List.range n).map (tied n z)).sum / 2

def check (n z e p r : Nat) : Prop := edges n z = e ∧ paths n z = p ∧ repeats n z = r
instance (n z e p r : Nat) : Decidable (check n z e p r) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem n5 : check 5 1023 10 30 10 := by decide
theorem n6 : check 6 32700 12 18 2 := by decide
theorem n7 : check 7 1832828 16 20 2 := by decide
theorem n8 : check 8 222289528 19 12 0 := by decide
theorem n9a : check 9 59051505904 24 23 0 := by decide
theorem n9b : check 9 56908216560 24 23 1 := by decide
theorem n10 : check 10 7043729191392 28 18 0 := by decide
theorem n11 : check 11 29590039340499936 34 24 0 := by decide
theorem n12a : check 12 2082914549544978304 39 28 0 := by decide
theorem n12b : check 12 12161970515600180672 39 28 0 := by decide
theorem n12c : check 12 60600400569343870912 39 28 0 := by decide
theorem n12d : check 12 2082914549511423936 39 28 0 := by decide
theorem n12e : check 12 12161970515599656896 39 28 0 := by decide

def budget (n e u : Nat) : Nat := (n*n*e + 6*n*u - 4*e*e)/(n*n)
theorem budgets : ([(9,24,23),(10,28,18),(11,34,24),(12,39,28),(13,46,28),(14,52,32),(15,60,32),(16,67,36),(17,76,36),(18,84,40),(20,103,44),(22,124,48),(24,147,52)].map (fun (n,e,u) => budget n e u)) = [10,7,8,10,8,10,8,10,8,10,10,10,9] := by decide

#print axioms n5
#print axioms n6
#print axioms n7
#print axioms n8
#print axioms n9a
#print axioms n9b
#print axioms n10
#print axioms n11
#print axioms n12a
#print axioms n12b
#print axioms n12c
#print axioms n12d
#print axioms n12e
#print axioms budgets
end RankFour120
