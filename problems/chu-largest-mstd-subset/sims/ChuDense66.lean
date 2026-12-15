import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def covers (m : Nat) : List (Nat × Nat) :=
  (List.range (m-1)).foldl (fun l i => l.flatMap fun (a,b) =>
    [(a + 2^(i+1), b), (a,b + 2^(m-i-1)), (a + 2^(i+1), b + 2^(m-i-1))]) [(2^m,2^m)]

def keep (m h : Nat) : List Nat := (List.range (m+1)).filter fun i => !(h.testBit i)
def trunc (m : Nat) (a b : List Nat) : Nat :=
  ((a.flatMap fun i => b.map (i+·)).filter (· ≤ m)).eraseDups.length
def excess (m : Nat) (p : Nat × Nat) : Int :=
  let a := keep m p.1
  let b := keep m p.2
  (trunc m a a : Int) + trunc m b b - 2*trunc m a b

def cardH (m : Nat) (p : Nat × Nat) : Nat :=
  ((List.range (m+1)).filter p.1.testBit).length + ((List.range (m+1)).filter p.2.testBit).length

theorem smallCover121 : (List.range 5).all (fun i => (covers (i+1)).all fun p => decide (excess (i+1) p ≤ 0)) = true := by decide
theorem exactCoverCounts : ((List.range 5).map (fun i => (covers (i+1)).length)) = [1,3,9,27,81] := by decide

def positive6 := (covers 6).filter fun p => cardH 6 p == 7 && decide (0 < excess 6 p)

theorem fourPatterns : positive6.length = 4 ∧ positive6.all (fun p => [(114,88),(116,104),(88,114),(104,116)].contains p) = true ∧ positive6.all (fun p => excess 6 p == 1) = true := by decide

def coverSize (n d : Nat) : Nat := let q := n/d; let r := n%d; (d-r)*(q/2)+r*((q+1)/2)
def short7 := [(19,6),(19,7),(20,7),(21,7)]
theorem coverSmall7 : (List.range 3).all (fun i => (List.range 7).all fun j => decide (coverSize (i+19) (j+1) > 7) || short7.contains (i+19,j+1)) = true := by decide

#print axioms smallCover121
#print axioms exactCoverCounts
#print axioms fourPatterns
#print axioms coverSmall7
