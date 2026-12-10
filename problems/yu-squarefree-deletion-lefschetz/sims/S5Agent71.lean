import Std

namespace S5Agent71
set_option maxRecDepth 10000
set_option maxHeartbeats 0

def sign (i : Nat) : Int := if i < 6 then 1 else -1

def pair (d : Nat) : List Nat :=
  ((List.range 12).filter fun i => i != d && sign i == sign d).take 2

def smallRest (d h a : Nat) : List Nat :=
  (List.range 12).filter fun i => i != d && i != h && i != a

-- Coefficient divided by the common nonzero factor 7! * 2!.
-- The omitted variables d,h are distinct. If a is not omitted,
-- the other nine positions receive seven u-factors and two v-factors.
def part (d h a : Nat) : Int :=
  if a == d || a == h then 0 else
    let xs := smallRest d h a
    xs.foldl (fun s i => xs.foldl (fun s j =>
      if i < j then s + sign i * sign j else s) s) 0

def coeff (d h : Nat) : Int :=
  part d h (pair d)[0]! - part d h (pair d)[1]!

def validOmissions : List (Nat × Nat) :=
  (List.range 12).flatMap fun d =>
    ((List.range 12).filter (· != d)).map fun h => (d,h)

theorem counts : validOmissions.length = 132 := by decide

theorem validPairs : (List.range 12).all (fun d =>
  (pair d).length == 2 && (pair d)[0]! != (pair d)[1]! &&
  (pair d)[0]! != d && (pair d)[1]! != d) = true := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem allCoeffsZero : validOmissions.all (fun dh => coeff dh.1 dh.2 == 0) = true := by decide

#print axioms counts
#print axioms validPairs
#print axioms allCoeffsZero
end S5Agent71
