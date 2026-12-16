import Std

/- Exact integer numerator of the probability bound.  Out-of-range binomial
   coefficients are zero; the proof text establishes the combinatorial identity. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => if k > n then 0 else choose n k * (n + 1) / (k + 1)

-- Restrict i to those for which 2*i <= k (no truncated subtraction).
def tied (k t : Nat) : Nat :=
  ((List.range (min t (k / 2) + 1)).map fun i =>
    choose t i ^ 2 * choose (2*k - 2*t) (k - 2*i)).sum

def numerator (k m : Nat) : Nat :=
  ((List.range k).map fun j =>
    let t := j+1
    choose (2*k) t * choose (2*k-t) t * tied k t ^ m).sum

def denom (k m : Nat) : Nat := 2 * choose (2*k) k ^ m

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem union_bound_34 : numerator 34 34 < denom 34 34 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem union_bound_34_three_quarters : 4 * numerator 34 34 < 3 * denom 34 34 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem central_binomial_34 : choose 68 34 = 28453041475240576740 := by decide

#print axioms union_bound_34
#print axioms union_bound_34_three_quarters
#print axioms central_binomial_34
