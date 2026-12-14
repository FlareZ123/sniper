import Lean
open Lean
open Lean.Grind

namespace OddGapRefinement124

/-- The slightly sharper denominator leaves a positive margin in the
terminal parity contradiction. -/
theorem refined_gap_margin (t eps : Rat) (heps : 0 < eps)
    (heq : eps * (49 + 40 * t) = t ^ 3) :
    (48 + 40 * t) * eps < t ^ 3 := by
  have hstep : (48 + 40 * t) * eps < (49 + 40 * t) * eps := by
    have hidentity : (49 + 40 * t) * eps = (48 + 40 * t) * eps + eps := by grind
    rw [hidentity]
    grind
  have heq' : (49 + 40 * t) * eps = t ^ 3 := by grind
  exact lt_of_lt_of_eq hstep heq'

/-- The sum of the two terms in the contradiction is strictly below 2t^3. -/
theorem refined_contradiction_margin (t eps : Rat)
    (hgap : (48 + 40 * t) * eps < t ^ 3) :
    t ^ 3 + (48 + 40 * t) * eps < 2 * t ^ 3 := by
  grind

#print axioms refined_gap_margin
#print axioms refined_contradiction_margin

end OddGapRefinement124
