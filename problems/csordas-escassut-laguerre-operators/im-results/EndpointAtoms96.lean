import Std

-- The conjugate-pair squared modulus as a polynomial of squared height.
theorem pair_height_polynomial (d y v : Rat) :
    (d*d+(y-v)*(y-v))*(d*d+(y+v)*(y+v)) =
      (d*d+y*y+v*v)*(d*d+y*y+v*v)-4*y*y*v*v := by
  grind

-- Exact difference; positive on a horizontal band distant from pair centers.
theorem pair_height_difference (d v t u : Rat) :
    ((d*d+t+v*v)*(d*d+t+v*v)-4*t*v*v) -
      ((d*d+u+v*v)*(d*d+u+v*v)-4*u*v*v) =
      (t-u)*(2*d*d+t+u-2*v*v) := by
  grind

-- The logarithmic height derivative numerator is uniformly positive
-- when the horizontal distance dominates the nonreal height.
theorem pair_derivative_margin (d v t : Rat)
    (hd : 2*v*v <= d*d) (ht : 0 <= t) :
    d*d+t-v*v >= d*d/2 := by
  grind

-- Exact squared-height advantage of the upper extreme shift over an interior shift.
theorem endpoint_gap_identity (y mu L lam : Rat) :
    (y+mu*L)*(y+mu*L)-(y+mu*lam)*(y+mu*lam) =
      mu*mu*(L*L-lam*lam)+2*y*mu*(L-lam) := by
  grind

theorem endpoint_gap_bound (y mu L lam : Rat)
    (hy : 0 <= y) (hm : 0 <= mu) (hl : lam <= L) :
    (y+mu*L)*(y+mu*L)-(y+mu*lam)*(y+mu*lam) >=
      mu*mu*(L*L-lam*lam) := by
  have h : 0 <= 2*y*mu*(L-lam) := Rat.mul_nonneg (Rat.mul_nonneg (by grind : 0 <= 2*y) hm) (by grind)
  rw [endpoint_gap_identity]
  grind

-- At the opposite endpoint, the squared-height gap is exactly linear in y.
theorem opposite_endpoint_gap (y mu L : Rat) :
    (y+mu*L)*(y+mu*L)-(y-mu*L)*(y-mu*L) = 4*y*mu*L := by
  grind

#print axioms pair_height_polynomial
#print axioms pair_height_difference
#print axioms pair_derivative_margin
#print axioms endpoint_gap_identity
#print axioms endpoint_gap_bound
#print axioms opposite_endpoint_gap
