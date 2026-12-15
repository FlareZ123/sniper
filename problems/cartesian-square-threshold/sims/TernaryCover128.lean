import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace TernaryCover128

def R := [0,1,2]
def bit (m x y : Nat) : Bool := ((m / 2^(x+3*y)) % 2) == 1
def lineGood (m : Nat) : Bool :=
  R.all (fun x => !(bit m x 0 == bit m x 1 && bit m x 1 == bit m x 2)) &&
  R.all (fun y => !(bit m 0 y == bit m 1 y && bit m 1 y == bit m 2 y))
def rectangleGood (m : Nat) : Bool :=
  R.all fun x => R.all fun x' => R.all fun y => R.all fun y' =>
    x == x' || y == y' ||
    !(bit m x y == bit m x' y && bit m x y == bit m x y' && bit m x y == bit m x' y')
def good (m : Nat) := lineGood m && rectangleGood m
def row (m y : Nat) := (R.filter fun x => bit m x y).length
def col (m x : Nat) := (R.filter fun y => bit m x y).length
def ones (m : Nat) := (R.flatMap fun y => R.filter fun x => bit m x y).length

theorem plane_count : ((List.range 512).filter good).length = 84 := by decide

theorem plane_weight : (List.range 512).all (fun m =>
  !good m || (3 <= ones m && ones m <= 6)) = true := by decide

theorem minority_row_col_intersection : (List.range 512).all (fun m =>
  !good m || R.all (fun x => R.all (fun y =>
    (!(ones m == 5 && row m y == 1 && col m x == 1) || !bit m x y) &&
    (!(ones m == 4 && row m y == 2 && col m x == 2) || bit m x y)))) = true := by decide

def singletonBoth (m x y : Nat) : Bool :=
  (bit m x y != (row m y == 2)) && (bit m x y != (col m x == 2))
def jointSingletons (m : Nat) : Nat :=
  (R.flatMap fun y => R.filter fun x => singletonBoth m x y).length
def jointSingletonOnes (m : Nat) : Nat :=
  (R.flatMap fun y => R.filter fun x => singletonBoth m x y && bit m x y).length

theorem joint_singleton_count : (List.range 512).all (fun m =>
  !good m || jointSingletons m == (if ones m == 3 || ones m == 6 then 3 else 1)) = true := by decide
theorem joint_singleton_sign : (List.range 512).all (fun m =>
  !good m || 2*jointSingletonOnes m + 2*ones m == jointSingletons m + 9) = true := by decide

theorem cover_moment_slack (z : Nat) (_h1 : 1 <= z) (h2 : z <= 10) :
  z * (z-1) <= 10 * (z-1) := by
  exact Nat.mul_le_mul_right (z-1) h2

theorem cover_moment_equality (z : Nat) (h1 : 1 <= z) (h2 : z <= 10)
    (he : z * (z-1) = 10 * (z-1)) : z = 1 ∨ z = 10 := by
  by_cases h : z = 1
  · exact Or.inl h
  · apply Or.inr
    have hp : 0 < z-1 := by omega
    by_cases hn : z = 10
    · exact hn
    · have hlt : z < 10 := by omega
      have hc := Nat.mul_lt_mul_of_pos_right hlt hp
      omega

theorem positive_count (k : Int) (h : 3 = 7 - 2*k) : k = 2 := by omega

#print axioms plane_count
#print axioms plane_weight
#print axioms minority_row_col_intersection
#print axioms joint_singleton_count
#print axioms joint_singleton_sign
#print axioms cover_moment_slack
#print axioms cover_moment_equality
#print axioms positive_count
end TernaryCover128
