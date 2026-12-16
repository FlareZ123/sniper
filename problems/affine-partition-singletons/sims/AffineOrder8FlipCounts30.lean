import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def suffixes : List Nat → List (List Nat)
  | [] => []
  | x::xs => (x::xs) :: suffixes xs

-- All nondecreasing length-n multisets from the prescribed list.
def sortedRows (n : Nat) (xs : List Nat) : List (List Nat) :=
  match n with
  | 0 => [[]]
  | n+1 => ((suffixes xs).filterMap fun ys =>
      match ys with
      | [] => none
      | y::_ => some ((sortedRows n ys).map (fun zs => y::zs))).flatten

def rowCases : List (Nat × Nat × Nat × Nat × List Nat) :=
  ([0,1,8,9].flatMap fun m0 =>
    (sortedRows 8 [0,1,4,5,8,9,12,13]).filterMap fun ms =>
      let horizontal := m0 + 2 * ms.sum
      let n := 275-horizontal
      let r := (289-n)/17
      let b := (289-n)%17
      if horizontal ≤ 275 && n%8 == 0 && b ≤ 14 && m0 ≤ r && ms.all (· ≤ r)
      then some (n,r,b,m0,ms) else none)

def expected : List (Nat × Nat × Nat × Nat × List Nat) := [
 (264,1,8,1,[0,0,0,1,1,1,1,1]),
 (272,1,0,1,[0,0,0,0,0,0,0,1]),
 (216,4,5,1,[1,4,4,4,4,4,4,4]),
 (200,5,4,1,[4,4,4,5,5,5,5,5]),
 (136,9,0,1,[8,8,8,9,9,9,9,9]),
 (152,8,1,1,[5,8,8,8,8,8,8,8]),
 (128,9,8,9,[8,8,8,9,9,9,9,9]),
 (136,9,0,9,[4,8,8,9,9,9,9,9]),
 (136,9,0,9,[5,8,8,8,9,9,9,9]),
 (136,9,0,9,[8,8,8,8,8,8,8,9]),
 (80,12,5,9,[9,12,12,12,12,12,12,12]),
 (64,13,4,9,[12,12,12,13,13,13,13,13])]

#eval rowCases

theorem order8_flipped_counts : rowCases.length = 12 ∧ expected.all (fun c => rowCases.contains c) = true := by decide

#print axioms order8_flipped_counts
