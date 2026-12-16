import Std

/- Finite checks for the exact graphs in Agent35's WOWII 138 companion.
   Definitions use natural-number adjacency masks and exhaustive subsets. -/
namespace Graph138

abbrev Graph := List Nat

def neighbors (g : Graph) (v : Nat) : Nat := g[v]?.getD 0

def vertices (g : Graph) (m : Nat) : List Nat :=
  (List.range g.length).filter (fun v => m.testBit v)

def size (g : Graph) (m : Nat) : Nat := (vertices g m).length

def expand (g : Graph) (m : Nat) : Nat :=
  (vertices g m).foldl (fun b v => b ||| neighbors g v) m

def reach (g : Graph) (allowed : Nat) : Nat → Nat → Nat
  | 0, m => m
  | k+1, m => reach g allowed k ((expand g m) &&& allowed)

def connected (g : Graph) (m : Nat) : Bool :=
  match vertices g m with
  | [] => false
  | v :: _ => reach g m g.length (2^v) == m

def independent (g : Graph) (m : Nat) : Bool :=
  (vertices g m).all (fun v => (neighbors g v &&& m) == 0)

def maxIndependent (g : Graph) : Nat × Nat :=
  (List.range (2^g.length)).foldl (fun (b,c) m =>
    if independent g m then
      let a := size g m
      if a > b then (a,1) else if a == b then (b,c+1) else (b,c)
    else (b,c)) (0,0)

def squareDegree (g : Graph) (v : Nat) : Nat :=
  size g (expand g (expand g (2^v))) - 1

def squareDegrees (g : Graph) : List Nat :=
  (List.range g.length).map (squareDegree g)

def squareMaxima (g : Graph) : List Nat :=
  let ds := squareDegrees g
  let d := ds.foldl max 0
  (List.range g.length).filter (fun v => squareDegree g v == d)

def distance (g : Graph) (x y : Nat) : Nat :=
  ((List.range g.length).find? (fun k =>
    (reach g (2^g.length-1) k (2^x)).testBit y)).getD g.length

def pathSubset (g : Graph) (m : Nat) : Bool :=
  let vs := vertices g m
  let ds := vs.map (fun v => size g (neighbors g v &&& m))
  connected g m && ds.all (fun d => d <= 2) &&
    ds.foldl (· + ·) 0 == 2*(vs.length-1)

def hasPath (g : Graph) (k : Nat) : Bool :=
  (List.range (2^g.length)).any (fun m => size g m == k && pathSubset g m)

def valid (g : Graph) : Bool :=
  (List.range g.length).all (fun u => !(neighbors g u).testBit u &&
    (neighbors g u) < 2^g.length &&
    (List.range g.length).all (fun v =>
      (neighbors g u).testBit v == (neighbors g v).testBit u))

-- Edges: 01,05,12,14,25,35.
def g6 : Graph := [34,21,34,32,2,13]
-- The first ten-vertex type has edges 01,04,05,06,12,19,23,26,
-- 37,38,39,47,48,57,58,69,78. The second also has 29.
def g10 : Graph := [114,517,74,900,385,385,517,312,184,74]
def g10b : Graph := [114,517,586,900,385,385,517,312,184,78]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem witness6 :
  valid g6 = true ∧ connected g6 63 = true ∧
  squareDegrees g6 = [5,4,5,3,3,4] ∧ squareMaxima g6 = [0,2] ∧
  distance g6 0 2 = 2 ∧ maxIndependent g6 = (4,1) ∧
  hasPath g6 5 = true ∧ hasPath g6 6 = false := by decide

theorem witness10 :
  valid g10 = true ∧ connected g10 1023 = true ∧
  squareDegrees g10 = [8,7,7,8,7,7,7,7,7,7] ∧ squareMaxima g10 = [0,3] ∧
  distance g10 0 3 = 3 ∧ maxIndependent g10 = (5,1) ∧
  hasPath g10 5 = true ∧ hasPath g10 6 = false := by decide

theorem witness10b :
  valid g10b = true ∧ connected g10b 1023 = true ∧
  squareDegrees g10b = [8,7,7,8,7,7,7,7,7,7] ∧ squareMaxima g10b = [0,3] ∧
  distance g10b 0 3 = 3 ∧ maxIndependent g10b = (5,1) ∧
  hasPath g10b 5 = true ∧ hasPath g10b 6 = false := by decide

#print axioms witness6
#print axioms witness10
#print axioms witness10b
end Graph138
