import Std

/-! Finite certificate for the thirteen-vertex, both-metrics witness to WOWII 186.
    Connected domination lower certificate enumerates all masks after the
    two leaf-forced vertices are included and the two leaves are removed.
    The general graph reductions are explained and proved in the manuscript. -/
namespace WOWII186Square

def vertices : List Nat := List.range 13
def edges : List (Nat × Nat) := [(0,1),(0,4),(0,6),(1,2),(1,3),(2,3),(2,10),(3,7),(4,6),(4,12),(5,7),(5,8),(5,11),(6,9),(8,11),(11,12)]
def adj (u v : Nat) : Bool := edges.contains (min u v, max u v)
def independent (xs : List Nat) : Bool := xs.all (fun u => xs.all (fun v => !adj u v))
def clique (xs : List Nat) : Bool := xs.all (fun u => xs.all (fun v => u == v || adj u v))
def dominates (xs : List Nat) : Bool := vertices.all (fun v => xs.contains v || xs.any (fun u => adj u v))
def step (allowed reached : List Nat) : List Nat := allowed.filter (fun v => reached.contains v || reached.any (fun u => adj u v))
def reach (allowed : List Nat) (u : Nat) : Nat → List Nat
  | 0 => [u]
  | k+1 => step allowed (reach allowed u k)
def connected (xs : List Nat) : Bool := match xs.head? with
  | none => false
  | some u => (reach xs u 12).length == xs.length

def free : List Nat := [0,1,3,4,5,7,8,11,12]
def candidate (m : Nat) : List Nat := [2,6] ++ (List.range 9).filterMap (fun i => if m.testBit i then free[i]? else none)
def maskOf (xs : List Nat) : Nat := xs.foldl (fun m u => m ||| (1 <<< u)) 0
def adjacencyMasks : List Nat := vertices.map (fun v => maskOf (vertices.filter (adj v)))
def neighborMask (m : Nat) : Nat := vertices.foldl (fun t v => if m.testBit v then t ||| adjacencyMasks[v]! else t) 0
def reachMask (allowed : Nat) : Nat → Nat → Nat
  | 0, m => m
  | k+1, m => let next := m ||| (allowed &&& neighborMask m); if next == m then m else reachMask allowed k next
def badCandidate (m : Nat) : Bool :=
  let xs := candidate m
  if xs.length >= 8 then false else
    let s := maskOf xs
    (s ||| neighborMask s) == 8191 && reachMask s 12 4 == s

def checkChunk (i : Nat) : Bool := (List.range 128).all (fun j => !badCandidate (128*i+j))

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem no_small_cds : checkChunk 0 = true ∧ checkChunk 1 = true ∧ checkChunk 2 = true ∧ checkChunk 3 = true := by decide

-- The clique partition and independent color classes certify b=10.
theorem bipartite_certificate : clique [0,4,6] = true ∧ clique [1,2,3] = true ∧ clique [5,8,11] = true ∧
  independent [10,1,4,7,8,9] = true ∧ independent [2,0,12,5] = true := by decide

-- A connected dominating set of order eight, and leaf neighbor identities.
theorem cds_certificate : connected [0,1,2,3,4,5,6,7] = true ∧ dominates [0,1,2,3,4,5,6,7] = true ∧ vertices.filter (adj 9) = [6] ∧ vertices.filter (adj 10) = [2] := by decide

-- Supplied distance labels. For each row, the source is uniquely labelled zero,
-- adjacent labels differ by at most one, and each other vertex has a neighbor
-- with label one smaller. These conditions certify shortest-path distances.
def rows : List (List Nat) := [
 [0,1,2,2,1,4,1,3,4,2,3,3,2],
 [1,0,1,1,2,3,2,2,4,3,2,4,3],
 [2,1,0,1,3,3,3,2,4,4,1,4,4],
 [2,1,1,0,3,2,3,1,3,4,2,3,4],
 [1,2,3,3,0,3,1,4,3,2,4,2,1],
 [4,3,3,2,3,0,4,1,1,5,4,1,2],
 [1,2,3,3,1,4,0,4,4,1,4,3,2],
 [3,2,2,1,4,1,4,0,2,5,3,2,3],
 [4,4,4,3,3,1,4,2,0,5,5,1,2],
 [2,3,4,4,2,5,1,5,5,0,5,4,3],
 [3,2,1,2,4,4,4,3,5,5,0,5,5],
 [3,4,4,3,2,1,3,2,1,4,5,0,1],
 [2,3,4,4,1,2,2,3,2,3,5,1,0]]
def dist (u v : Nat) : Nat := (rows[u]?.getD [])[v]?.getD 99

def validLabels : Bool := vertices.all fun u =>
  vertices.all (fun v => (dist u v == 0) == (u == v)) &&
  edges.all (fun (v,w) => dist u v <= dist u w + 1 && dist u w <= dist u v + 1) &&
  vertices.all (fun v => u == v || vertices.any (fun w => adj v w && dist u w + 1 == dist u v))

def squareEcc (u : Nat) : Nat := vertices.foldl (fun best v => max best ((dist u v + 1)/2)) 0
def sqRadius : Nat := vertices.foldl (fun best u => min best (squareEcc u)) 14
def centers : List Nat := vertices.filter (fun u => squareEcc u == sqRadius)
def sqNeighborhood : List Nat := vertices.filter (fun v => centers.any (fun u => u != v && dist u v <= 2))
def gNeighborhood : List Nat := vertices.filter (fun v => centers.any (fun u => adj u v))
def gSetEcc : Nat := vertices.foldl (fun best v => max best (centers.foldl (fun m u => min m (dist u v)) 13)) 0
def sqSetEcc : Nat := vertices.foldl (fun best v => max best (centers.foldl (fun m u => min m ((dist u v + 1)/2)) 14)) 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem metric_certificate : validLabels = true ∧ centers = [0,1,2,3,4,6] ∧ sqNeighborhood.length = 12 ∧ sqSetEcc = 2 ∧ gNeighborhood.length = 10 ∧ gSetEcc = 3 := by decide

theorem violates : 13 - 8 + 10 < sqNeighborhood.length + 2 * sqSetEcc := by
  rw [metric_certificate.2.2.1, metric_certificate.2.2.2.1]
  decide

theorem violatesG : 13 - 8 + 10 < gNeighborhood.length + 2 * gSetEcc := by
  rw [metric_certificate.2.2.2.2.1, metric_certificate.2.2.2.2.2]
  decide

#print axioms bipartite_certificate
#print axioms cds_certificate
#print axioms no_small_cds
#print axioms metric_certificate
#print axioms violates
#print axioms violatesG
end WOWII186Square
