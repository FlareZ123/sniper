import Std

namespace FiveLeaf69

-- N1,N2,N3,M1,M2,M3 as explicit rooted five-leaf clades.
def clade (i : Fin 6) : List Nat :=
  match i.val with
  | 0 => [1,2]
  | 1 => [3,4]
  | 2 => [1,2,3,4]
  | 3 => [3,5]
  | 4 => [1,5]
  | _ => [1,3]

def subset (a b : List Nat) : Bool := a.all (fun x => b.contains x)
def disjoint (a b : List Nat) : Bool := a.all (fun x => !(b.contains x))
def compatible (i j : Fin 6) : Bool :=
  subset (clade i) (clade j) || subset (clade j) (clade i) || disjoint (clade i) (clade j)

def desired (i j : Fin 6) : Bool :=
  decide (i = j ∨ (i.val < 3 ∧ j.val < 3) ∨ i.val + 3 = j.val ∨ j.val + 3 = i.val)

theorem exactCompatibility : ∀ i j : Fin 6, compatible i j = desired i j := by decide +kernel
theorem distinctClades : ∀ i j : Fin 6, clade i = clade j → i = j := by decide +kernel

-- Rational instance of the all-positive-v analytic construction. The pair
-- norms are integral (the Euler brick 44,117,240); all lengths can be scaled
-- by 10296 to integers. These declarations certify the exact finite data,
-- not CAT(0) geometry, the Cauchy--Schwarz step, or the projection theorem.
def v (i : Fin 3) : Rat := if i.val = 0 then 44 else if i.val = 1 then 117 else 240
def r (i : Fin 3) : Rat := if i.val = 0 then 267 else if i.val = 1 then 244 else 125
def U (i : Fin 3) : Rat := if i.val = 0 then 72257/22 else if i.val = 1 then 132761/117 else 8885/24
def S : Rat := 73225
def wt (i : Fin 3) : Rat := v i * v i / S

theorem positiveData : ∀ i : Fin 3, 0 < v i ∧ 0 < r i ∧ 0 < U i ∧ 0 < wt i := by decide +kernel
theorem squareNorm : v 0 * v 0 + v 1 * v 1 + v 2 * v 2 = S := by decide +kernel
theorem pairNorm : ∀ i : Fin 3, r i * r i = S - v i * v i := by decide +kernel
theorem equalBarrier : ∀ i : Fin 3, v i * U i - r i * r i = S := by decide +kernel
theorem weightsSum : wt 0 + wt 1 + wt 2 = 1 := by decide +kernel
theorem weightedNormal : ∀ i : Fin 3, wt i * U i - v i * (1 - wt i) = v i := by decide +kernel
theorem positiveMidpoint : ∀ i j : Fin 3, i ≠ j → r j < U i := by decide +kernel
theorem strictMidpoint : ∀ i j : Fin 3, i ≠ j →
    2*S < v i*(U i-r j)+v j*(U j-r i) := by decide +kernel
theorem scaledIntegral :
    10296 * U 0 = 33816276 ∧ 10296 * U 1 = 11682968 ∧ 10296 * U 2 = 3811665 := by decide +kernel

#print axioms exactCompatibility
#print axioms distinctClades
#print axioms positiveData
#print axioms squareNorm
#print axioms pairNorm
#print axioms equalBarrier
#print axioms weightsSum
#print axioms weightedNormal
#print axioms positiveMidpoint
#print axioms strictMidpoint
#print axioms scaledIntegral

end FiveLeaf69
