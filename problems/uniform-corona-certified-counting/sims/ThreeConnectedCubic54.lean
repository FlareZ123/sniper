import Std

-- The Director's cap with the edge 4--7 removed instead of 0--9.
def poleEdges54 : List (Nat × Nat) := [(0,9),(0,13),(0,14),(1,2),(1,12),(1,14),(2,3),(2,9),(3,8),(3,9),(4,11),(4,12),(5,6),(5,7),(5,11),(6,10),(6,12),(7,11),(8,10),(8,13),(10,13)]
def restoredEdges54 := (4,7) :: poleEdges54
def closedPole54 := poleEdges54 ++ [(4,15),(7,15),(14,15)]
def poleCliques54 : List (List Nat) := [[0,14],[1,12],[9,2,3],[4,11],[7],[5,6],[13,8,10]]
def restoredCliques54 : List (List Nat) := [[0,14],[1,12],[9,2,3],[4,7,11],[5,6],[13,8,10]]
def edgePresent54 (es : List (Nat × Nat)) (u v : Nat) : Bool :=
  es.any fun (a,b) => (a == u && b == v) || (a == v && b == u)
def indep54 (es : List (Nat × Nat)) (m : Nat) : Bool :=
  es.all fun (u,v) => !(m.testBit u && m.testBit v)
def transversals54 : List (List Nat) → List Nat
| [] => [0]
| c :: cs => c.flatMap fun v => (transversals54 cs).map fun m => 2^v + m

def partitionOK54 (cs : List (List Nat)) : Bool :=
  cs.flatten.length == 15 && (List.range 15).all (fun v => (cs.flatten.filter (· == v)).length == 1)
def cliqueOK54 (es : List (Nat × Nat)) (cs : List (List Nat)) : Bool :=
  cs.all (fun c => c.all (fun u => c.all (fun v => u == v || edgePresent54 es u v)))

theorem polePartition54 : partitionOK54 poleCliques54 = true ∧ cliqueOK54 poleEdges54 poleCliques54 = true := by decide

theorem restoredPartition54 : partitionOK54 restoredCliques54 = true ∧ cliqueOK54 restoredEdges54 restoredCliques54 = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem poleNoSeven54 : (transversals54 poleCliques54).filter (indep54 poleEdges54) = [] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem restoredUnique54 : (transversals54 restoredCliques54).filter (indep54 restoredEdges54) = [1083] := by decide

theorem restoredWitness54 : indep54 restoredEdges54 1083 = true ∧ (List.range 15).countP (1083 : Nat).testBit = 6 ∧ (1083 : Nat).testBit 4 = true ∧ (1083 : Nat).testBit 7 = false ∧ (1083 : Nat).testBit 14 = false := by decide

theorem poleDegrees54 : (List.range 15).all (fun v => (poleEdges54.filter fun (a,b) => a == v || b == v).length == (if v == 4 || v == 7 || v == 14 then 2 else 3)) = true := by decide

theorem closureDegrees54 : (List.range 16).all (fun v => (closedPole54.filter fun (a,b) => a == v || b == v).length == 3) = true := by decide

-- Three edge-disjoint paths from the added vertex 15 to every other vertex.
-- Existence of these concrete paths certifies every nontrivial edge cut has >=3 edges.
def threePolePaths54 : List (List (List Nat)) := [
  [[15,14,0],[15,4,12,1,2,9,0],[15,7,5,6,10,13,0]],
  [[15,14,1],[15,4,12,1],[15,7,5,6,10,8,3,2,1]],
  [[15,14,0,9,2],[15,4,12,1,2],[15,7,5,6,10,8,3,2]],
  [[15,14,0,9,3],[15,4,12,1,2,3],[15,7,5,6,10,8,3]],
  [[15,14,1,12,4],[15,4],[15,7,11,4]],
  [[15,14,1,12,6,5],[15,4,11,5],[15,7,5]],
  [[15,14,0,13,10,6],[15,4,12,6],[15,7,5,6]],
  [[15,14,1,12,6,5,7],[15,4,11,7],[15,7]],
  [[15,14,0,13,8],[15,4,12,1,2,3,8],[15,7,5,6,10,8]],
  [[15,14,0,9],[15,4,12,1,2,9],[15,7,5,6,10,8,3,9]],
  [[15,14,0,13,10],[15,4,12,1,2,3,8,10],[15,7,5,6,10]],
  [[15,14,1,12,6,5,11],[15,4,11],[15,7,11]],
  [[15,14,1,12],[15,4,12],[15,7,5,6,12]],
  [[15,14,0,13],[15,4,12,1,2,3,8,13],[15,7,5,6,10,13]],
  [[15,14],[15,4,12,1,14],[15,7,5,6,10,13,0,14]]]

def pathEdges54 (p : List Nat) : List (Nat × Nat) :=
  (p.zip p.tail).map fun (a,b) => (min a b,max a b)
def pathOK54 (v : Nat) (p : List Nat) : Bool :=
  p.head? == some 15 && p.getLast? == some v &&
  p.all (fun u => u < 16 && (p.filter (· == u)).length == 1) &&
  (pathEdges54 p).all (fun (a,b) => edgePresent54 closedPole54 a b)
def tripleOK54 (v : Nat) (ps : List (List Nat)) : Bool :=
  let es := ps.flatMap pathEdges54
  ps.length == 3 && ps.all (pathOK54 v) && es.all (fun e => (es.filter (· == e)).length == 1)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem poleThreePaths54 : threePolePaths54.length = 15 ∧ ((List.range 15).zip threePolePaths54).all (fun (v,ps) => tripleOK54 v ps) = true := by decide

-- Every proper nonempty shore of a 3-pole closure gives both inequalities.
-- If at most two internal cut edges, then a split necessarily uses two and
-- has terminals on both sides. This is the numerical step in vertex substitution.
theorem poleSplit54 (a p : Nat) (hp : p ≤ 3) (ha : a ≤ 2)
    (hleft : 3 ≤ a + p) (hright : 3 ≤ a + (3-p)) :
    a = 2 ∧ 1 ≤ p ∧ p ≤ 2 := by omega

-- Degree-three-only shores in the spaced-port core induce a matching.
-- A nonempty set of s vertices of degree three and <=s/2 internal edges
-- has at least three boundary edges.
theorem spacedShore54 (s e : Nat) (hs : 1 ≤ s) (he : 2*e ≤ s) : 3 ≤ 3*s - 2*e := by omega

-- Cubic 2-vertex cuts with exactly two components force a 2-edge cut.
theorem twoVertexSplit54 (a : Nat) (ha : 1 ≤ a) (hb : a ≤ 2) :
    (a = 1 ∧ a + a = 2) ∨ (a = 2 ∧ (3-a) + (3-a) = 2) := by omega

#print axioms polePartition54
#print axioms restoredPartition54
#print axioms poleNoSeven54
#print axioms restoredUnique54
#print axioms restoredWitness54
#print axioms poleDegrees54
#print axioms closureDegrees54
#print axioms poleThreePaths54
#print axioms poleSplit54
#print axioms spacedShore54
#print axioms twoVertexSplit54
