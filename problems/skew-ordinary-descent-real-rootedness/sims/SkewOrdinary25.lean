import Std

namespace SkewOrdinary25

-- All coefficient vectors have nine entries (degrees 0 through 8).
abbrev Poly := List Nat
abbrev Pair := Poly × Poly

def zero : Poly := List.replicate 9 0
def one : Poly := 1 :: List.replicate 8 0

def plus (p q : Poly) : Poly := List.zipWith (· + ·) p q
def timesT (p : Poly) : Poly := 0 :: p.take 8

def pairZero : Pair := (zero, zero)

-- A(i,j) and B(i,j) count valid prefixes ending in the respective row.
-- At (0,0) the B entry is the empty-prefix sentinel, so the first A/B
-- contributes no descent. An AB transition contributes one ordinary descent.
def buildRow (i : Nat) (prev : List Pair) : List Pair :=
  ((List.range 9).foldl (fun row j =>
    let entry :=
      if j > i + 6 then pairZero
      else if i == 0 && j == 0 then (zero, one)
      else
        let above := prev[j]?.getD pairZero
        let left := row.headD pairZero
        (if i == 0 then zero else plus above.1 above.2,
         if j == 0 then zero else plus left.2 (timesT left.1))
    entry :: row) []).reverse

def finalPair : Pair :=
  let row := (List.range 10).foldl (fun prev i => buildRow i prev) []
  row[8]?.getD pairZero

def ordinaryCoeffs : Poly := plus finalPair.1 finalPair.2

-- Independent binomial formula: all binary words minus the 17 forbidden
-- words, classified as one with no AB and sixteen with exactly one AB.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def formulaCoeffs : Poly := (List.range 9).map fun k =>
  choose 9 k * choose 8 k - choose 16 k * choose 1 k

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem dp_coefficients : ordinaryCoeffs = [0,56,1008,4704,8820,7056,2352,288,9] := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem binomial_coefficients : formulaCoeffs = ordinaryCoeffs := by decide

def stripped : List Int := ordinaryCoeffs.tail.map Int.ofNat

-- With degree 7 and x=-5/12, calculate 12^(7-r) P^(r)(x)
-- by exact signed integer sums (r=0,1,2).
def falling (j r : Nat) : Nat := (List.range r).foldl (fun p h => p * (j-h)) 1
def jet (r : Nat) : Int := (List.range 8).foldl (fun sum j =>
  if j < r then sum else sum + stripped[j]?.getD 0 * Int.ofNat (falling j r) * (-5 : Int)^(j-r) * (12 : Int)^(7-j)) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_jet : jet 0 = -26198037 ∧ jet 1 = -80121033 ∧ jet 2 = -271004994 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_negative_laguerre : jet 1 * jet 1 - jet 0 * jet 2 = -680418931009689 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem violates_laguerre : jet 1 * jet 1 < jet 0 * jet 2 := by decide

#print axioms dp_coefficients
#print axioms binomial_coefficients
#print axioms exact_jet
#print axioms exact_negative_laguerre
#print axioms violates_laguerre

end SkewOrdinary25
