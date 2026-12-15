import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 8000000
namespace ChuSharedDilation68

def leftPrefix : List Nat := [2,3,5,6,7,8,10,13,16,17,22,33,34,35,37,38]
def rightPrefix : List Nat := [1,3,4,6,7,8,12,17,20,31,33,36,37,39]
def first (left : Bool) (x : Nat) : Bool :=
  if x < 40 then (if left then leftPrefix else rightPrefix).contains x
  else [0,1,2,5].contains (x%8)
def fringe (left color : Bool) : List Nat :=
  (List.range 87).filter (fun x => first left x == color)
def sumList (A B : List Nat) : List Nat :=
  A.flatMap (fun x => B.map (fun y => x+y))
def missing (A B : List Nat) : List Nat :=
  let sums := sumList A B
  (List.range 87).filter (fun x => !sums.contains x)
def erosion (h : List Nat) : Nat :=
  (h.filter (fun t => t==0 || h.contains (t-1))).length
theorem firstLeft : missing (fringe true true) (fringe true true) = [0,1,2,3,31] := by decide
theorem firstRight : missing (fringe false true) (fringe false true) = [0,1,3,17,22,30,31,33] := by decide
theorem firstCross : missing (fringe true true) (fringe false true) = [0,1,2,31,32] := by decide
theorem secondLeft : missing (fringe true false) (fringe true false) = [3,6,7,17] := by decide
theorem secondRight : missing (fringe false false) (fringe false false) = [1,3,6,8] := by decide
theorem secondCross : missing (fringe true false) (fringe false false) = [7,8] := by decide
def cyclicMissing (A : List Nat) : List Nat :=
  (List.range 8).filter (fun x => !((sumList A A).map (fun y => y%8)).contains x)
theorem cyclicFirst : cyclicMissing [0,1,2,5] = [] := by decide
theorem cyclicSecond : cyclicMissing [3,4,6,7] = [] := by decide
theorem erosionFirst : [erosion [0,1,2,3,31],erosion [0,1,3,17,22,30,31,33],erosion [0,1,2,31,32]] = [4,3,4] := by decide
theorem erosionSecond : [erosion [3,6,7,17],erosion [1,3,6,8],erosion [7,8]] = [1,0,1] := by decide
theorem excessFirst (M : Nat) (h : 5 <= M) :
    2*((M-1)*4+5) = ((M-1)*4+5)+((M-1)*3+8)+(M-4) := by omega
theorem excessSecond (M : Nat) (h : 5 <= M) :
    2*((M-1)+2) = ((M-1)+4)+4+(M-5) := by omega
theorem sufficientBudget (M l r : Nat) (hm : 11 <= M) (hl : 4*l <= M) (hr : 4*r <= M) :
    5+l+r < M := by omega
theorem middlePartner (B N s x : Nat) (hs : s <= N) (hx : B <= x) (hx' : x <= s-B) :
    x <= N-B ∧ B <= s-x ∧ s-x <= N-B := by omega
#print axioms firstLeft
#print axioms firstRight
#print axioms firstCross
#print axioms secondLeft
#print axioms secondRight
#print axioms secondCross
#print axioms cyclicFirst
#print axioms cyclicSecond
#print axioms erosionFirst
#print axioms erosionSecond
#print axioms excessFirst
#print axioms excessSecond
#print axioms sufficientBudget
#print axioms middlePartner
end ChuSharedDilation68
