import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace PairOrientation91

def R := [0,1,2]
def bit (m x y : Nat) : Bool := ((m / 2^(x+3*y)) % 2) == 1
def split3 (a b c : Bool) : Bool := !(a == b && b == c)
def lineGood (m : Nat) : Bool :=
  R.all (fun x => split3 (bit m x 0) (bit m x 1) (bit m x 2)) &&
  R.all (fun y => split3 (bit m 0 y) (bit m 1 y) (bit m 2 y))
def rectangleGood (m : Nat) : Bool :=
  R.all fun x => R.all fun x' => R.all fun y => R.all fun y' =>
    x == x' || y == y' ||
    !(bit m x y == bit m x' y && bit m x y == bit m x y' && bit m x y == bit m x' y')
def good (m : Nat) : Bool := lineGood m && rectangleGood m
-- Two distinct opposite-color, constant parallel diagonals for x + sign*y.
def constDiag (m sign k : Nat) (b : Bool) : Bool :=
  R.all fun y => bit m ((k + 3 - (sign*y)%3)%3) y == b
def ridge (m sign : Nat) : Bool :=
  R.any fun k => R.any fun l => constDiag m sign k false && constDiag m sign l true
-- 'sign=1' means x+y; the direction (1,1) is transversal to its fibers.
def selfGood (m sign : Nat) : Bool :=
  R.all fun x => R.all fun y => split3 (bit m x y)
    (bit m ((x+1)%3) ((y+sign)%3))
    (bit m ((x+2)%3) ((y+2*sign)%3))

theorem plane_count : ((List.range 512).filter good).length = 84 := by decide

theorem ridge_classification : (List.range 512).all (fun m =>
  !good m || ((ridge m 1 != ridge m 2) &&
    (selfGood m 1 == ridge m 1) && (selfGood m 2 == ridge m 2))) = true := by decide

theorem ridge_count : ((List.range 512).filter (fun m => ridge m 1)).length = 42 := by decide

def rowDiff (m y z : Nat) : Nat :=
  (R.filter fun x => bit m ((x+3-y)%3) y != bit m ((x+3-z)%3) z).length

theorem aligned_row_distances : (List.range 512).all (fun m =>
  !ridge m 1 || R.all (fun y => R.all (fun z => rowDiff m y z <= 1))) = true := by decide

theorem aligned_row_flip : (List.range 512).all (fun m =>
  !ridge m 1 || !(rowDiff m 0 1 == 1 && rowDiff m 0 2 == 1) || rowDiff m 1 2 == 0) = true := by decide

def compareShifts (m j : Nat) : Nat :=
  (R.flatMap fun x => R.filter fun y => bit m ((x+j)%3) y != bit m x ((y+j)%3)).length

theorem incompatible_shift_distance : (List.range 512).all (fun m =>
  !ridge m 2 || (compareShifts m 1 == 6 && compareShifts m 2 == 6)) = true := by decide

theorem reverse_ridge_no_mono_sum_line : (List.range 512).all (fun m =>
  !ridge m 2 || R.all (fun k => split3 (bit m k 0) (bit m ((k+2)%3) 1) (bit m ((k+1)%3) 2))) = true := by decide

#print axioms plane_count
#print axioms ridge_classification
#print axioms ridge_count
#print axioms aligned_row_distances
#print axioms aligned_row_flip
#print axioms incompatible_shift_distance
#print axioms reverse_ridge_no_mono_sum_line
end PairOrientation91
