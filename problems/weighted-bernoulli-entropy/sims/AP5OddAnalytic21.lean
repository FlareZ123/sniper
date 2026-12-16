import Lean
namespace AP5
def bit (m i : Nat) : Nat := if Nat.testBit m i then 1 else 0
def card (m : Nat) : Nat := bit m 0 + bit m 1 + bit m 2 + bit m 3 + bit m 4
def wsum (m : Nat) : Nat := bit m 0 + 3*bit m 1 + 5*bit m 2 + 7*bit m 3 + 9*bit m 4
def count (s k : Nat) : Nat :=
  ((List.range 32).filter (fun m => decide (wsum m = s ∧ card m = k))).length
def profile : List (List Nat) :=
  (List.range 26).map (fun s => (List.range 6).map (fun k => count s k))
def expected : List (List Nat) := [
 [1,0,0,0,0,0], [0,1,0,0,0,0], [0,0,0,0,0,0],
 [0,1,0,0,0,0], [0,0,1,0,0,0], [0,1,0,0,0,0],
 [0,0,1,0,0,0], [0,1,0,0,0,0], [0,0,2,0,0,0],
 [0,1,0,1,0,0], [0,0,2,0,0,0], [0,0,0,1,0,0],
 [0,0,2,0,0,0], [0,0,0,2,0,0], [0,0,1,0,0,0],
 [0,0,0,2,0,0], [0,0,1,0,1,0], [0,0,0,2,0,0],
 [0,0,0,0,1,0], [0,0,0,1,0,0], [0,0,0,0,1,0],
 [0,0,0,1,0,0], [0,0,0,0,1,0], [0,0,0,0,0,0],
 [0,0,0,0,1,0], [0,0,0,0,0,1]
]
theorem exact_odd_five_profile : profile = expected := by decide
end AP5
