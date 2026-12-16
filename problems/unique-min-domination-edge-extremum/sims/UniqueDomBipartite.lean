import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace UniqueDomBipartite

def edges : List (Nat × Nat) :=
  [(0,4),(0,6),(0,12),(1,5),(1,7),(1,12),
   (2,8),(2,9),(3,10),(3,11),
   (6,8),(6,9),(6,10),(6,11),
   (7,8),(7,9),(7,10),(7,11),
   (8,12),(9,12),(10,12),(11,12)]
def V := List.range 13
def L : List Nat := [0,1,8,9,10,11]
def isEdge (x y : Nat) : Bool := edges.contains (x,y) || edges.contains (y,x)
def closedMasks : List Nat := [4177, 4258, 772, 3080, 17, 34, 3905, 3970, 4548, 4804, 5320, 6344, 7939]
def closedMask (v : Nat) : Nat := (V.filter (fun w => v == w || isEdge v w)).foldl (fun s w => s + 2^w) 0
def dominates (m : Nat) : Bool := closedMasks.all (fun c => m &&& c != 0)
def size (m : Nat) : Nat := (V.filter (fun v => m.testBit v)).length
def smallDominators := (List.range (2^13)).filter (fun m => size m <= 4 && dominates m)

theorem edges_simple : edges.Nodup ∧ edges.all (fun e => e.1 < e.2 && e.2 < 13) = true := by decide
theorem edge_count : edges.length = 22 := by decide
theorem bipartite : edges.all (fun e => L.contains e.1 != L.contains e.2) = true := by decide
theorem no_isolates : V.all (fun v => V.any (fun w => isEdge v w)) = true := by decide
theorem masks_match : V.map closedMask = closedMasks := by decide
theorem small_dominators : smallDominators = [15] := by decide
theorem unique_witness_size : size 15 = 4 ∧ dominates 15 = true := by decide

#print axioms edges_simple
#print axioms edge_count
#print axioms bipartite
#print axioms no_isolates
#print axioms masks_match
#print axioms small_dominators
#print axioms unique_witness_size
end UniqueDomBipartite
