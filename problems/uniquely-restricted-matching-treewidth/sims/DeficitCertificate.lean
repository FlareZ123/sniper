import Std

/-! Finite certificate only, for the explicit 11- and 13-vertex gadgets.
The unbounded reduction and the recurrence's graph-theoretic interpretation are
proved in the accompanying manuscripts. `decide` checks the finite identities
by kernel reduction; no native_decide, sorry, or extra axioms. -/

abbrev Edge := Nat × Nat

def adjacent (edges : List Edge) (u v : Nat) : Bool :=
  edges.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)

-- Fuel is at least half the number of vertices. Removing the least/first
-- remaining vertex and one adjacent partner partitions the perfect matchings.
def pm (edges : List Edge) : Nat → List Nat → Nat
  | _, [] => 1
  | 0, _ :: _ => 0
  | fuel + 1, i :: tail =>
      (tail.filter (adjacent edges i)).foldl
        (fun acc j => acc + pm edges fuel (tail.erase j)) 0

def vertices (n : Nat) : List Nat := List.range n

def exposureCounts (edges : List Edge) (n : Nat) : List Nat :=
  (vertices n).map fun z => pm edges n ((vertices n).erase z)

def canAbsorb (edges : List Edge) (n z : Nat) (P Q : List Nat) : Bool :=
  P.any fun x => Q.any fun y =>
    x != z && y != z && x != y &&
      (pm edges n ((((vertices n).erase z).erase x).erase y) != 0)

def portPairs : List Edge := [(0,1),(0,2),(0,3),(0,4),(0,5),
  (1,2),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5),(3,4),(3,5),(4,5)]

def portColor (bits p : Nat) : Bool :=
  if p == 0 then true else (bits / (2 ^ (p-1))) % 2 == 1

def compatible (edges : List Edge) (n : Nat) (ports : List (List Nat))
    (z bits : Nat) : Bool :=
  portPairs.all fun e =>
    portColor bits e.1 == portColor bits e.2 ||
      !canAbsorb edges n z (ports[e.1]?.getD []) (ports[e.2]?.getD [])

def allowedRelation (edges : List Edge) (n : Nat) (ports : List (List Nat)) : List Nat :=
  (List.range 32).filter fun bits => (vertices n).any fun z =>
    pm edges n ((vertices n).erase z) == 1 && compatible edges n ports z bits

def E11 : List Edge := [(0,1),(0,2),(0,5),(0,6),(0,9),(0,10),(1,2),
  (1,7),(1,8),(2,3),(2,4),(3,4),(5,6),(7,8),(9,10)]
def P11 : List (List Nat) := [[5,6],[0,4],[6,9],[0,9],[0,8,9],[1,8]]
def E13 : List Edge := [(1,7),(0,7),(2,8),(0,8),(3,9),(0,9),(4,10),(3,10),
  (5,11),(2,11),(6,12),(3,12),(8,11),(9,10)]
def P13 : List (List Nat) := [[0,1,2,5],[3,6],[0,2,5],[4,6],[4,6],[0,1]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exposure11 : exposureCounts E11 11 = [1,1,1,1,1,1,1,1,1,1,1] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exposure13 : exposureCounts E13 13 = [1,1,1,1,1,1,1,0,0,0,0,0,0] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem relation11 : allowedRelation E11 11 P11 = [2,6,15,27,31] := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem relation13 : allowedRelation E13 13 P13 = [2,15,18,30,31] := by decide

#print axioms exposure11
#print axioms exposure13
#print axioms relation11
#print axioms relation13
