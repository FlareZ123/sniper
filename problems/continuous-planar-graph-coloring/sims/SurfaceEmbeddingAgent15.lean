import Std

namespace SurfaceEmbeddingAgent15

def torusFaces : List (List Nat) := (List.range 7).flatMap fun i =>
  [[i, (i+1)%7, (i+3)%7], [i, (i+3)%7, (i+2)%7]]

def kleinFaces : List (List Nat) :=
  [[0,2,3,4],[1,2,3],[1,2,4],[1,3,5],[1,5,6],[1,4,6],
   [2,4,5],[2,5,6],[0,2,6],[0,3,5],[0,4,5],[3,4,6],[0,3,6]]

def sides (f : List Nat) : List (Nat × Nat) := f.zip (f.drop 1 ++ f.take 1)
def unord (e : Nat × Nat) : Nat × Nat := (min e.1 e.2, max e.1 e.2)
def allSides (fs : List (List Nat)) := fs.flatMap sides

def pairs7 : List (Nat × Nat) := (List.range 7).flatMap fun i =>
  ((List.range 7).filter fun j => i < j).map fun j => (i,j)

def validPolys (fs : List (List Nat)) : Bool := fs.all fun f =>
  f.length >= 3 && f.all (fun v => v < 7) && f.eraseDups.length == f.length

def countsOK (fs : List (List Nat)) (excluded : List (Nat × Nat)) : Bool :=
  let es := (allSides fs).map unord
  pairs7.all (fun e => es.count e == (if excluded.contains e then 0 else 2)) &&
  es.all (fun e => pairs7.contains e)

def corners (f : List Nat) : List (Nat × (Nat × Nat)) :=
  let prev := f.getLast?.toList ++ f.dropLast
  let next := f.drop 1 ++ f.take 1
  f.zip (prev.zip next)

def linkEdges (fs : List (List Nat)) (v : Nat) : List (Nat × Nat) :=
  ((fs.flatMap corners).filterMap fun c => if c.1 == v then some (unord c.2) else none)

def linkCycleOK (fs : List (List Nat)) (v : Nat) (cyc : List Nat) : Bool :=
  let actual := linkEdges fs v
  let expected := (sides cyc).map unord
  cyc.length >= 3 && cyc.eraseDups.length == cyc.length &&
  actual.length == expected.length &&
  expected.all (fun e => actual.count e == 1) &&
  actual.all (fun e => expected.contains e)

def torusLinks := (List.range 7).map fun i => [1,3,2,6,4,5].map fun j => (i+j)%7

def kleinLinks := [[2,4,5,3,6],[2,3,5,6,4],[0,3,1,4,5,6],
  [0,5,1,2,4,6],[0,3,6,1,2,5],[0,3,1,6,2,4],[0,2,5,1,4,3]]

def linksOK (fs : List (List Nat)) (links : List (List Nat)) : Bool :=
  (List.range 7).all fun v => linkCycleOK fs v (links[v]?.getD [])

def oppositeCounts (fs : List (List Nat)) : Bool :=
  let es := allSides fs
  pairs7.all fun e => es.count e == 1 && es.count (e.2,e.1) == 1

theorem torus_polygons : validPolys torusFaces = true := by decide
theorem torus_edges : countsOK torusFaces [] = true := by decide
theorem torus_links : linksOK torusFaces torusLinks = true := by decide
theorem torus_orientation : oppositeCounts torusFaces = true := by decide
theorem torus_euler : (7 : Int) - 21 + Int.ofNat torusFaces.length = 0 := by decide

theorem klein_polygons : validPolys kleinFaces = true := by decide
theorem klein_edges : countsOK kleinFaces [(0,1)] = true := by decide
theorem klein_links : linksOK kleinFaces kleinLinks = true := by decide
theorem klein_euler : (7 : Int) - 20 + Int.ofNat kleinFaces.length = 0 := by decide

-- The cyclic chain of face indices 0,8,12,11,0 gives three orientation flips.
-- Each directed side below is read in its face's displayed cyclic order.
theorem klein_orientation_sides :
    ((sides (kleinFaces[0]!)).contains (0,2) && (sides (kleinFaces[8]!)).contains (0,2) &&
     (sides (kleinFaces[8]!)).contains (6,0) && (sides (kleinFaces[12]!)).contains (6,0) &&
     (sides (kleinFaces[12]!)).contains (3,6) && (sides (kleinFaces[11]!)).contains (6,3) &&
     (sides (kleinFaces[11]!)).contains (3,4) && (sides (kleinFaces[0]!)).contains (3,4)) = true := by decide

theorem klein_orientation_obstruction (a b c d : Bool) :
    ¬ (a ≠ b ∧ b ≠ c ∧ c = d ∧ d ≠ a) := by cases a <;> cases b <;> cases c <;> cases d <;> decide

#print axioms torus_links
#print axioms klein_links
#print axioms klein_orientation_sides
#print axioms klein_orientation_obstruction

end SurfaceEmbeddingAgent15
