import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RingBlock

def neighbors : Array (List Nat) := #[( [2,3,4] : List Nat), [2,3,4], [0,1,5], [0,1,6], [0,1,7], [2,8,9], [3,8,10], [4,8,11], [5,6,7], [5,11,12], [6,13,14], [7,9,12], [9,11,19], [10,14,17], [10,13,18], [18,19], [17,18,19], [16,13], [15,16,14], [15,16,12]]
def bit (s i : Nat) : Nat := if s.testBit i then 1 else 0
def count (s : Nat) (is : List Nat) : Nat := is.foldl (fun c i => c + bit s i) 0
def size (s : Nat) : Nat := count s (List.range 20)
def ext (i : Nat) (l r : Bool) : Nat := if i == 15 && l then 1 else if i == 17 && r then 1 else 0
def good (s : Nat) (l r : Bool) : Bool := (List.range 20).all fun i => !s.testBit i || count s neighbors[i]! + ext i l r == 2
def dom (s : Nat) (l r : Bool) : Bool := (List.range 20).all fun i => decide (count s neighbors[i]! + ext i l r ≥ 1 + bit s i)
def leftState (s : Nat) (l : Bool) : Nat := 2 * (if l then 1 else 0) + bit s 15
def rightState (s : Nat) (r : Bool) : Nat := 2 * bit s 17 + (if r then 1 else 0)
def cheap (i j : Nat) : Bool := (i == 2 && j == 3) || (i == 3 && (j == 0 || j == 1))
def extPairs : List (Bool × Bool) := [(false,false),(false,true),(true,false),(true,true)]
def bound (s : Nat) : Bool :=
  let w := size s
  extPairs.all fun (l,r) =>
    (decide (w ≤ 12) || !good s l r) &&
    (decide (12 + (if cheap (leftState s l) (rightState s r) then 0 else 1) ≤ w) || !dom s l r)

theorem finite_certificate : (List.range (2^20)).all bound = true := by native_decide

theorem bound_for_mask (s : Nat) (h : s < 2^20) : bound s = true := by
  exact List.all_eq_true.mp finite_certificate s (List.mem_range.mpr h)

abbrev realizes (s : Nat) (l r : Bool) (i j w : Nat) : Prop := dom s l r = true ∧ leftState s l = i ∧ rightState s r = j ∧ size s = w

theorem witnesses :
  good 874093 false false = true ∧ leftState 874093 false = 0 ∧ rightState 874093 false = 0 ∧ size 874093 = 12 ∧
  realizes 163375 true true 2 3 12 ∧
  realizes 323253 true false 3 0 12 ∧
  realizes 874349 true false 2 0 13 ∧
  realizes 486325 false false 0 2 13 ∧
  realizes 486325 true false 2 2 13 ∧
  realizes 763381 true false 3 2 13 := by decide
end RingBlock
