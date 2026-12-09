import Std

namespace BinaryFastJoin

-- The actual graph has 14 vertices, two copies of each nonzero 3-bit vector.
def n : Nat := 14
def full : Nat := 2^n-1
def vs : List Nat := List.range n
def label (i : Nat) : Nat := i/2+1
def dot (x y : Nat) : Bool :=
  ((x &&& y).testBit 0 != (x &&& y).testBit 1) != (x &&& y).testBit 2

def adj (i j : Nat) : Bool := i != j && dot (label i) (label j)
def adjacency (i : Nat) : Nat :=
  vs.foldl (fun m j => if adj i j then m ||| (1 <<< j) else m) 0

def singleton (x : Nat) : Bool := x != 0 && (x &&& (x-1)) == 0
-- A synchronous round: a blue row with one white neighbor contributes that neighbor.
def targets (w : Nat) : Nat :=
  vs.foldl (fun t i =>
    let x := adjacency i &&& w
    if !w.testBit i && singleton x then t ||| x else t) 0

def step (w : Nat) : Nat := w ^^^ targets w
def finish (w : Nat) : Nat := (List.range n).foldl (fun w _ => step w) w
def whiteCount (w : Nat) : Nat := (vs.filter fun i => w.testBit i).length

def exactProperty : Bool :=
  (List.range (2^n)).all fun w =>
    if finish w == 0 then step w == 0 && whiteCount w <= 3 else true

def reach (complement : Bool) : Nat :=
  (List.range n).foldl (fun s _ =>
    vs.foldl (fun r i => if s.testBit i then
      r ||| (vs.foldl (fun m j => if i != j && (adj i j != complement) then m ||| (1 <<< j) else m) 0)
      else r) s) 1

-- Exhaustive finite witness: every initial white mask that eventually clears
-- clears in one round, and no such mask has more than three vertices.
theorem all_successful_masks_one_round : exactProperty = true := by native_decide
-- An independent basis gives three white vertices, and it clears in one round.
theorem three_white_witness : whiteCount ((1 <<< 0) ||| (1 <<< 2) ||| (1 <<< 6)) = 3 ∧
    step ((1 <<< 0) ||| (1 <<< 2) ||| (1 <<< 6)) = 0 := by decide
-- Both the graph and its simple complement are connected.
theorem connected_and_coconnected : reach false = full ∧ reach true = full := by native_decide

#print axioms all_successful_masks_one_round
#print axioms three_white_witness
#print axioms connected_and_coconnected
end BinaryFastJoin
