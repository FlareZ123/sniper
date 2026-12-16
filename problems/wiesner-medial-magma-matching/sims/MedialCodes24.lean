import Lean

/-! Finite certificates for the constant-weight code construction. The general
histogram and polynomial-evaluation estimates are given in the manuscript. -/
namespace MedialCodes24

def pop (m x : Nat) : Nat := ((List.range m).filter (fun j => x.testBit j)).length

def rot14 (x : Nat) : Nat := ((x <<< 1) &&& 16383) ||| (x >>> 13)

def orbit14 (x : Nat) : List Nat := (List.range 14).map (fun i => (List.range i).foldl (fun x _ => rot14 x) x)

def code14 : List Nat := orbit14 221 ++ orbit14 1445 ++ orbit14 1607

def degrees14 : List Nat := (List.range 14).map (fun j => (code14.filter (fun x => x.testBit j)).length)

def pairUnions9 : List Nat := ((code14.flatMap (fun x => code14.map (fun y => x ||| y))).filter (fun x => pop 14 x == 9))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem code14_size : code14.length = 42 ∧ code14.Nodup := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem code14_weight : code14.all (fun x => x < 16384 && pop 14 x == 6) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem code14_separation : code14.all (fun x => code14.all (fun y => x == y || pop 14 (x &&& y) <= 3)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem code14_degrees : degrees14 = List.replicate 14 18 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pair_unions_count : pairUnions9.length = 1176 := by decide

-- q = 757 is prime: no divisor in 2..27 and 28^2 > 757.
theorem q757_divisors : (List.range 26).all (fun i => 757 % (i+2) != 0) = true := by decide

theorem q757_sqrt : 28*28 > 757 := by decide

-- Main layer weight w and an upper bound e for the rest of the union closure.
def q : Nat := 757
def w : Nat := q^16
def e : Nat := 588*q^15 + 1001*q^12 + 364*q^9 + 91*q^6 + 14*q^3 + 1

def nUpper : Nat := 42*w + e

-- Root cancellation removes common hyperplanes before bounding all remaining
-- pair overlaps. A uniform summand costs exactly its mass, not twice its mass.
theorem min_add_common (u a b : Nat) : min (u+a) (u+b) = u + min a b := by omega

theorem diagonal_cancel_bound : (List.range 3).all
    (fun t => q*t+(24-t)*(24-t-1) <= 2*q+462) = true := by decide

-- This equivalent exact integer inequality is sufficient even with E<=e.
theorem explicit_half_failure : 2*(20*q*w + 462*w) + q*e < 42*q*w := by decide

theorem order_upper_48_digits : nUpper < 10^48 := by decide

theorem main_mass_48_digits : 42*w ≥ 10^47 := by decide

#print axioms code14_size
#print axioms code14_weight
#print axioms code14_separation
#print axioms code14_degrees
#print axioms pair_unions_count
#print axioms q757_divisors
#print axioms q757_sqrt
#print axioms min_add_common
#print axioms diagonal_cancel_bound
#print axioms explicit_half_failure
#print axioms order_upper_48_digits
#print axioms main_mass_48_digits
end MedialCodes24
