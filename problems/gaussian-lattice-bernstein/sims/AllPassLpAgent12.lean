import Std

namespace Agent12

/-- The min-pole envelope scales by at most the frequency ratio, once
    both constituent ratios satisfy that bound. -/
theorem min_envelope_scale (a b c d t : Rat)
    (hc : c ≤ t*a) (hd : d ≤ t*b) : min c d ≤ t*min a b := by
  rw [Rat.min_def, Rat.min_def]
  split <;> split <;> grind

/-- Multiplication-cleared pole phase derivative estimates. The two
    inequalities give x*l/(x*x+l*l) <= min(l/x,x/l) for x,l>0. -/
theorem pole_derivative_cleared (x l : Rat) (hx : 0 ≤ x) (hl : 0 ≤ l) :
    (x*l)*x ≤ l*(x*x+l*l) ∧ (x*l)*l ≤ x*(x*x+l*l) := by
  have h1 := Rat.mul_nonneg hl (Rat.mul_nonneg hl hl)
  have h2 := Rat.mul_nonneg hx (Rat.mul_nonneg hx hx)
  constructor <;> grind

/-- If the phase slope is bounded by the local pole scale and time is at
    least twice that scale, the nonstationary derivative is at least t/2.
    Multiplication-cleared lower bound, including signed slope. -/
theorem nonstationary_lower (t scale slope : Rat)
    (ht : 2*scale ≤ t) (hs : -scale ≤ slope) : t ≤ 2*(t+slope) := by
  grind

/-- Critical large-s count, clearing denominators in
    s*tau>=1 where 1/tau=1/p+s/d. -/
theorem critical_count_cleared (d p s : Rat)
    (h : d ≤ p*s*(d-1)) : d+p*s ≤ d*p*s := by
  grind

/-- The coarse-scale geometric exponent is positive for p>1. -/
theorem coarse_exponent_positive (d p : Rat) (hd : 0 < d) (hp : 1 < p) :
    0 < d*(p-1) := by
  have hh : 0 < p-1 := by grind
  exact Rat.mul_pos hd hh

#print axioms min_envelope_scale
#print axioms pole_derivative_cleared
#print axioms nonstationary_lower
#print axioms critical_count_cleared
#print axioms coarse_exponent_positive

end Agent12
