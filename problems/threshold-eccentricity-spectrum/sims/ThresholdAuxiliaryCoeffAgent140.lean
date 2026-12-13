import Std
namespace ThresholdAuxiliaryCoeffAgent140

/-- Twice the number of unordered pairs contributed by a list of run sizes:
    internal pairs plus pairs between distinct runs. -/
def pairNumerator : List Int → Int
  | [] => 0
  | d :: ds => d * (d - 1) + 2 * d * ds.sum + pairNumerator ds

/-- The run-pair decomposition is exactly D(D-1), independent of run order. -/
theorem pairNumerator_eq (ds : List Int) :
    pairNumerator ds = ds.sum * (ds.sum - 1) := by
  induction ds with
  | nil => simp [pairNumerator]
  | cons d ds ih =>
      simp only [pairNumerator, List.sum_cons]
      rw [ih]
      grind

/-- Algebraic collection of the z^(q-1) coefficient after multiplying
    the transfer-matrix asymptotic by (z-1)^S (z+1)^D. -/
theorem coefficient_collection (q D e t : Rat) :
    (2*D^2 - 4*e - t*(q-1))
      + 2*D*(2*D-q) + ((2*D-q)^2-q)/2
      = q*(q-1)/2 - 4*e - 4*D*(q-2*D) - t*(q-1) := by
  grind

end ThresholdAuxiliaryCoeffAgent140

#print axioms ThresholdAuxiliaryCoeffAgent140.pairNumerator_eq
#print axioms ThresholdAuxiliaryCoeffAgent140.coefficient_collection
