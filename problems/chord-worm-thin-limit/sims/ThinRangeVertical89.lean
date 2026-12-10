import Lean
set_option warningAsError true
namespace ThinRangeVertical89

/-- The exact joint rounding error bound; a shift-difference constraint can
    be stronger than the two interval endpoint bounds. -/
theorem pair_error (si sj mi mj ai bj D : Rat)
    (hai : ai <= si) (hbj : sj <= bj) (hD : sj-si <= D) :
    (mi-si)-(mj-sj) <= mi-mj+min D (bj-ai) := by
  have h : sj-si <= bj-ai := by grind
  have h' : sj-si <= min D (bj-ai) := by
    rw [Rat.min_def]
    split <;> grind
  grind

/-- Three outward support excesses for an inverted unit tent sum to the
    anchored parabola's peak, independently of translation and shear. -/
theorem inverted_tent_cancel (s c z h : Rat) :
    (s/2-z*s/2+c/2-z/4) + (-s/2-z*s/2+c/2+z/4) + (h-c+z*s) = h := by
  grind

/-- Mixed-area bound, conditional on the three geometric support inequalities. -/
theorem inverted_tent_bound (a d1 d2 d3 s c z : Rat)
    (h1 : s/2-z*s/2+c/2-z/4 <= d1)
    (h2 : -s/2-z*s/2+c/2+z/4 <= d2)
    (h3 : 3/7-c+z*s <= d3)
    (hA : 1/4+(d1+d2+d3)/2 <= a) : 13/28 <= a := by
  have h := inverted_tent_cancel s c z (3/7)
  grind

/-- Four affine chord envelopes, in denominator-cleared form. The actual
    ratio r lies in [l,h], denominator d in [d0,d1], and n=r*d.
    Division by a positive d0 or d1 yields the bounds in the manuscript. -/
theorem affine_envelopes (l h r d d0 d1 n : Rat)
    (hl : l <= r) (hh : r <= h) (hd0 : d0 <= d) (hd1 : d <= d1)
    (hn : n = r*d) :
    n-l*d <= (r-l)*d1 ∧ (r-h)*d1 <= n-h*d ∧
    n-h*d <= (r-h)*d0 ∧ (r-l)*d0 <= n-l*d := by
  have ha : 0 <= r-l := by grind
  have hb : 0 <= h-r := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hd1 ha
  have h2 := Rat.mul_le_mul_of_nonneg_left hd1 hb
  have h3 := Rat.mul_le_mul_of_nonneg_left hd0 hb
  have h4 := Rat.mul_le_mul_of_nonneg_left hd0 ha
  grind

/-- Backtracking hinge secant for a straddling interval, cleared by u-l. -/
theorem backward_secant (l u x : Rat) (hl : l <= 0) (hu : 0 <= u)
    (hx : l <= x) (hy : x <= u) :
    max 0 (-x) * (u-l) <= (-l)*(u-x) := by
  have hL : 0 <= -l := by grind
  have hU : 0 <= u-x := by grind
  have hN := Rat.mul_nonneg hL hU
  rw [Rat.max_def]
  split
  · have hM := Rat.mul_le_mul_of_nonneg_left hx hu
    grind
  · grind

/-- The 1/1000 vertical grid penalty is strictly smaller than the gap
    between the completed 46/125 theorem and target 73/200. -/
theorem grid_gap : (46/125 : Rat) - (73/50)*(1/1000) > 73/200 := by grind

#print axioms pair_error
#print axioms inverted_tent_cancel
#print axioms inverted_tent_bound
#print axioms affine_envelopes
#print axioms backward_secant
#print axioms grid_gap
end ThinRangeVertical89
