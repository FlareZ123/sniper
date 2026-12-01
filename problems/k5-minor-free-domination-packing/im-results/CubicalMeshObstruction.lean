import Std

/- Finite certificate independent of the Python augmenting-path enumeration.
   Vertices, adjacency masks, and parity are computed from the cube coordinates. -/
namespace Mesh
abbrev V := Nat × Nat × Nat

def boundary (a : Nat) : Bool := a == 0 || a == 4

def vertices : Array V :=
  (((List.range 5).flatMap fun x =>
    (List.range 5).flatMap fun y =>
      (List.range 5).map fun z => (x,y,z)).filter fun (x,y,z) =>
        boundary x || boundary y || boundary z).toArray

def step (a b : Nat) : Bool := a+1 == b || b+1 == a

def adj (v w : V) : Bool :=
  let (x,y,z) := v
  let (a,b,c) := w
  (step x a && y == b && z == c && (boundary y || boundary z)) ||
  (step y b && x == a && z == c && (boundary x || boundary z)) ||
  (step z c && x == a && y == b && (boundary x || boundary y))

def left (v : V) : Bool := (v.1 + v.2.1 + v.2.2) % 2 == 0

def indices : List Nat := List.range vertices.size

def bit (i : Nat) : Nat := 1 <<< i

def mask (p : Nat → Bool) : Nat := indices.foldl (fun s i => if p i then s ||| bit i else s) 0

def neigh : Array Nat := vertices.map fun v => mask (fun i => adj v (vertices.getD i (0,0,0)))

def leftMask : Nat := mask (fun i => left (vertices.getD i (0,0,0)))
def rightMask : Nat := mask (fun i => !left (vertices.getD i (0,0,0)))

def listBits (s : Nat) : List Nat := indices.filter fun i => s.testBit i

/- Count bits by scanning only set bits (Kernighan), bounded fuel. -/
def countBits : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, s => if s == 0 then 0 else 1 + countBits k (s &&& (s-1))

def count (s : Nat) : Nat := countBits 98 s

/- Exact maximum bipartite matching by branching on the first left vertex. -/
def maxMatching (l : List Nat) (r : Nat) : Nat :=
  match l with
  | [] => 0
  | a::as =>
    (listBits (neigh.getD a 0 &&& r)).foldl
      (fun best b => max best (1 + maxMatching as (r ^^^ bit b)))
      (maxMatching as r)
termination_by l.length

def reducible (k b : Nat) : Bool :=
  let l := b &&& leftMask
  let r := b &&& rightMask
  let budget := 2*k
  let nl := count l
  let nr := count r
  if nl > budget || nr > budget then false
  else nl + nr - maxMatching (listBits l) r <= budget

/- Increasing indices enumerate each subset once. Early adjacency pruning
   means that no excluded/nonindependent set can mask a counterexample. -/
def checkAux (k : Nat) (start a b remaining : Nat) : Bool :=
  match remaining with
  | 0 => !reducible k b
  | m+1 => (List.range' start (vertices.size-start)).all fun i =>
    if (a &&& neigh.getD i 0) != 0 then true
    else checkAux k (i+1) (a ||| bit i) (b ||| bit i ||| neigh.getD i 0) m
termination_by remaining

def check (k : Nat) : Bool := checkAux k 0 0 0 k

def witnessIndices : List Nat := indices.filter fun i =>
  [(0,0,0),(0,0,2),(0,1,1),(1,0,1)].contains (vertices.getD i (0,0,0))

def independent (xs : List Nat) : Bool :=
  xs.all fun i => xs.all fun j => !((neigh.getD i 0).testBit j)

def ball (xs : List Nat) : Nat := xs.foldl (fun b i => b ||| bit i ||| neigh.getD i 0) 0

theorem vertex_count : vertices.size = 98 := by native_decide
theorem no_small_reduction : check 1 && check 2 && check 3 = true := by native_decide
theorem four_reduction : witnessIndices.length = 4 ∧
  (independent witnessIndices && reducible 4 (ball witnessIndices)) = true := by native_decide
end Mesh
