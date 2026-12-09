import Std
namespace TrilobiteThreePort
def adj : Array (List Nat) := #[
  [3,9], [4,9], [5,9],
  [0,6,10], [1,7,10], [2,8,10],
  [3,11,12], [4,11,12], [5,11,12],
  [0,1,2], [3,4,5], [6,7,8], [6,7,8]]
def bit (s i : Nat) : Nat := if s.testBit i then 1 else 0
def count (s n : Nat) : Nat := (List.range n).foldl (fun w i => w + bit s i) 0
def neighbors (s e i : Nat) : Nat :=
  (adj.getD i []).foldl (fun w j => w + bit s j) (if i < 3 then bit e i else 0)
def cyc (s e : Nat) : Bool :=
  (List.range 13).all fun i => bit s i == 0 || neighbors s e i == 2
def dom (s e : Nat) : Bool :=
  (List.range 13).all fun i => decide (1 + bit s i <= neighbors s e i)
def left (s e : Nat) : Nat := 2 * count s 13 + count e 3
def right (s : Nat) : Nat := 15 + count s 3
def both (s e : Nat) : Nat := count (s &&& e) 3
def neither (s e : Nat) : Nat :=
  (List.range 3).foldl (fun w i => w + (if bit s i == 0 && bit e i == 0 then 1 else 0)) 0
def verify : Bool :=
  (List.range 8192).all fun s => (List.range 8).all fun e =>
    (!cyc s e || decide (left s e <= right s)) &&
    (!dom s e || (decide (right s <= left s e) &&
      (left s e != right s || (both s e == 1 && neither s e == 1))))
theorem boundary_inequalities : verify = true := by native_decide
theorem cycle_witness : cyc 6851 3 = true ∧ count 6851 13 = 7 ∧ 6851 % 8 = 3 := by decide
end TrilobiteThreePort
