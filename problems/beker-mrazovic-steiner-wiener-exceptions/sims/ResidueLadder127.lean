import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

namespace ResidueLadder127

def mulStep (p : List Int) (d : Nat) : List Int :=
  List.zipWith (fun x y => x - y) (List.replicate d 0 ++ p) (p ++ List.replicate d 0)

def coeffs (ds : List Nat) : List Int := ds.foldl mulStep [1]

def norm (ds : List Nat) : Nat := (coeffs ds).foldl (fun n z => n + z.natAbs) 0

def blockA : List Nat := List.replicate 135 1 ++ List.replicate 50 2 ++ List.replicate 15 3

def blockB : List Nat := List.replicate 104 1 ++ List.replicate 45 2 ++ List.replicate 51 3

theorem blockA_norm : norm blockA = 3665167863557869107891970218909999943901104 := by decide

theorem blockB_norm : norm blockB = 44754704833480919637226646223776011568 := by decide

theorem blockA_bound : norm blockA ^ 5 < 2 ^ 707 := by rw [blockA_norm]; decide

theorem blockB_bound : norm blockB ^ 5 < 2 ^ 626 := by rw [blockB_norm]; decide

theorem modulus_bound : (2 ^ 50 * 3 ^ 15 : Nat) ^ 5 < 2 ^ 369 := by decide

-- All numbers are scaled to avoid real arithmetic.  In the middle range
-- r >= 542 k/1000 the pure-6 cost exponent is <= 708 k/1000 + O(1).
-- In the low range the norm/multiplier exponent is < 7083 k/10000.
theorem low_exponent : (369 * 1000 + 626 * 542 : Nat) * 10 < 7083 * 1000 := by decide

theorem strict_margin : (7083 : Nat) < 7090 := by decide

theorem medium_exponent : (1250 - 542 : Nat) = 708 := by decide

-- Algebra of the two integer polynomials used in the p-adic divisibility
-- argument: ((1+T)^p-1)/T for p=2,3.
theorem shift2 (T : Int) : (1 + T)^2 - 1 = T * (2 + T) := by grind

theorem shift3 (T : Int) : (1 + T)^3 - 1 = T * (3 + 3*T + T^2) := by grind

theorem high_endpoint (k r : Nat) (h : r <= k) :
    32800*r + 73250*k <= 106050*k := by omega

theorem high_capacity (k r : Nat) (h : r <= k) :
    370000*r + 86250*k <= 225000*r + 231250*k := by omega

end ResidueLadder127

#print axioms ResidueLadder127.blockA_norm
#print axioms ResidueLadder127.blockB_norm
#print axioms ResidueLadder127.blockA_bound
#print axioms ResidueLadder127.blockB_bound
#print axioms ResidueLadder127.modulus_bound
#print axioms ResidueLadder127.low_exponent
#print axioms ResidueLadder127.strict_margin
#print axioms ResidueLadder127.medium_exponent
#print axioms ResidueLadder127.shift2
#print axioms ResidueLadder127.shift3
#print axioms ResidueLadder127.high_endpoint
#print axioms ResidueLadder127.high_capacity
