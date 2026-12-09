import Std

def localBounds : List (Nat × Nat × Nat) := [(72,15,16426),(18,7,5169),(108,13,27963),(90,16,20289),(90,32,12701),(28,19,3577),(26,22,2133),(26,20,2739),(26,15,4282),(82,72,3355),(28,21,3000),(28,18,3873),(82,68,4084),(28,18,3873),(80,66,4094),(26,16,3953),(80,70,3360),(80,66,4094),(82,72,3355),(82,72,3355),(81,12,21448)]
def ceilGood (x : Nat × Nat × Nat) : Bool := x.2.1 > 0 && x.2.1 ≤ x.1 && x.2.2^2*x.2.1 ≥ (x.1-1)*(x.1-x.2.1)*1000^2
-- Exact local Fourier bound; these are arithmetic checks, not a formalization of the character theorem.
theorem localCeilings : localBounds.all ceilGood = true := by decide

def numerator : Nat := 3^5 * (localBounds.map (fun x => 1000+x.2.2)).foldl (·*·) 1
def denominator : Nat := 1000^localBounds.length
-- Main sufficient bound 3^(m/2) > 2+156*(R-1).
theorem odd91Tail : (156*numerator - 154*denominator)^2 < 3^91*denominator^2 := by decide

def seedDegrees : List Nat := [9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,41,43,47,49,53,59,61,67,71,73,79,83,89]
theorem finiteCoverage : (List.range 41).all (fun i => seedDegrees.any (fun d => (9+2*i)%d == 0)) = true := by decide
#print axioms localCeilings
#print axioms odd91Tail
#print axioms finiteCoverage
