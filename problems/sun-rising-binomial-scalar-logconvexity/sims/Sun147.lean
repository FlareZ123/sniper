import Std

namespace Sun147

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

def choose (n k : Nat) : Nat :=
  if k ≤ n then fac n / (fac k * fac (n-k)) else 0

def homogeneousRow (n m a b : Nat) : Nat :=
  ((List.range (n+1)).map fun k => choose (n+k) k ^ m * a ^ k * b ^ (n-k)).sum

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem m8_counterexample :
  homogeneousRow 23 8 1 6879707136 * homogeneousRow 25 8 1 6879707136 <
  homogeneousRow 24 8 1 6879707136 ^ 2 := by decide

-- The exact rational upper bound on the m-weighted distribution tail
-- is (8*16/6561)*4/(1-1/1024) < 1.
theorem tail_bound : 8 * 16 * 4 * 1024 < (6561 : Nat) * 1023 := by decide

-- Agent60's strict rational margin, after clearing denominators.
theorem author_margin (n : Nat) (hn : 2 ≤ n) :
    8 * (2*n-1) < 27 * (n-1) := by omega

-- Finite exceptional range for the improved sufficient condition a <= 4/9.
def normNumerator (n j : Nat) : Nat :=
  if j ≤ n then 2^j * choose (2*n-j) n else 0

def incrementNumerator (n : Nat) : Nat :=
  let c := choose (2*n) n
  let d := choose (2*(n-1)) (n-1)
  (n+1)*(2*n-1) * ((List.range (n+1)).map fun j =>
    let u := normNumerator n j
    let v := normNumerator (n-1) j
    4^j * 9^(n-j) * u * (u*d - v*c)).sum

def incrementDenominator (n : Nat) : Nat :=
  (choose (2*n) n)^2 * choose (2*(n-1)) (n-1) * 9^n

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem finite_margin :
  ((List.range 62).map (fun i => decide (9 * incrementNumerator (i+2) < 13 * incrementDenominator (i+2)))).all id = true := by decide

-- Large-n summation bound at a=4/9.
theorem infinite_margin : (38272400224 : Nat) < 38861623125 := by decide

#print axioms m8_counterexample
#print axioms tail_bound
#print axioms author_margin
#print axioms finite_margin
#print axioms infinite_margin
end Sun147
