import Std
namespace PlanarCore3
-- W4, with rim vertices 0..3 and centre 4.  Edge identities are
-- the array indices, with rim edges 0..3.
def edges : Array (Nat × Nat) := #[(0,1),(1,2),(2,3),(3,0),(0,4),(1,4),(2,4),(3,4)]
def next (deleted : List Nat) (u : Nat) : List Nat :=
  ((List.range edges.size).filter (fun i => !deleted.contains i)).filterMap fun i =>
    let (a,b) := edges[i]!
    if u == a then some b else if u == b then some a else none

def paths (deleted : List Nat) (t u : Nat) (seen : List Nat) : Nat → Nat
  | 0 => if u == t then 1 else 0
  | k+1 => if u == t then 1 else
    ((next deleted u).filter fun v => !seen.contains v).foldl
      (fun s v => s + paths deleted t v (v::seen) k) 0

def P (deleted : List Nat) (u v : Nat) : Nat := paths deleted v u [u] 4

def sumPaths : Nat :=
  (List.range 4).foldl (fun s u => s + (List.range 4).foldl
    (fun t v => t + if u < v then P [] u v else 0) 0) 0

-- Each cycle is counted by its least edge, and becomes a path between
-- that edge's endpoints after deleting that edge and all lesser edges.
def coreCycles : Nat :=
  (List.range edges.size).foldl (fun s i =>
    let (a,b) := edges[i]!
    s + P (List.range (i+1)) a b) 0

def A (i : Nat) : Nat :=
  let (a,b) := edges[i]!
  (List.range 4).foldl (fun s u => s + P [i] u a + P [i] u b) 0

def B (i : Nat) : Nat :=
  let (a,b) := edges[i]!
  1 + P [i] a b

def D (i j : Nat) : Nat :=
  let (a,b) := edges[i]!
  let (c,d) := edges[j]!
  P [i,j] a c + P [i,j] a d + P [i,j] b c + P [i,j] b d

theorem base_count : coreCycles = 13 ∧ sumPaths = 50 := by decide +kernel
theorem linear_coeffs : (List.range 4).map A = [36,36,36,36] := by decide +kernel
theorem square_coeffs : (List.range 4).map B = [8,8,8,8] := by decide +kernel
theorem cross_coeffs : [D 0 1,D 1 2,D 2 3,D 3 0,D 0 2,D 1 3] = [11,11,11,11,12,12] := by decide +kernel
#print axioms base_count
#print axioms linear_coeffs
#print axioms square_coeffs
#print axioms cross_coeffs
end PlanarCore3
