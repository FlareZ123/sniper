import Std
import Lean

namespace GohCritical44

-- Index-two quasi-periodic critical-pair cases.
theorem indexTwoSameIdentity (j b : Int) :
  (68*b-(13*j+17))^2 + (103*j^2-714*j-289) =
  136*(34*b^2-(13*j+17)*b+2*j^2-2*j) := by grind
theorem indexTwoOppIdentity (j b : Int) :
  (34*b-(13*j+17))^2 + (103*j^2-442*j-289) =
  68*(17*b^2-(13*j+17)*b+4*j^2) := by grind

private theorem jSquare (j : Int) (hj : 17 ≤ j) : 17*j ≤ j^2 := by
  rw [Int.pow_succ, Int.pow_one]
  exact Int.mul_le_mul_of_nonneg_right hj (by omega)
theorem indexTwoSamePositive (j b : Int) (hj : 17 ≤ j) :
  0 < 34*b^2-(13*j+17)*b+2*j^2-2*j := by
  have h := indexTwoSameIdentity j b
  have hs : 0 ≤ (68*b-(13*j+17))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := jSquare j hj
  omega
theorem indexTwoOppPositive (j b : Int) (hj : 17 ≤ j) :
  0 < 17*b^2-(13*j+17)*b+4*j^2 := by
  have h := indexTwoOppIdentity j b
  have hs : 0 ≤ (34*b-(13*j+17))^2 := Int.pow_nonneg_of_even (by decide)
  have hj2 := jSquare j hj
  omega
theorem indexTwoSameBound (j b : Int) (hj : 17 ≤ j) :
  17*b*(j-2*b+1) < 2*j*(j+2*b-1) := by
  have h := indexTwoSamePositive j b hj
  grind
theorem indexTwoOppBound (j b : Int) (hj : 17 ≤ j) :
  17*b*(j-b+1) < 4*j*(j+b) := by
  have h := indexTwoOppPositive j b hj
  grind

end GohCritical44
#print axioms GohCritical44.indexTwoSameIdentity
#print axioms GohCritical44.indexTwoOppIdentity
#print axioms GohCritical44.indexTwoSamePositive
#print axioms GohCritical44.indexTwoOppPositive
#print axioms GohCritical44.indexTwoSameBound
#print axioms GohCritical44.indexTwoOppBound

namespace GohGrowth44

-- Completing squares for the high-growth endpoint.
theorem highIdentity (q s : Int) :
  (68*s-(48*q-17))^2 + (8*q^2-680*q-289) =
  136*(34*s^2-(48*q-17)*s+17*q^2-17*q) := by grind
theorem highEndpoint (q s : Int) (hq : 86 ≤ q) :
  17*(q-s)*(2*s-q+1) < 3*q*s := by
  have h := highIdentity q s
  have hs : 0 ≤ (68*s-(48*q-17))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 : 86*q ≤ q^2 := by
    rw [Int.pow_succ,Int.pow_one]
    exact Int.mul_le_mul_of_nonneg_right hq (by omega)
  have hp : 0 < 34*s^2-(48*q-17)*s+17*q^2-17*q := by omega
  grind

theorem lowIdentity (q s : Int) :
  (102*s-(83*q-17))^2 + (47*q^2-646*q-289) =
  204*(51*s^2-(83*q-17)*s+34*q^2-17*q) := by grind
theorem lowEndpoint (q s : Int) (hq : 86 ≤ q) :
  17*(q-s)*(3*s-2*q+1) < 2*q*s := by
  have h := lowIdentity q s
  have hs : 0 ≤ (102*s-(83*q-17))^2 := Int.pow_nonneg_of_even (by decide)
  have hq2 : 86*q ≤ q^2 := by
    rw [Int.pow_succ,Int.pow_one]
    exact Int.mul_le_mul_of_nonneg_right hq (by omega)
  have hp : 0 < 51*s^2-(83*q-17)*s+34*q^2-17*q := by omega
  grind

def ceilDiv (a b : Nat) := (a+b-1)/b

def profilesAt (q : Nat) : List (Nat × Nat × Nat × Nat × Nat) :=
  if q ≥ 3 && q % 4 != 0 && q.gcd 15015 == 1 then
    (List.range (q/2+1)).flatMap fun b =>
      if b ≥ 1 && 2*b<q && 17*b>q then
        let cmin := max 2 (ceilDiv (2*q*b) (17*b-q)+1)
        let cmax := 17*b*q/(q+17*b)-2*b+1
        (List.range (cmax+1-cmin)).flatMap fun ci =>
          let c := cmin+ci
          let s0 := 2*b+c-1
          let smin := max s0 (min (3*b+c-2) (ceilDiv (17*b*(2*b+c-2)) (17*b-q)))
          let smax := min (17*b*(c-1)/q) (17*b*q/(q+17*b))
          (List.range (smax+1-smin)).map fun si =>
            let s := smin+si
            (q,b,c,s,ceilDiv (q*s) (17*b))
      else []
  else []

def profiles : List (Nat × Nat × Nat × Nat × Nat) :=
  (List.range 86).flatMap profilesAt

def K (q c : Nat) : Nat :=
  (List.range (q+1)).foldl (fun acc j =>
    if j>0 && q%j==0 then min acc ((2*ceilDiv c j-1)*j) else acc) q

def remaining : List (Nat × Nat × Nat × Nat × Nat) :=
  profiles.filter fun (q,b,c,s,t) =>
    (K q c-1)*(2*t-(q-s)) ≤ c*(c-1)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finiteCount : profiles.length = 29 := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem finiteRemaining : remaining = [(17,2,6,10,5)] := by decide

end GohGrowth44
#print axioms GohGrowth44.highEndpoint
#print axioms GohGrowth44.lowEndpoint
#print axioms GohGrowth44.finiteCount
#print axioms GohGrowth44.finiteRemaining
