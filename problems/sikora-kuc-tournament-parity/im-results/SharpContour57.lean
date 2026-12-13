import Std

namespace SharpContour57

/-- Tangent-line exponential envelope after factoring out epsilon. The analytic
    input v >= 1 + L - u is proved by exp(x) >= 1+x in the manuscript. -/
theorem envelope (u v L e : Rat) (he : 0 <= e) (h : 1 + L - u <= v) :
    e * L <= e * (u - 1 + v) := by
  have h' : L <= u - 1 + v := by grind
  exact Rat.mul_le_mul_of_nonneg_left h' he

/-- The optimized contour loss uses L=2D+4, not a multiple of D. -/
theorem contour_exponent (D e radial entropy : Rat) (he : 0 <= e)
    (hr : radial <= 3*e - (2*D+4)*e) (ht : entropy <= 2*D*e) :
    radial + entropy <= -e := by
  grind

/-- Pair phase optimization, without square roots. -/
theorem phase_identity (u v c s : Rat) (h : c*c+s*s=1) :
    ((u+v)*c)*((u+v)*c) + ((u-v)*s)*((u-v)*s) =
      (u+v)*(u+v) - 4*u*v*s*s := by
  grind

/-- The diagonal speed of the two-sided bridge cancels exactly. -/
theorem bridge_cancel (p c alpha : Rat) (h : (2-p)*alpha=p*c) :
    p*c-(2-p)*alpha=0 := by grind

/-- The successive denominator ratios of odd Poisson masses are increasing. -/
theorem odd_ratio_denominator (j : Nat) :
    (2*j+2)*(2*j+3) <= (2*j+4)*(2*j+5) := by
  apply Nat.mul_le_mul <;> omega

/-- Coefficientwise comparison in x cosh x - sinh x <= (x^2/3)sinh x,
    after canceling the positive factorial and 2j. -/
theorem odd_mean_coefficient (j : Nat) (hj : 1 <= j) : 3 <= 2*j+1 := by
  omega

/-- The chosen rank leaves fewer than two mean increments of slack. -/
theorem rank_slack (n r mu l2 : Rat) (hr : 0 <= r)
    (hm : mu <= 1+l2/3) (hm4 : mu <= 4/3)
    (hgap : n-r*mu <= 2*mu) : n-r <= r*l2/3+8/3 := by
  have hp := Rat.mul_le_mul_of_nonneg_left hm hr
  grind

/-- An odd Poisson conditioned to be odd has second factorial moment lambda^2.
    Its variance lambda^2+mu-mu^2 is at most lambda^2 since mu>=1. -/
theorem odd_variance (l2 mu : Rat) (hm : 1 <= mu) :
    l2+mu-mu*mu <= l2 := by
  have h := Rat.mul_le_mul_of_nonneg_left hm (show 0 <= mu by grind)
  grind

/-- Conversion from the mean/variance budget to the final uniform bound. -/
theorem variance_budget (n r l0 l1 C : Rat) (hn : 0 <= n)
    (hr : r <= n) (hl : 0 <= l0) (hC : 0 <= C)
    (h : r*l1 <= C*(r*l0+8)) : r*l1 <= C*(n*l0+8) := by
  have h' := Rat.mul_le_mul_of_nonneg_right hr hl
  have h'' : r*l0+8 <= n*l0+8 := by grind
  exact Rat.le_trans h (Rat.mul_le_mul_of_nonneg_left h'' hC)

/-- Count parity makes the target index an integer on the odd-count lattice. -/
theorem lattice_index (n r : Nat) (h : r <= n) (hp : n%2=r%2) :
    r + 2*((n-r)/2) = n := by omega

#print axioms envelope
#print axioms contour_exponent
#print axioms phase_identity
#print axioms bridge_cancel
#print axioms odd_ratio_denominator
#print axioms odd_mean_coefficient
#print axioms rank_slack
#print axioms odd_variance
#print axioms variance_budget
#print axioms lattice_index
end SharpContour57
