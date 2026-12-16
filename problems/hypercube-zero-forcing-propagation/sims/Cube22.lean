import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Cube22

-- A vertex is its binary label in [0,64). A mask has a set bit exactly at each blue vertex.
def vertices : List Nat := List.range 64

def neighbors (u : Nat) : List Nat := (List.range 6).map (fun i => u ^^^ (1 <<< i))

def whiteNeighbors (b u : Nat) : List Nat := (neighbors u).filter (fun v => !b.testBit v)

def targets (b : Nat) : List Nat := vertices.filterMap (fun u =>
  if b.testBit u then
    match whiteNeighbors b u with
    | [v] => some v
    | _ => none
  else none)

def mask (vs : List Nat) : Nat := vs.foldl (fun b v => b ||| (1 <<< v)) 0

def next (b : Nat) : Nat := b ||| mask (targets b)

def run : Nat → Nat → Nat
  | 0, b => b
  | n+1, b => run n (next b)

def initial : Nat := 0x56a676c017bdb149

def full : Nat := 0xffffffffffffffff

def rounds : List (List Nat) := [[56], [59], [61], [52], [37], [47], [14], [4], [22], [2], [7], [5,31,35], [1,11,36], [32,33,40], [48], [17,34,54], [9,10,29,30,51], [27,43,63]]

def fresh (b : Nat) : List Nat := vertices.filter (fun v => (next b).testBit v && !b.testBit v)

theorem initial_size : (vertices.filter initial.testBit).length = 32 := by decide

theorem initial_labels : vertices.filter initial.testBit = [0,3,6,8,12,13,15,16,18,19,20,21,23,24,25,26,28,38,39,41,42,44,45,46,49,50,53,55,57,58,60,62] := by decide

theorem literal_rounds : (List.range 18).map (fun i => fresh (run i initial)) = rounds := by decide

theorem not_done_17 : run 17 initial ≠ full := by decide

theorem done_18 : run 18 initial = full := by decide

theorem not_done_early : (List.range 18).all (fun i => run i initial != full) = true := by decide

#print axioms initial_size
#print axioms initial_labels
#print axioms literal_rounds
#print axioms not_done_17
#print axioms done_18
#print axioms not_done_early

end Cube22
