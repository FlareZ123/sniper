import Std

namespace MSTD10Classes118

def classes : List (List Nat) := [
  [0, 1, 2, 3, 6, 11, 12, 14, 15, 16],
  [0, 1, 2, 4, 5, 9, 12, 13, 14, 16],
  [0, 1, 2, 4, 7, 8, 9, 13, 15, 16],
  [0, 1, 2, 5, 7, 8, 9, 13, 14, 16],
  [0, 1, 3, 4, 5, 8, 12, 13, 15, 16],
  [0, 1, 2, 4, 5, 9, 12, 14, 16, 17],
  [0, 1, 2, 4, 7, 11, 13, 14, 16, 17],
  [0, 1, 2, 4, 9, 12, 13, 14, 16, 17],
  [0, 1, 2, 5, 7, 11, 12, 14, 16, 17],
  [0, 1, 2, 4, 5, 9, 13, 16, 17, 18],
  [0, 1, 2, 4, 7, 11, 13, 16, 17, 18],
  [0, 1, 2, 5, 8, 10, 14, 15, 17, 18],
  [0, 1, 3, 7, 8, 11, 13, 14, 15, 18],
  [0, 2, 3, 4, 5, 9, 14, 15, 16, 18],
  [0, 2, 3, 4, 7, 9, 11, 15, 16, 18],
  [0, 1, 2, 5, 9, 11, 15, 16, 18, 19],
  [0, 2, 3, 4, 8, 13, 14, 16, 17, 19],
  [0, 2, 3, 4, 9, 10, 12, 16, 17, 19],
  [0, 2, 3, 7, 9, 12, 13, 14, 16, 19],
  [0, 1, 2, 7, 8, 10, 13, 18, 19, 20],
  [0, 2, 3, 4, 7, 11, 15, 16, 18, 20],
  [0, 2, 4, 5, 6, 9, 15, 16, 18, 20],
  [0, 3, 4, 5, 7, 10, 14, 16, 17, 21],
  [0, 1, 2, 7, 10, 12, 13, 15, 21, 22],
  [0, 1, 4, 8, 9, 11, 13, 18, 21, 22],
  [0, 2, 3, 4, 7, 11, 15, 19, 20, 22],
  [0, 2, 4, 5, 6, 11, 17, 18, 20, 22],
  [0, 3, 4, 5, 6, 11, 17, 18, 19, 22],
  [0, 3, 6, 7, 10, 11, 15, 16, 19, 22],
  [0, 4, 6, 7, 8, 10, 16, 17, 19, 23],
  [0, 2, 5, 10, 11, 12, 13, 19, 22, 24],
  [0, 2, 7, 10, 11, 12, 14, 15, 22, 24],
  [0, 3, 5, 10, 11, 12, 13, 19, 21, 24],
  [0, 1, 6, 9, 12, 13, 17, 20, 25, 26],
  [0, 4, 7, 8, 12, 13, 18, 19, 22, 26],
  [0, 5, 6, 9, 10, 14, 17, 20, 21, 26],
  [0, 5, 6, 9, 12, 13, 17, 20, 21, 26],
  [0, 3, 6, 12, 13, 14, 15, 22, 25, 28],
  [0, 4, 5, 10, 11, 14, 17, 23, 24, 28],
  [0, 6, 7, 9, 12, 14, 19, 21, 22, 28],
  [0, 4, 6, 7, 8, 15, 23, 24, 26, 30],
  [0, 6, 7, 10, 14, 15, 20, 23, 24, 30],
  [0, 3, 7, 14, 16, 17, 18, 27, 31, 34],
  [0, 4, 7, 14, 16, 17, 18, 27, 30, 34]]

def sums (a : List Nat) : List Nat := (a.flatMap fun x => a.map fun y => x+y).eraseDups

def differences (a : List Nat) : List Int := (a.flatMap fun (x : Nat) => a.map fun (y : Nat) => (x:Int)-(y:Int)).eraseDups

def span (a : List Nat) : Nat := a.getLastD 0

def reflect (a : List Nat) : List Nat := a.reverse.map fun x => span a - x

def good (a : List Nat) : Bool :=
  decide (a.length=10) && decide (a.head?=some 0) &&
  decide (a.Pairwise (· < ·)) && decide (a.foldl Nat.gcd 0=1) &&
  decide ((sums a).length > (differences a).length) &&
  decide (a < reflect a)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_witnesses_valid : classes.all good = true := by decide

theorem class_count : classes.length=44 := by decide

theorem unique_canonical_classes : classes.eraseDups.length=44 := by decide

def histogram : List (Nat × Nat) :=
  ((classes.map span).eraseDups).map fun d => (d,(classes.filter fun a => span a == d).length)

theorem exact_histogram : histogram = [(16,5),(17,4),(18,6),(19,4),(20,3),(21,1),(22,6),(23,1),(24,3),(26,4),(28,3),(30,2),(34,2)] := by decide

#print axioms all_witnesses_valid
#print axioms class_count
#print axioms unique_canonical_classes
#print axioms exact_histogram
end MSTD10Classes118
