import Std

/- Exact arithmetic endpoint of the width-two counterexample. The proof
   of the relation between these counts and the weak order polynomial is
   given in the accompanying manuscript, not formalized here. -/
def fac (n : Nat) : Nat := (List.range n).foldl (fun a h => a * (h+1)) 1
def binom (n k : Nat) : Nat := if k <= n then fac n / (fac k * fac (n-k)) else 0

def deficit (s : Nat) : Int :=
  Int.ofNat (binom 7 s * binom 27 (s-1) + binom 5 s * binom 32 (s-1)) -
  Int.ofNat (binom 6 (s-1) * binom 4 (s-1))

def denom : Int := (List.range 7).foldl (fun a j => a * Int.ofNat (binom 60 (j+1))) 1

def cleared : Int := (List.range 7).foldl (fun a j =>
  a + (-1 : Int)^j * deficit (j+1) *
    (List.range 7).foldl (fun b k => if j=k then b else b * Int.ofNat (binom 60 (k+1))) 1) 0

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem deficits_exact : (List.range 7).map (fun j => deficit (j+1)) = [11,863,17155,127095,404495,565110,296010] := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem denom_pos : denom > 0 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem linear_coeff_exact : 872541560 * cleared = (-233) * 61 * denom := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem linear_coeff_negative : cleared < 0 := by decide

#print axioms deficits_exact
#print axioms denom_pos
#print axioms linear_coeff_exact
#print axioms linear_coeff_negative
