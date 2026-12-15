import Std.Tactic

/- Exact rational algebra and finite normalization checks for the small-window
   visibility law. Gaussian regression, the area formula, asymptotics, and the
   analytic integral evaluations remain in the accompanying manuscript. -/
namespace VisibilityFold81

def cubic (r s x : Rat) : Rat := x^3/3-(r+s)*x^2/2+r*s*x

theorem criticalFactorRight (r s x : Rat) :
    6*(cubic r s x-cubic r s s)=(x-s)^2*(2*x+s-3*r) := by
  unfold cubic
  grind

theorem criticalFactorLeft (r s x : Rat) :
    6*(cubic r s x-cubic r s r)=(x-r)^2*(2*x+r-3*s) := by
  unfold cubic
  grind

theorem centeredCubic (r s z : Rat) :
    cubic r s (s+z)-cubic r s s=(s-r)*z^2/2+z^3/3 := by
  unfold cubic
  grind

theorem matchedFactor (d v w : Rat) :
    3*d*(v^2-w^2)-2*(v^3+w^3)=(v+w)*(3*d*(v-w)-2*(v^2-v*w+w^2)) := by
  grind

theorem secondMatchedRoot (r s v w p : Rat)
    (h : p+(s-v)+(s+w)=3*(r+s)/2) :
    p=r-(s-r)/2+v-w := by grind

theorem twoFoldJacobian (c r s : Rat) :
    (c*r)*(-c)-(c*s)*(-c)=c^2*(s-r) := by grind

theorem endpointCubicCoefficient (b n K : Rat) (h : K=n+b) :
    -b/8-n/24+b/12= -K/24 := by grind

theorem pairDensityCoefficient (b n K : Rat) (h : K=n+b) :
    K/72-n/24-b/24= -K/36 := by grind

theorem meanCoefficient (k am bt aa : Rat) :
    (1/2 : Rat)*(-k/36/12+am/6*(-1/24)+(am/2+2*bt)*(-1/24)+2*aa/48)
      -k/864 = -k/432-am/72-bt/24+aa/48 := by grind

theorem doubleFoldConstants :
    (3/2 : Rat)*(7/162+8/162)=5/36 ∧
    (1/2 : Rat)*(1/9-7/72)+7/144=1/18 := by decide +kernel

def insertEverywhere (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y::ys => (x::y::ys)::(insertEverywhere x ys).map (List.cons y)

def permutations : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => (permutations xs).flatMap (insertEverywhere x)

def inversions : List Nat → Nat
  | [] => 0
  | x::xs => (xs.filter (fun y => y<x)).length+inversions xs

def cumulativeProduct : Nat → List Nat → Nat
  | _, [] => 1
  | s,x::xs => (s+x)*cumulativeProduct (s+x) xs

def orderedVandermondeIntegral (k : Nat) : Rat :=
  ((permutations ((List.range k).map (·+1))).map
    (fun p => (if inversions p % 2 = 0 then (1:Rat) else -1) /
      (cumulativeProduct 0 p : Rat))).sum

set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem normalizer1 : orderedVandermondeIntegral 1 = 1 := by decide +kernel
theorem normalizer2 : orderedVandermondeIntegral 2 = 1/6 := by decide +kernel
theorem normalizer3 : orderedVandermondeIntegral 3 = 1/180 := by decide +kernel
theorem normalizer4 : orderedVandermondeIntegral 4 = 1/25200 := by decide +kernel
theorem normalizer5 : orderedVandermondeIntegral 5 = 1/15876000 := by decide +kernel

#print axioms criticalFactorRight
#print axioms criticalFactorLeft
#print axioms centeredCubic
#print axioms matchedFactor
#print axioms secondMatchedRoot
#print axioms twoFoldJacobian
#print axioms endpointCubicCoefficient
#print axioms pairDensityCoefficient
#print axioms meanCoefficient
#print axioms doubleFoldConstants
#print axioms normalizer1
#print axioms normalizer2
#print axioms normalizer3
#print axioms normalizer4
#print axioms normalizer5

end VisibilityFold81
