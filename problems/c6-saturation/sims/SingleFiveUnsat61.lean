import Std

/- Exact finite local anchor computations. They certify the exterior table
   and anchor path obstructions, not the analytic all-order charge proof. -/
namespace SingleFiveUnsat61
abbrev Edge := Nat × Nat
abbrev Triple := Nat × Nat × Nat

def anchors : List (Nat × List Edge) := [
  (5,[(0,2),(0,3),(1,2),(1,3),(2,3),(2,4),(3,4)]),
  (5,[(0,2),(0,3),(0,4),(1,2),(1,3),(2,3),(2,4)]),
  (5,[(0,2),(0,3),(0,4),(1,2),(1,3),(2,4),(3,4)]),
  (7,[(0,2),(0,3),(1,2),(1,3),(2,4),(3,4),(0,5),(5,6),(1,6)])]

def allowed : List (List Triple) := [
  [(2,3,2),(0,4,5),(1,4,5)],
  [(0,2,2),(1,4,5),(3,4,5)],
  [(1,4,5),(2,3,5)],
  [(2,3,2),(2,3,5),(0,6,2),(0,6,5),(1,5,2),(1,5,5),
   (0,4,5),(1,4,5),(0,5,4),(1,6,4),(2,4,4),(3,4,4),
   (2,5,5),(2,6,5),(3,5,5),(3,6,5),(4,5,4),(4,5,5),
   (4,6,4),(4,6,5),(5,6,4)]]

def edge (es : List Edge) (u v : Nat) : Bool :=
  es.any (fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u))

def pathEdges : List Nat → List Edge
  | u :: v :: vs => (u,v) :: pathEdges (v::vs)
  | _ => []

def dfs (g : List Edge) (n t : Nat) : Nat → Nat → List Nat → Bool
  | 0, v, _ => v == t
  | k+1, v, seen => if v == t then false else
      (List.range n).any (fun u => edge g v u && !seen.contains u && dfs g n t k u (u::seen))

def hasPath (g : List Edge) (n s t k : Nat) : Bool := dfs g n t k s [s]

def admissible (g : List Edge) (n : Nat) : Bool :=
  !edge g 0 1 &&
  ((List.range n).filter (fun u => edge g 0 u && edge g 1 u)) == [2,3] &&
  !hasPath g n 0 1 5 &&
  g.all (fun e => !hasPath g n e.1 e.2 5)

def extended (g : List Edge) (n i j k : Nat) : List Edge :=
  g ++ pathEdges ([i] ++ (List.range (k-1)).map (·+n) ++ [j])

def domain (n : Nat) : List Triple := (List.range n).flatMap (fun i =>
  (List.range n).flatMap (fun j => if i < j then
    (List.range 4).map (fun k => (i,j,k+2)) else []))

def checkTable (t : Nat) : Bool :=
  let (n,g) := anchors[t]!
  (domain n).all (fun (i,j,k) =>
    admissible (extended g n i j k) (n+k-1) == (allowed[t]!).contains (i,j,k))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tableC : checkTable 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tableT : checkTable 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tableQ : checkTable 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem tableP : checkTable 3 = true := by decide

def privateInduced : Bool :=
  let (n,g) := anchors[3]!
  (List.range n).all (fun i => (List.range n).all (fun j =>
    if i < j then admissible ((i,j)::g) n == edge g i j else true))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem privateInducedCheck : privateInduced = true := by decide

def localObstructions (t : Nat) : Bool :=
  let (n,g) := anchors[t]!
  let ok := fun (f : List Edge) (m : Nat) =>
    !hasPath f m 2 3 4 && (if t == 3 then
      !hasPath f m 4 0 3 && !hasPath f m 4 1 3 else true)
  ok g n && (allowed[t]!).all (fun (i,j,k) =>
    if k==2 then ok (extended g n i j k) (n+1) else true)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem localPathObstructions : (List.range 4).all localObstructions = true := by decide

end SingleFiveUnsat61
#print axioms SingleFiveUnsat61.tableC
#print axioms SingleFiveUnsat61.tableT
#print axioms SingleFiveUnsat61.tableQ
#print axioms SingleFiveUnsat61.tableP
#print axioms SingleFiveUnsat61.privateInducedCheck
#print axioms SingleFiveUnsat61.localPathObstructions
