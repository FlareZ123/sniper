import Std

namespace ShapeBandsAgent42

/-- At a clean near-right T junction, apex and base angles have
    limiting sizes two and one units of pi/4, respectively. -/
theorem near_right_patterns (a b : Nat) (h : 2*a+b=4) :
    (a=2 ∧ b=0) ∨ (a=1 ∧ b=2) ∨ (a=0 ∧ b=4) := by omega

/-- At a mixed apex/base endpoint of a reciprocal pair, its angle
    plus an unmatched base angle sums to pi precisely at y=3*x.
    Here deviations are scaled by pi/4. -/
theorem mixed_endpoint (x y : Rat) (h : (3*x-y)/2 = 0) : y=3*x := by
  grind

/-- Two remaining unmatched base corners beside a right corner
    must belong to reciprocal shapes. -/
theorem remaining_pair (x y : Rat) (h : (x+y)/2 = 0) : y = -x := by
  grind

/-- Four mixed-endpoint arrows cannot close unless the shape
    is exactly right. -/
theorem no_mixed_cycle (p q r s : Rat) (hp : 0 < p)
    (h1 : q=3*p) (h2 : r=3*q) (h3 : s=3*r) (h4 : p=3*s) : False := by
  grind

/-- A strip opposite a straight reciprocal corner has smaller
    shape parameters if its middle junction is mixed. -/
theorem straight_opposite_mixed (p q r : Rat) (hp : 0 < p)
    (h1 : p=3*q) (h2 : q=3*r) : q<p ∧ r<p := by
  grind

/-- Abstract density arithmetic. E absorbs all fixed-radius boundary
    and bad-tile errors. C is the count of three-side stretches.
    At a nonexceptional shape there are no full matches, and
    each three-side stretch uses two bases. -/
theorem no_contact_band_bound (N J U C E : Nat)
    (hu : 3*N ≤ U+E) (hs : U ≤ 2*J+C+E)
    (hj : J ≤ N+E) (hc : 2*C ≤ N+E) : N ≤ 9*E := by omega

/-- At the near-right band the full-contact degree is at most one,
    forcing nearly all vertices to be T-junctions and all sides
    to be in four-side stretches. -/
theorem right_band_defect_bound (N J O U K E : Nat)
    (ha : J+2*O ≤ N+E) (hu : 2*N ≤ U+E)
    (hs : U+K ≤ 2*J+E) : 4*O+K ≤ 4*E := by omega

/-- After straight reciprocal corners are scarce, four-unmatched
    junctions are scarce as well. A is the four-unmatched count,
    S the straight-corner count. -/
theorem four_unmatched_bound (N J U A S E : Nat)
    (hu : U ≤ 2*N+E) (hj : N ≤ J+E)
    (hs : S ≤ E) (he : 4*J+4*A ≤ 2*U+2*S+E) : 4*A ≤ 9*E := by omega

#print axioms near_right_patterns
#print axioms mixed_endpoint
#print axioms remaining_pair
#print axioms no_mixed_cycle
#print axioms straight_opposite_mixed
#print axioms no_contact_band_bound
#print axioms right_band_defect_bound
#print axioms four_unmatched_bound
end ShapeBandsAgent42
