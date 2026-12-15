import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 4000000

namespace ChuDensityDirector
def periodic (left : Bool) (x : Nat) : Bool :=
  if x < 8 then
    (if left then [0,1,6] else [0,1,5,7]).contains x
  else [0,1,2,5].contains ((x-8)%8)

def fringe (left first : Bool) : List Nat :=
  (List.range 32).filter (fun x => periodic left x == first)

def sumList (A B : List Nat) : List Nat :=
  A.flatMap (fun x => B.map (fun y => x+y))

def missing (n : Nat) (A B : List Nat) : List Nat :=
  (List.range n).filter (fun x => !(sumList A B).contains x)

theorem firstLeft : missing 32 (fringe true true) (fringe true true) = [3,4,5] := by decide
theorem firstRight : missing 32 (fringe false true) (fringe false true) = [3,4] := by decide
theorem firstCross : missing 32 (fringe true true) (fringe false true) = [3,4,12] := by decide
theorem secondLeft : missing 32 (fringe true false) (fringe true false) = [0,1,2,3] := by decide
theorem secondRight : missing 32 (fringe false false) (fringe false false) = [0,1,2,3,11] := by decide
theorem secondCross : missing 32 (fringe true false) (fringe false false) = [0,1,2,3,12] := by decide

def cyclicMissing (A : List Nat) : List Nat :=
  (List.range 8).filter (fun x => !((sumList A A).map (fun y => y%8)).contains x)

theorem periodFirst : cyclicMissing [0,1,2,5] = [] := by decide
theorem periodSecond : cyclicMissing [3,4,6,7] = [] := by decide
theorem newLeft : missing 7 [0,1,2,4] [0,1,2,4] = [] := by decide
theorem newRight : missing 7 [0,1,3] [0,1,3] = [5] := by decide
theorem newCross : missing 7 [0,1,2,4] [0,1,3] = [6] := by decide

theorem remainingPairs (L : Nat) : L/2 - L/4 >= L/4 := by omega
theorem periodTailStart (M t : Nat) (hm : M % 8 = 0) (ht : t >= 3*M) :
    (t-2*M+1)/4 >= M/4 := by omega
theorem oldSeedDensity (M : Nat) (h : M >= 48) : (M-24)/2 >= M/4 := by omega
theorem earlyTargetCount (M : Nat) (h : M >= 48) : M+15 <= 2*M := by omega

#print axioms firstLeft
#print axioms firstRight
#print axioms firstCross
#print axioms secondLeft
#print axioms secondRight
#print axioms secondCross
#print axioms periodFirst
#print axioms periodSecond
#print axioms newLeft
#print axioms newRight
#print axioms newCross
#print axioms remainingPairs
#print axioms periodTailStart
#print axioms oldSeedDensity
#print axioms earlyTargetCount
end ChuDensityDirector
