import Std
def pascal : Nat → List Nat
| 0 => [1]
| n+1 => let r := pascal n; List.zipWith (· + ·) (0::r) (r++[0])
def binom (n k : Nat) : Nat := (pascal n)[k]?.getD 0
def ties (k t : Nat) : Nat := ((List.range (k+1)).map fun i =>
  if 2*i ≤ k then binom t i * binom t i * binom (2*k-2*t) (k-2*i) else 0).sum
def badMass (k m : Nat) : Nat := ((List.range k).map fun i =>
  let t := i+1
  binom (2*k) t * binom (2*k-t) t * (ties k t)^m).sum
def allMass (k m : Nat) : Nat := 2 * (binom (2*k) k)^m
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem exact_bound : 4 * badMass 34 34 < 3 * allMass 34 34 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem ordinary_union_bound_33_fails : allMass 33 33 < badMass 33 33 := by decide
#print axioms exact_bound
#print axioms ordinary_union_bound_33_fails
