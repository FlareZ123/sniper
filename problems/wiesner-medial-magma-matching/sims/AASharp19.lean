import Std

namespace AASharp19

def aa : List (List Nat) := [
  [0,0,0,0,4,4,4,7,0,7,0],
  [0,1,0,1,7,1,1,7,1,7,0],
  [0,0,2,2,2,5,2,2,5,5,0],
  [0,1,2,3,3,1,2,2,3,3,3],
  [4,7,2,3,4,4,4,7,4,7,4],
  [4,1,5,1,4,5,1,5,5,5,5],
  [4,1,2,2,4,1,6,6,6,6,6],
  [7,7,2,2,7,5,6,7,7,7,6],
  [0,1,5,3,4,5,6,7,3,3,3],
  [7,7,5,3,7,5,6,7,3,7,6],
  [0,0,0,3,4,5,6,6,3,6,6]]

def cell (i j : Nat) : Nat := ((aa[i]?).getD [])[j]?.getD 99

def hist (i z : Nat) : Nat := ((aa[i]?).getD []).count z

def overlap (i j : Nat) : Nat :=
  ((List.range 8).map (fun z => min (hist i z) (hist j z))).sum

def total : Nat :=
  ((List.range 11).map (fun j => ((List.range j).map (fun i => overlap i j)).sum)).sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shape : aa.length = 11 ∧ aa.all (fun r => r.length == 11 && r.all (fun z => z < 8)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem symmetric : ∀ i j : Fin 11, cell i.val j.val = cell j.val i.val := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem sharp : total = 174 := by decide

end AASharp19

#print axioms AASharp19.shape
#print axioms AASharp19.symmetric
#print axioms AASharp19.sharp
