import Std

/-! Algebraic checks for the sharp curvature-ratio proof. These are generic
ordered-field statements, not a formalization of plane curves, integration,
compactness, or the Fredholm theorem. -/

namespace DistanceEquilibrium
open Lean.Grind Std

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- In tangent/inward-normal coordinates the disk exclusion is exactly the
quadratic chord inequality. The radius is `r` and the inward component is `w`. -/
theorem disk_exclusion_iff (v w r d : R) (hd : d*d = v*v+w*w) :
    r*r ≤ v*v+(w-r)*(w-r) ↔ 2*r*w ≤ d*d := by
  grind

/-- A radius-r inward tangent disk with r*M=1 bounds the chord ratio a=w/d²
by M/2; we use denominator-cleared hypotheses to avoid junk division. -/
theorem inner_disk_ratio (d w a r M : R) (hd : 0 < d) (hr : 0 < r)
    (ha : a*d*d = w) (hM : r*M = 1) (hroll : 2*r*w ≤ d*d) :
    2*a ≤ M := by
  have hdd : 0 < d*d := OrderedRing.mul_pos hd hd
  have h1 : (2*r*a)*(d*d) ≤ 1*(d*d) := by grind
  have h2 : 2*r*a ≤ 1 := by
    apply Classical.byContradiction
    intro hn
    have hl : 1 < 2*r*a := by grind
    have hh := OrderedRing.mul_lt_mul_of_pos_right hl hdd
    grind
  apply Classical.byContradiction
  intro hn
  have hl : M < 2*a := by grind
  have hh := OrderedRing.mul_lt_mul_of_pos_left hl hr
  grind

/-- The containing tangent disk gives the reverse chord inequality. -/
theorem outer_disk_ratio (d w a r m : R) (hd : 0 < d) (hr : 0 < r)
    (ha : a*d*d = w) (hm : r*m = 1) (hroll : d*d ≤ 2*r*w) :
    m ≤ 2*a := by
  have hdd : 0 < d*d := OrderedRing.mul_pos hd hd
  have h1 : 1*(d*d) ≤ (2*r*a)*(d*d) := by grind
  have h2 : 1 ≤ 2*r*a := by
    apply Classical.byContradiction
    intro hn
    have hl : 2*r*a < 1 := by grind
    have hh := OrderedRing.mul_lt_mul_of_pos_right hl hdd
    grind
  apply Classical.byContradiction
  intro hn
  have hl : 2*a < m := by grind
  have hh := OrderedRing.mul_lt_mul_of_pos_left hl hr
  grind

/-- The nonnegative Markov-kernel condition from the global curvature ratio.
Twice the kernel is d*a*(k-a); the hypothesis 2*a<=M comes from rolling disks. -/
theorem kernel_nonneg (d a k m M : R) (hd : 0 ≤ d) (ha : 0 ≤ a)
    (hr : 2*a ≤ M) (hpin : M ≤ 2*m) (hk : m ≤ k) :
    0 ≤ d*a*(k-a) := by
  have h : 0 ≤ k-a := by grind
  exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hd ha) h

/-- Strict positivity near the diagonal, where a approaches k/2. -/
theorem kernel_pos (d a k : R) (hd : 0 < d) (ha : 0 < a) (hak : a < k) :
    0 < d*a*(k-a) := by
  have h : 0 < k-a := by grind
  exact OrderedRing.mul_pos (OrderedRing.mul_pos hd ha) h

/-- If the normalized curvature is in [1-e,1+e] and 3e<=1, its
minimum is at least half the maximum. Scaling by a positive L/(2*pi)
is handled by the preceding inequality, not a floating-point approximation. -/
theorem normalized_pinching (e lo hi : R) (he : 3*e ≤ 1)
    (hlo : 1-e ≤ lo) (hhi : hi ≤ 1+e) : hi ≤ 2*lo := by
  grind

/-- A localized point with curvature alpha < 1/2 on a near unit circle
has a strictly positive limiting differentiated-kernel coefficient.
The circle ratio is a with 2*a=1. -/
theorem circle_defect_sign (a alpha : R) (ha : 2*a = 1)
    (halpha : 2*alpha < 1) : 0 < a*(a-alpha) := by
  have h1 : 0 < a := by grind
  have h2 : 0 < a-alpha := by grind
  exact OrderedRing.mul_pos h1 h2

/-- A positive second-derivative integral contradicts a nonnegative
continuous equilibrium density in the distributional identity 2f+g=0. -/
theorem defect_obstruction (f g : R) (hf : 0 ≤ f) (hg : 0 < g) :
    2*f+g ≠ 0 := by grind

/-- Arithmetic bound for the Agent62 curvature-kernel perturbation, using
pi<22/7. This checks only the rational arithmetic after the analytic estimate. -/
theorem perturbation_constant :
    (61/20 : Rat)*(22/7)^2 + (7/3)*(22/7)^3 < 103 := by grind

/-- Arithmetic for the inverse-circle bound using sqrt(3)>17/10. -/
theorem circle_inverse_constant :
    (1 : Rat)+(22/7)^2/(18*(17/10)) < 4/3 := by grind

/-- Exact Neumann ratio and density margin from the Agent62 proof. -/
theorem neumann_constants :
    (4/3 : Rat)*(103/300) = 103/225 ∧
    (103/225 : Rat) < 1/2 ∧
    1-(103/225 : Rat)/(1-103/225) = 19/122 := by grind

#print axioms disk_exclusion_iff
#print axioms inner_disk_ratio
#print axioms outer_disk_ratio
#print axioms kernel_nonneg
#print axioms kernel_pos
#print axioms normalized_pinching
#print axioms circle_defect_sign
#print axioms defect_obstruction
#print axioms perturbation_constant
#print axioms circle_inverse_constant
#print axioms neumann_constants

end DistanceEquilibrium
