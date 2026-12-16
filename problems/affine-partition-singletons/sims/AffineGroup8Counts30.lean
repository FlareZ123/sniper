import Std

/-- Sorted lists of n nonnegative integers of sum s, each at least lo. -/
def sortedSum : Nat → Nat → Nat → List (List Nat)
  | 0, _, s => if s == 0 then [[]] else []
  | n+1, lo, s => (List.range (s+1)).flatMap fun a =>
      if a >= lo then (sortedSum n a (s-a)).map (a :: ·) else []

def validM (m : Nat) : Bool := [0,1,4,5,8,9,12,13].contains m

def rows : List (Nat × Nat × List Nat) := (List.range 18).flatMap fun r =>
  (List.range 15).flatMap fun b =>
    if 17*r+b <= 289 && (289-17*r-b)%4 == 0 then
      (sortedSum 17 0 (14-b)).filterMap fun ds =>
        if ds.all (fun d => d <= r && validM (r-d)) then some (r,b,ds) else none
    else []

def group8rows : List (Nat × Nat × List Nat) := rows.filter fun (r,_,ds) =>
  let odd := (List.range (r+1)).filter fun d => (ds.count d)%2 == 1
  odd.length == 1 && ((r-odd.head!)%4 == 1)

def shapes : List (List Nat) := (rows.map fun (_,b,ds) => ds.map fun d => 17*d+b).eraseDups

def group8shapes : List (List Nat) := (group8rows.map fun (_,b,ds) => ds.map fun d => 17*d+b).eraseDups

def expected : List (List Nat) := [
  List.replicate 3 0 ++ List.replicate 14 17,
  List.replicate 6 0 ++ List.replicate 10 17 ++ [68],
  List.replicate 9 0 ++ List.replicate 6 17 ++ [68,68],
  List.replicate 10 0 ++ List.replicate 6 17 ++ [136],
  List.replicate 11 0 ++ List.replicate 4 17 ++ [85,85],
  List.replicate 12 0 ++ [17,17,68,68,68],
  List.replicate 14 0 ++ [17,17,204],
  List.replicate 14 0 ++ [68,85,85],
  List.replicate 14 1 ++ [52,52,120],
  List.replicate 7 4 ++ List.replicate 10 21,
  List.replicate 10 4 ++ List.replicate 6 21 ++ [72],
  List.replicate 13 4 ++ [21,21,72,72],
  List.replicate 14 4 ++ [21,21,140],
  List.replicate 15 4 ++ [89,89],
  List.replicate 14 5 ++ [56,56,56],
  List.replicate 11 8 ++ List.replicate 6 25,
  List.replicate 14 8 ++ [25,25,76],
  List.replicate 15 12 ++ [29,29]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem group8_counts : rows.length = 87 ∧ shapes.length = 32 ∧ group8shapes.length = 18 ∧ group8shapes.all expected.contains = true := by decide
#print axioms group8_counts
