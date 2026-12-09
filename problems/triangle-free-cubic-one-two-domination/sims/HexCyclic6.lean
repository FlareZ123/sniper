import Std

namespace HexCyclic6

def edges : List (Nat × Nat) := [(0,3),(0,2),(0,4),(1,7),(1,3),(1,8),(2,6),
  (2,5),(3,4),(5,7),(6,8),(6,7)]
def ports : List Nat := [8,5,4]
def neighbors (es : List (Nat × Nat)) (v : Nat) : List Nat :=
  es.filterMap fun (u,w) => if u == v then some w else if w == v then some u else none

def bit (s v : Nat) : Nat := (s / 2^v) % 2

def countOpp (s v : Nat) : Nat := (neighbors edges v).countP fun u => bit s u != bit s v

def feasible (s : Nat) : Bool := (List.range 9).all fun v =>
  if ports.contains v then countOpp s v == 1 || countOpp s v == 2 else countOpp s v == 2

def actualStates : List Nat := (List.range 512).filter feasible

def expectedStates : List Nat := [78,135,201,310,376,433]

def exterior (s v : Nat) : Nat := if countOpp s v == 2 then bit s v else 1-bit s v

def boundary (s : Nat) : List Nat × List Nat := (ports.map (bit s),ports.map (exterior s))

theorem exact_states : actualStates = expectedStates := by native_decide

theorem exact_boundary : expectedStates.map boundary =
  [([0,0,0],[0,1,1]),([0,0,0],[1,0,1]),([0,0,0],[1,1,0]),
   ([1,1,1],[0,0,1]),([1,1,1],[0,1,0]),([1,1,1],[1,0,0])] := by decide

def completed : List (Nat × Nat) := edges ++ ports.map (fun v => (9,v))
def closeStep (deleted seen : List Nat) : List Nat :=
  (List.range 10).filter fun v => !deleted.contains v &&
    (seen.contains v || (neighbors completed v).any (fun u => seen.contains u))
def connectedAfter (deleted : List Nat) : Bool :=
  let keep := (List.range 10).filter fun v => !deleted.contains v
  let reached := (List.range 10).foldl (fun seen _ => closeStep deleted seen) (keep.take 1)
  reached == keep

def deletions : List (List Nat) := [[]] ++ (List.range 10).map (fun i => [i]) ++
  (List.range 10).flatMap (fun i => ((List.range 10).filter (fun j => i < j)).map (fun j => [i,j]))

theorem connected_all_deletions : deletions.all connectedAfter = true := by native_decide

theorem completed_cubic : (List.range 10).all (fun v => (neighbors completed v).length == 3) = true := by decide

end HexCyclic6
