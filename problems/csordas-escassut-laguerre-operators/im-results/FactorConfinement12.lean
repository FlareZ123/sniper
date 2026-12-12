import Std

namespace FactorConfinement12

/-- Squared denominators of the two reciprocal terms of a conjugate pair. -/
theorem pairDen (d y v : Rat) :
    (d*d+(y-v)*(y-v))*(d*d+(y+v)*(y+v)) =
      (v*v-d*d-y*y)*(v*v-d*d-y*y)+4*v*v*d*d := by grind

/-- Numerator for the imaginary part, with a common denominator. -/
theorem pairImag (d y v : Rat) :
    -(y-v)*(d*d+(y+v)*(y+v))-(y+v)*(d*d+(y-v)*(y-v)) =
      2*y*(v*v-d*d-y*y) := by grind

/-- Numerator for the real part. -/
theorem pairReal (d y v : Rat) :
    d*(d*d+(y+v)*(y+v))+d*(d*d+(y-v)*(y-v)) =
      2*d*(d*d+y*y+v*v) := by grind

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

/-- Each positive conjugate-pair contribution to S is at most 1/(2d²).
    This is the denominator-cleared form, with h=v²-d²-y². -/
theorem positive_pair_bound (d y v : Rat) :
    4*d*d*(v*v-d*d-y*y) ≤
      (v*v-d*d-y*y)*(v*v-d*d-y*y)+4*v*v*d*d := by
  have hd := sq_nonneg d
  have hy := sq_nonneg y
  have hsum : 0 ≤ d*d+y*y := by grind
  have hp := Rat.mul_nonneg (show 0 ≤ 4*(d*d) by grind) hsum
  have hh := sq_nonneg (v*v-d*d-y*y)
  grind

/-- A single real part d/(d²+s²) is at most 1/d when d>0. -/
theorem reciprocal_real_bound (d s : Rat) : d*d ≤ d*d+s*s := by
  have hs := sq_nonneg s
  grind

/-- If the new real part is farther out than all old centers, the common
    gap can be used in every term. -/
theorem ordered_gap_sq (d e : Rat) (hd : 0 ≤ d) (he : d ≤ e) :
    d*d ≤ e*e := by
  have h := Rat.mul_nonneg (show 0 ≤ e-d by grind) (show 0 ≤ e+d by grind)
  grind

/-- Uniform near-root count bound via a fixed imaginary reference point. -/
theorem near_mass (r Y R : Rat) (_hR : 0 ≤ R) (hr : -2*R ≤ r ∧ r ≤ 2*R) :
    r*r+Y*Y ≤ 4*R*R+Y*Y := by
  have h := Rat.mul_nonneg (show 0 ≤ 2*R-r by grind) (show 0 ≤ 2*R+r by grind)
  grind

/-- Closure of the multiplicative recurrence Rnew ≤ (1+C*c)*Rold
    by a finite product; the analytic bound by exp(C*sum c) is in prose. -/
theorem radius_step (R d c C : Rat) (h : d ≤ C*c*R) :
    R+d ≤ (1+C*c)*R := by grind

#print axioms pairDen
#print axioms pairImag
#print axioms pairReal
#print axioms sq_nonneg
#print axioms positive_pair_bound
#print axioms reciprocal_real_bound
#print axioms ordered_gap_sq
#print axioms near_mass
#print axioms radius_step
end FactorConfinement12
