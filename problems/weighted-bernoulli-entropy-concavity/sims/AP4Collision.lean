import Lean
namespace AP4
def bit (m i : Nat) : Nat := if Nat.testBit m i then 1 else 0
def card (m : Nat) : Nat := bit m 0 + bit m 1 + bit m 2 + bit m 3
def wsum (t m : Nat) : Nat :=
  (t+0)*bit m 0 + (t+1)*bit m 1 + (t+2)*bit m 2 + (t+3)*bit m 3
def count (t s k : Nat) : Nat :=
  ((List.range 16).filter (fun m => decide (wsum t m = s ∧ card m = k))).length
def profile (t : Nat) : List (List Nat) :=
  (List.range (4*t+7)).map (fun s => (List.range 5).map (fun k => count t s k))
def p1 : List (List Nat) := [
 [1,0,0,0,0],[0,1,0,0,0],[0,1,0,0,0],[0,1,1,0,0],[0,1,1,0,0],
 [0,0,2,0,0],[0,0,1,1,0],[0,0,1,1,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,1]]
def p2 : List (List Nat) := [
 [1,0,0,0,0],[0,0,0,0,0],[0,1,0,0,0],[0,1,0,0,0],[0,1,0,0,0],
 [0,1,1,0,0],[0,0,1,0,0],[0,0,2,0,0],[0,0,1,0,0],[0,0,1,1,0],
 [0,0,0,1,0],[0,0,0,1,0],[0,0,0,1,0],[0,0,0,0,0],[0,0,0,0,1]]
theorem exact_ratio_one : profile 1 = p1 := by decide
theorem exact_ratio_two : profile 2 = p2 := by decide
end AP4
