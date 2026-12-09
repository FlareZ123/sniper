import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace ThresholdBlock

def neighbors : Array (List Nat) := #[( [2,3,4] : List Nat), [2,3,4], [0,1,5], [0,1,6], [0,1,7], [2,8,9], [3,8,20], [4,8,11], [5,6,7], [5,11,12], [13,14,20], [7,9,12], [9,11,19], [10,14,17], [10,13,18], [17,18,19], [17,18,19], [15,16,13], [15,16,14], [15,16,12], [6,10]]
def bit (s i : Nat) : Nat := if s.testBit i then 1 else 0
def count (s : Nat) (is : List Nat) : Nat := is.foldl (fun c i => c + bit s i) 0
def size (s : Nat) : Nat := count s (List.range 21)
def good (s : Nat) : Bool := (List.range 21).all fun i => !s.testBit i || count s neighbors[i]! == 2
def dom (s : Nat) (e : Bool) : Bool := (List.range 21).all fun i => decide (count s neighbors[i]! + (if i == 20 && e then 1 else 0) ≥ 1 + bit s i)
def bound (s : Nat) : Bool :=
  let w := size s
  (decide (w ≤ 13) || !good s) &&
  (decide (13 ≤ w) || !dom s true) &&
  (decide (13 + bit s 20 ≤ w) || !dom s false)

theorem finite_certificate : (List.range (2^21)).all bound = true := by native_decide

theorem bound_for_mask (s : Nat) (h : s < 2^21) : bound s = true := by
  exact List.all_eq_true.mp finite_certificate s (List.mem_range.mpr h)

theorem cycle_witness : good 1750637 = true ∧ size 1750637 = 13 := by decide

theorem dom_witnesses :
  dom 779701 false = true ∧ size 779701 = 13 ∧ bit 779701 20 = 0 ∧
  dom 1750893 false = true ∧ size 1750893 = 14 ∧ bit 1750893 20 = 1 ∧
  dom 453557 true = true ∧ size 453557 = 13 ∧ bit 453557 20 = 0 ∧
  dom 1546831 true = true ∧ size 1546831 = 13 ∧ bit 1546831 20 = 1 := by decide

end ThresholdBlock
