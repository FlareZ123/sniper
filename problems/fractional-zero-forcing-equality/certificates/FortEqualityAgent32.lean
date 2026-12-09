import Std

namespace FortEqualityAgent32

-- a,b,c,u1,u2,u3,v1,v2,v3,x,y = 0,...,10.
def adj : Array Nat := #[526, 1093, 291, 17, 40, 20, 130, 320, 132, 1, 2]
def n : Nat := 11
def vertices : List Nat := List.range n
def full : Nat := 2047

def count (m : Nat) : Nat := (vertices.filter (fun i => m.testBit i)).length

def fort (m : Nat) : Bool := m != 0 && vertices.all (fun i => m.testBit i || count (adj[i]! &&& m) != 1)

def validForce (m i j : Nat) : Bool := m.testBit i && !m.testBit j && adj[i]! &&& (full ^^^ m) == 2^j

def replay (m : Nat) (steps : List (Nat × Nat)) : Bool :=
  match steps with
  | [] => m == full
  | (i,j)::rest => validForce m i j && replay (m ||| 2^j) rest

def witnessForts : List Nat := [236,348,1585,1922]

def steps : List (Nat × Nat) := [(9,0),(3,4),(4,5),(5,2),(0,1),(2,8),(8,7),(7,6),(1,10)]

theorem adjacency_symmetric : vertices.all (fun i => !adj[i]!.testBit i && vertices.all (fun j => adj[i]!.testBit j == adj[j]!.testBit i)) = true := by decide

theorem four_forts : witnessForts.all fort = true := by decide

theorem load_at_most_two : vertices.all (fun i => (witnessForts.filter (fun f => f.testBit i)).length <= 2) = true := by decide

theorem forcing_two : replay (2^9 + 2^3) steps = true := by decide

-- All possible nonempty subsets, not merely the four witness forts.
def allForts : List Nat := (List.range (full+1)).filter fort

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_fort_count : allForts.length = 164 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem no_disjoint_forts : allForts.all (fun f => allForts.all (fun g => (f &&& g) != 0)) = true := by decide

#print axioms adjacency_symmetric
#print axioms four_forts
#print axioms load_at_most_two
#print axioms forcing_two
#print axioms exact_fort_count
#print axioms no_disjoint_forts

end FortEqualityAgent32
