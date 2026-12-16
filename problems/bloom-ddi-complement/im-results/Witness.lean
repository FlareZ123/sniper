import Std

/-! Concrete 11-vertex witness for simultaneous distance-degree injectivity.
This certificate computes reachability balls in the stated graph and its
complement, counts the layers, and checks all vertex pairs. -/
namespace DDIWitness

def vertices : List Nat := List.range 11

def edges : List (Nat × Nat) :=
  [(0,3),(0,5),(0,6),(0,8),(0,10),(1,5),(1,6),(1,7),(1,8),(1,10),
   (2,6),(2,10),(3,5),(3,8),(3,10),(4,7),(4,8),(4,10),(5,6),(5,8),
   (5,10),(6,8),(6,9),(6,10),(7,9),(8,9),(8,10),(9,10)]

def edge (complement : Bool) (u v : Nat) : Bool :=
  if u == v then false else
    let b := edges.contains (min u v, max u v)
    if complement then !b else b

def ball (complement : Bool) (u : Nat) : Nat → List Nat
  | 0 => [u]
  | k+1 =>
    let prev := ball complement u k
    vertices.filter (fun v => prev.contains v || prev.any (fun w => edge complement w v))

def layer (complement : Bool) (u k : Nat) : Nat :=
  (ball complement u (k+1)).length - (ball complement u k).length

def profile (complement : Bool) (u : Nat) : List Nat :=
  (List.range 3).map (layer complement u)

def connectedWithinThree (complement : Bool) : Bool :=
  vertices.all (fun u => (ball complement u 3).length == 11)

def injectiveProfiles (complement : Bool) : Bool :=
  let profiles := vertices.map (profile complement)
  profiles.Nodup

-- All checks are closed decidable propositions evaluated by Lean's kernel.
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem both_ddi :
    connectedWithinThree false = true ∧ connectedWithinThree true = true ∧
    injectiveProfiles false = true ∧ injectiveProfiles true = true := by decide

#print axioms both_ddi
end DDIWitness
