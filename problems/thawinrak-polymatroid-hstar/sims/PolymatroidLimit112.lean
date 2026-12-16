import Std

/-! Exact arithmetic for the limiting rank-two independence-polytope
h*-polynomial. The analytic passage to the limit is in the manuscript. -/
namespace PolymatroidLimit112
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

-- All denominators (27+j+i)! (j-i)! for j<=50, i<=min(2,j)
-- divide D. We check the exact division as part of the certificate.
def D : Nat := fac 79 * fac 50

def denom (j i : Nat) : Nat := fac (27+j+i) * fac (j-i)

def indices : List (Nat × Nat) := (List.range 51).flatMap (fun j => (List.range (min 2 j + 1)).map (fun i => (j,i)))

theorem exact_denominators : indices.all (fun ji => D % denom ji.1 ji.2 == 0) = true := by decide +kernel

def weight (k j : Nat) : Nat := if k=0 then 1 else if k=1 then j else j*(j-1)

def scaledPartial (k : Nat) : Int := indices.foldl (fun s ji =>
  let j := ji.1
  let i := ji.2
  s + (Int.ofNat (fac 27 * (D / denom j i) * weight k j)) * (-292 : Int)^j) 0

-- Scaled partial sums for F, zF', z^2F'' at z=-292.
-- All inequalities have large margins relative to the 50-term tail.
theorem partial_bounds :
  10^10 * scaledPartial 0 > 38 * (Int.ofNat D) ∧
  10^7 * scaledPartial 1 > -2 * (Int.ofNat D) ∧
  10^7 * scaledPartial 1 < 2 * (Int.ofNat D) ∧
  10^6 * scaledPartial 2 > 57 * (Int.ofNat D) := by decide +kernel

-- For each i=0,1,2, the successive absolute terms for j>=51
-- have ratio 292/((28+j+i)*(j+1-i)) <= 292/(79*50).
-- For a j^2 weight, its successive ratio is <= (52/51)^2.
theorem geometric_ratio : 2*292*52^2 < 79*50*51^2 := by decide

-- 2 times the sum of the three j=51 absolute terms, weighted by 51^2,
-- is < 10^-20. Exact common denominator is 80!*51!.
def E : Nat := fac 80 * fac 51

theorem tail_denominators : (List.range 3).all (fun i => E % denom 51 i == 0) = true := by decide +kernel

def scaledTail : Nat := 2*51^2*292^51*fac 27*((List.range 3).foldl (fun s i => s + E/denom 51 i) 0)

theorem tail_bound : 10^20 * scaledTail < E := by decide +kernel

-- After allowing the 10^-20 error, F>3*10^-9, |zF'|<3*10^-7,
-- and z^2F''>5*10^-5. Their bounds imply negative Laguerre determinant.
theorem separated_bounds :
  38*10^10 - 1 > 3*10^11 ∧
  2*10^13 + 1 < 3*10^13 ∧
  57*10^14 - 1 > 5*10^15 ∧
  3^2 < 3*5 := by decide

#print axioms exact_denominators
#print axioms partial_bounds
#print axioms geometric_ratio
#print axioms tail_denominators
#print axioms tail_bound
#print axioms separated_bounds
end PolymatroidLimit112
