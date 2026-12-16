import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def digits (a : List Nat) : List Nat := a.foldl (fun ds w => ds ++ ds.map (w + ·)) [0]
def D1 := digits [1,4,6]
def D2 := digits [3,12,18]
def carry (D : List Nat) (b v : Nat) : Nat :=
  let d := (D.find? (fun d => (v+d)%8 == b)).getD 0
  (v+d-b)/8

def fs1 : List (List Nat) := (List.range 8).map (fun b => (List.range 2).map (carry D1 b))
def fs2 : List (List Nat) := (List.range 8).map (fun b => (List.range 5).map (carry D2 b))

def preimage (f : List Nat) (mask : Nat) : Nat :=
  ((List.range f.length).map (fun j => if mask.testBit (f[j]!) then 2^j else 0)).sum

def transition (p : Nat × Nat) (b : Nat) : Nat × Nat := (preimage fs1[b]! p.1, preimage fs2[b]! p.2)
def invariant : List (Nat × Nat) := [(1,1),(3,2),(2,4),(0,9),(1,18),(3,4),(3,8),(3,16),(3,0),(3,1),(3,9),(2,18),(0,4),(1,9),(3,18),(0,18),(1,4),(2,9)]

theorem residue_tables : D1.map (· % 8) = [0,1,4,5,6,7,2,3] ∧ D2.map (· % 8) = [0,3,4,7,2,5,6,1] := by decide

theorem exact_carry_tables : fs1 = [[0,1],[0,0],[1,0],[1,1],[0,1],[0,0],[0,0],[0,0]] ∧
  fs2 = [[0,2,4,3,2],[4,0,2,4,3],[2,4,0,2,4],[0,2,4,0,2],[1,0,2,4,0],[2,1,0,2,4],[3,2,1,0,2],[1,3,2,1,0]] := by decide

theorem initial_invariant : invariant.contains (1,1) = true := by decide

theorem closed_invariant : invariant.all (fun p => (List.range 8).all (fun b => invariant.contains (transition p b))) = true := by decide

theorem nonempty_invariant : invariant.all (fun p => p.1 != 0 || p.2 != 0) = true := by decide

theorem gap_and_total_arithmetic : 6 ≤ 8*1 ∧ 4*7 > 1*7+11 ∧ 18 ≤ 8*3 ∧ 12*7 > 3*7+33 ∧ 11+22+3*7 = 33+3*7 ∧ 2*4*7 ≥ 54 := by decide

#print axioms residue_tables
#print axioms exact_carry_tables
#print axioms initial_invariant
#print axioms closed_invariant
#print axioms nonempty_invariant
#print axioms gap_and_total_arithmetic
