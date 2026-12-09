import Std

namespace CoverCapacity26

-- The two neighboring base-weight sums have exactly t micro-shift pairs
-- after summing their multiplicities.
theorem shift_pair_count (t r : Nat) (hr : r < t) :
    (r + 1) + (t - 1 - r) = t := by omega

-- The tail identity and the capacity identity interpolate with the same weights.
theorem interpolate_slack (a b u v d : Nat) :
    a * (u + d) + b * (v + d) = a*u + b*v + (a+b)*d := by
  simp only [Nat.mul_add, Nat.add_mul]
  omega

theorem block_slack (t r u v d : Nat) (hr : r < t) :
    (r+1)*(u+d) + (t-1-r)*(v+d) =
      (r+1)*u + (t-1-r)*v + t*d := by
  rw [interpolate_slack, shift_pair_count t r hr]

-- The reservoir supplies every low micro-weight sum.
theorem reservoir_suffices (z f n T : Nat) (hz : n <= z*f) (hT : T <= n) :
    T <= z*f := Nat.le_trans hT hz

-- For a cover-only join, b=3+2u-td, and choosing td >= 2u+4 is sufficient.
theorem join_strict_negative (u t d : Int) (h : 2*u+4 <= t*d) :
    3+2*u-t*d <= -1 := by omega

-- Relative to a maximum independent set, the quadratic coefficient is
-- (k-3)-clique shadow difference. The far-exchange obstruction is scalar.
theorem exchange_nonnegative (p weighted near : Int)
    (h : weighted <= 3*p) (hn : 0 <= near) :
    0 <= 3*p-weighted+near := by omega

#print axioms shift_pair_count
#print axioms interpolate_slack
#print axioms block_slack
#print axioms reservoir_suffices
#print axioms join_strict_negative
#print axioms exchange_nonnegative
end CoverCapacity26
