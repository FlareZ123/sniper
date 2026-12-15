import Lean

namespace UnequalCostReduction

/-- Adding an extra one-jump cost component with mean 1/2 cannot increase
    a mean/diameter ratio already bounded by c >= 1/2. -/
theorem weightedMeanBound (M H A c : Rat)
    (hM : M <= c*H) (hA : 0 <= A) (hc : 1/2 <= c) :
    M+A/2 <= c*(H+A) := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hc hA
  grind

#print axioms weightedMeanBound

end UnequalCostReduction
