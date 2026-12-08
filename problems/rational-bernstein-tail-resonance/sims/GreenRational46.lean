import Std

namespace GreenRational46

-- The exact half-plane Green identity, in Cartesian coordinates.
theorem halfplane_difference (a b c d : Int) :
    (a+c)^2 + (b-d)^2 - ((a-c)^2 + (b-d)^2) = 4*a*c := by
  grind

-- Rational arithmetic underlying the dyadic density bound.
theorem doubled_denominator (t : Nat) : (1+t)^2 ≤ (1+2*t)^2 := by
  exact Nat.pow_le_pow_left (by omega) 2

-- At a given dyadic normalization, the geometric charging numerator.
def geometricCharge : Nat → Nat
  | 0 => 0
  | k+1 => geometricCharge k + 2^k

theorem geometricCharge_exact (k : Nat) : geometricCharge k + 1 = 2^k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [geometricCharge, Nat.pow_succ]
    omega

theorem geometricCharge_bound (k : Nat) : geometricCharge k < 2^k := by
  have h := geometricCharge_exact k
  omega

-- At most two points in one half-open unit bin if consecutive gaps are ≥1/2,
-- expressed on the doubled integer lattice; the analytic argument uses real inequalities.
theorem separated_three (a b c z : Int)
    (h1 : a+1 ≤ b) (h2 : b+1 ≤ c) (h3 : z ≤ a) (h4 : c < z+2) : False := by
  omega

#print axioms halfplane_difference
#print axioms doubled_denominator
#print axioms geometricCharge_exact
#print axioms geometricCharge_bound
#print axioms separated_three
end GreenRational46
