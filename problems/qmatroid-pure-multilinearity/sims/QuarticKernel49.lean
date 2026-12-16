import Std
open Lean.Grind

namespace QuarticKernel49
set_option maxRecDepth 4096
set_option maxHeartbeats 0

-- GF(16), modulus X^4+X+1, represented by polynomial bits.
def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, r => r
  | n+1, x, y, r =>
    let r' := if y % 2 = 1 then r ^^^ x else r
    let x' := if x*2 >= 16 then (x*2) ^^^ 19 else x*2
    mulAux n x' (y/2) r'
def mul (a b : Nat) : Nat := mulAux 4 a b 0
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def norm (a : Nat) : Nat := pow a 5

theorem alphaConjugate : pow 2 4 = 3 := by decide
theorem betaSquare : mul 6 6 = 7 := by decide
theorem betaCube : pow 6 3 = 1 := by decide
theorem normH : ([1,2,3] : List Nat).map norm = [1,6,6] := by decide
theorem normFiberSizes : ([1,6,7] : List Nat).map
    (fun s => ((List.range 16).filter (fun x => norm x == s)).length) = [5,5,5] := by decide
-- For every scalar k != 0, some nonzero t,h in H give equal norms kt,h.
theorem swappedNorm : ((List.range 16).drop 1).all (fun k =>
    ([1,2,3] : List Nat).any (fun t =>
      ([1,2,3] : List Nat).any (fun h => norm (mul k t) == norm h))) = true := by decide
-- Incidence contradiction, for each possible dimension of scalar alignment.
theorem alignmentCount : ([1,2,3] : List Nat).all (fun s =>
  17 * (2^(4-s)-1) > 2 * (2^(6-s)-1)) = true := by decide
-- Cubic: 17 nonzero binary labels, each annihilated by 3 of 7 functionals.
def bitDot (x y : Nat) : Nat := ((x &&& y)%2 + ((x &&& y)/2)%2 + ((x &&& y)/4)%2)%2
theorem annihilatorCounts : ((List.range 8).drop 1).all (fun x =>
    (((List.range 8).drop 1).filter (fun y => bitDot x y == 0)).length == 3) = true := by decide
theorem cubicCount : 17*3 > 7*7 := by decide
-- Five isotropic directions, at most two points on conic and one nucleus.
-- At most three removed conic points cannot destroy eight disjoint secants.
theorem conicDirectionCount : 5 > 2+1 := by decide
theorem conicSecantCount : 8 > 2+1 := by decide

#print axioms alphaConjugate
#print axioms betaSquare
#print axioms betaCube
#print axioms normH
#print axioms normFiberSizes
#print axioms swappedNorm
#print axioms alignmentCount
#print axioms annihilatorCounts
#print axioms cubicCount
#print axioms conicDirectionCount
#print axioms conicSecantCount
end QuarticKernel49
