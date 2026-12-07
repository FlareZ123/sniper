import Std
open Lean.Grind
namespace AUCubicProjective89
variable {K : Type} [Field K]

-- Cross coefficient of the irregularity polynomial, using the two zero endpoints.
theorem irregular_cross (u w qu qw a b : K) :
    u*(b*qw)+w*(a*qu)-(a*u*qw+b*w*qu) = (b-a)*(u*qw-w*qu) := by grind

theorem irregular_ratios (u w qu qw a b : K)
    (hu : u ≠ 0) (hw : w ≠ 0) (hab : a ≠ b)
    (h : u*(b*qw)+w*(a*qu)-(a*u*qw+b*w*qu)=0) : qw/w=qu/u := by
  have h' := irregular_cross u w qu qw a b
  grind

-- A nonzero binary square-root coefficient obstruction has degree at most 42.
def coefficientBudget (m : Nat) : Nat := (12-m)*(m+1)
theorem coefficientBudget12 : (List.range 13).all (fun m => coefficientBudget m ≤ 42) = true := by decide

-- Exact maximum possible sum of geometric genera in the genus-count argument.
def genusBound (d m : Nat) : Nat := (d-1)*(d-2)/2 - 3*(m*(m-1)/2)
def possible (d m : Nat) : Bool := 3*(m*(m-1)/2) ≤ (d-1)*(d-2)/2

def genusStates : Nat → Nat → Nat → Nat → List Nat
| 0, left, _, mult => if left != 1 && mult + left/2 ≥ 4 then [0] else []
| r+1, left, mind, mult =>
  (List.range (left+1)).flatMap fun d =>
    if mind ≤ d then
      (List.range (d/2+1)).flatMap fun m =>
        if possible d m then
          (genusStates r (left-d) (max 2 d) (mult+m)).map (fun g => g+genusBound d m)
        else []
    else []

def maxGenus (r : Nat) : Nat := (genusStates r 12 1 0).foldl max 0
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem genusTable : (List.range 6).map (fun r => maxGenus (r+1)) = [37,27,19,12,6,1] := by decide

theorem pointBound121 : ([37,27,19,12,6,1].zipIdx).all (fun p => (p.2+1)*122+22*p.1 ≤ 936) = true := by decide

theorem margin121 : 936 < (121-22)*12-2*(121+1) := by decide
theorem margin125 (t : Nat) : 100*(125+t) < (112+t)*(112+t) := by
  simp [Nat.add_mul, Nat.mul_add]; omega
end AUCubicProjective89
#print axioms AUCubicProjective89.irregular_cross
#print axioms AUCubicProjective89.irregular_ratios
#print axioms AUCubicProjective89.coefficientBudget12
#print axioms AUCubicProjective89.genusTable
#print axioms AUCubicProjective89.pointBound121
#print axioms AUCubicProjective89.margin121
#print axioms AUCubicProjective89.margin125
