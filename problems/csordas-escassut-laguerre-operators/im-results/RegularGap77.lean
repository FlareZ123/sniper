import Std

namespace RegularGap77

/-- Completing the square after evaluating a nonnegative quadratic at its vertex. -/
theorem discriminant_bound (a b c t : Rat)
    (ha : 0 <= a) (ht : 2*a*t = -b)
    (h : 0 <= a*t*t+b*t+c) :
    b*b <= 4*a*c := by
  have hm := Rat.mul_nonneg (show 0 <= 4*a by grind) h
  have he : 4*a*(a*t*t+b*t+c) = 4*a*c-b*b := by grind
  rw [he] at hm
  grind

/-- A nonnegative affine function on all of Q has zero slope. -/
theorem affine_slope_zero (b c : Rat)
    (h : forall t : Rat, 0 <= b*t+c) : b = 0 := by
  by_cases hb : b = 0
  · exact hb
  · let t : Rat := (-1-c)/b
    have he : b*t = -1-c := by
      dsimp [t]
      grind
    have hp := h t
    grind

/-- For sin/cos phase filters the numerator of the Laguerre inequality is a
    quadratic in the tangent of the phase. This is the division-free identity. -/
theorem phase_laguerre (a ap v vp s c : Rat) :
    (a*c-v*s)*(a*c-v*s) -
      c*((ap+a*a-v*v)*c-(2*a*v+vp)*s) =
      v*v*(s*s+c*c)+vp*s*c-ap*c*c := by grind

/-- Algebra of the pole term for a nonreal zero approached from below. -/
theorem pole_sign (m e : Rat) (hm : 0 < m) (he : 0 < e) :
    0 < m/e := by
  have hi := Rat.inv_pos.mpr he
  have hp := Rat.mul_pos hm hi
  grind

/-- Centering a power of a real first-order factor gives exact total quadratic mass. -/
theorem binomial_mass (m a c : Rat)
    (h : c*c=2*a/m) (hm : m != 0) :
    m*c*c=2*a := by grind

/-- Gap ratio and local scale determine the reciprocal of each lattice offset. -/
theorem lattice_offset (r d x : Rat) (hr : r != 0) (hd : d != 0)
    (hx : x=d/r) : x*(r/d)=1 := by grind

#print axioms discriminant_bound
#print axioms affine_slope_zero
#print axioms phase_laguerre
#print axioms pole_sign
#print axioms binomial_mass
#print axioms lattice_offset
end RegularGap77
