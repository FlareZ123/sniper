import Std

namespace MinimalRays69

-- N1,N2,N3,M1,M2 are the five clades of the induced bull graph.
def clade (i : Fin 5) : List Nat :=
  match i.val with
  | 0 => [1,2]
  | 1 => [3,4]
  | 2 => [1,2,3,4]
  | 3 => [3,5]
  | _ => [1,5]

def subset (a b : List Nat) : Bool := a.all (fun x => b.contains x)
def disjoint (a b : List Nat) : Bool := a.all (fun x => !(b.contains x))
def compatible (i j : Fin 5) : Bool :=
  subset (clade i) (clade j) || subset (clade j) (clade i) || disjoint (clade i) (clade j)
def desired (i j : Fin 5) : Bool :=
  decide (i = j ∨ (i.val < 3 ∧ j.val < 3) ∨ i.val + 3 = j.val ∨ j.val + 3 = i.val)

theorem exactCompatibility : ∀ i j : Fin 5, compatible i j = desired i j := by decide +kernel
theorem distinctClades : ∀ i j : Fin 5, clade i = clade j → i = j := by decide +kernel

-- Busemann direction (4,4,3), page anchors (2,1), central anchor (0,0,1).
-- Weighted mean q=(12,12,9)/41 for lambda=(10,10,21)/41.
-- These are exact rational certificates, not a formalization of CAT(0) geometry.
def qx : Rat := 12/41
def qz : Rat := 9/41
def l : Rat := 10/41
def m : Rat := 21/41

theorem directionNorm : (4 : Rat)*4 + 3*3 = 5*5 := by decide +kernel
theorem equalBarrier : (-4 : Rat)*2+5 = -3 ∧ (-3 : Rat)*1 = -3 := by decide +kernel
theorem midpointGap : (-4 : Rat)*(1/2)-4*(1/2) < -3 ∧ (-4 : Rat)*1 < -3 := by decide +kernel
theorem weightCheck : 0 < l ∧ 0 < m ∧ 2*l+m = 1 := by decide +kernel
theorem weightedNormal : 2*l-l*(4/5) = qx ∧ m-2*l*(3/5) = qz := by decide +kernel
theorem positiveMean : 0 < qx ∧ 0 < qz ∧ 8*qx+3*qz=3 := by decide +kernel
theorem radialMean : qx*qx+qz*qz = (15/41 : Rat)*(15/41) := by decide +kernel
theorem crossingAxis : (41/56 : Rat)*qx+(15/56)*2=3/4 ∧
    (41/56 : Rat)*(15/41)=(15/56)*1 := by decide +kernel

-- Universal arithmetic behind the common-spine crossing lemma. The three
-- coefficients of original crossover, spine point x and spine point y sum
-- to the common denominator alpha*r+beta*s.
theorem spineWeights (a b r s : Rat) :
    a*b*(r+s)+b*s*(1-a)+a*r*(1-b)=a*r+b*s := by grind
theorem spineNumerator (a b r s p q k h : Rat) :
    b*s*(a*p+(1-a)*k)+a*r*(b*q+(1-b)*h) =
      a*b*(s*p+r*q)+b*s*(1-a)*k+a*r*(1-b)*h := by grind

#print axioms exactCompatibility
#print axioms distinctClades
#print axioms directionNorm
#print axioms equalBarrier
#print axioms midpointGap
#print axioms weightCheck
#print axioms weightedNormal
#print axioms positiveMean
#print axioms radialMean
#print axioms crossingAxis
#print axioms spineWeights
#print axioms spineNumerator
end MinimalRays69
