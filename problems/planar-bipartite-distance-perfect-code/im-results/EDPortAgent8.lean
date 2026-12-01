import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace EDPortAgent8
abbrev State := List Nat
abbrev Assignment := List State
def Q : List State := [[2,2,2],[1,0,0],[0,1,0],[0,0,1]]
def R : List State := [[1,1,1],[2,0,0],[0,2,0],[0,0,2]]
def mate (x : Nat) : Nat := if x == 0 then 0 else if x == 1 then 2 else 1
def cubeAdj : List (List Nat) := [[1,4],[0,2,5],[1,6],[4,6],[0,3,5],[1,4,6],[2,3,5]]
def cubePorts : List Nat := [0,3,2]
def sel (m i : Nat) : Nat := if m.testBit i then 1 else 0
def cov (m i : Nat) : Nat := sel m i + ((cubeAdj[i]?.getD []).map (sel m)).sum
def goodCube (m : Nat) : Bool := (List.range 7).all fun i =>
  if cubePorts.contains i then cov m i <= 1 else cov m i == 1
def cubeSig (m : Nat) : State := cubePorts.map fun i =>
  if sel m i == 1 then 2 else if cov m i == 1 then 0 else 1
def cubeTable : List State := ((List.range 128).filter goodCube).map cubeSig
theorem cube_exact : cubeTable.length = 4 ∧ (R.all fun s => cubeTable.count s == 1) = true := by decide
def hexEdges : List (Nat × Nat × Nat × Nat) :=
  [(0,0,1,0),(0,1,6,0),(1,1,2,0),(1,2,7,0),(2,1,3,0),(2,2,8,0),
   (3,1,4,0),(3,2,9,0),(4,1,10,0),(5,0,6,1),(5,1,10,1),(6,2,7,1),
   (7,2,8,1),(8,2,9,1),(9,2,10,2)]
def hexTypes : List Nat := [0,0,0,1,1,0,1,1,0,1,0]
def stateAt (a : Assignment) (v p : Nat) : Nat := ((a[v]?.getD [9,9,9])[p]?).getD 9
def good (a : Assignment) : Bool := hexEdges.all fun (u,p,v,q) =>
  if u < a.length && v < a.length then stateAt a u p == mate (stateAt a v q) else true
def enumerate (a : Assignment) : List Nat → List Assignment
  | [] => [a]
  | t::ts => ((if t == 0 then Q else R).map (fun p => a ++ [p])).filter good |>.flatMap (fun b => enumerate b ts)
def hexTable : List State := (enumerate [] hexTypes).map fun a => [stateAt a 0 2,stateAt a 5 2,stateAt a 4 2]
def F : List State := [[2,2,2],[1,0,0],[0,1,0]]
theorem hex_exact : hexTable.length = 3 ∧ (F.all fun s => hexTable.count s == 1) = true := by decide
#print axioms cube_exact
#print axioms hex_exact
end EDPortAgent8
