import Std

namespace OuterTurning20

-- Exact denominator-cleared comparisons for the analytic constants.
-- The complex analytic estimates and positivity of the real denominators
-- are established in the companion manuscript, not in this file.
theorem relativeErrorConstant : (13 : Nat)^2 * 3 < 4 * 12^2 := by decide
theorem logBranchMargin : (2 : Nat) * 12 < 60000 := by decide
theorem eLower : (23 : Nat) * 60000^2 > 400 * (1936 * 60000 + 18432) := by decide
theorem dUpper : (22 : Nat) * 60000 > 21192 * 27 := by decide
theorem pUpper : (60012 : Nat)^2 * 4 * 25 < 36 * 3 * 60000^2 := by decide
theorem phaseRatio : (116 : Nat)^2 * 4 < 60000 := by decide
theorem meanLower : (1 : Nat) * 60000 > 20 * 96 := by decide
theorem finalMargin : (4 : Nat) * 60000 > 15 * 15776 := by decide

#print axioms relativeErrorConstant
#print axioms logBranchMargin
#print axioms eLower
#print axioms dUpper
#print axioms pUpper
#print axioms phaseRatio
#print axioms meanLower
#print axioms finalMargin

end OuterTurning20
