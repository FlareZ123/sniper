import Std
-- Exact phase-grid cap comparisons after clearing all positive denominators.
-- H = 3 * (V/(M*C) + 5*s/M^2) / (1 - 5/G^2), s=sum w_j*4^j.
def capOK (v s h : Nat) : Prop :=
  3000 * (v*768 + 5*s*100000000) * 64^2 <
  h * (768^2*100000000) * (64^2-5)
theorem pair : capOK 31756190386 5 1243 := by unfold capOK; decide
theorem triple : capOK 37048475566 21 1450 := by unfold capOK; decide
theorem triple121 : capOK 55596136839 25 2180 := by unfold capOK; decide
theorem triple212 : capOK 63792031042 38 2500 := by unfold capOK; decide
theorem quadruple : capOK 44115754528 85 1730 := by unfold capOK; decide
theorem quadruple1221 : capOK 69870530007 105 2740 := by unfold capOK; decide
theorem quadruple2112 : capOK 67249228479 150 2640 := by unfold capOK; decide
theorem final_ratio : 750 * (1000+2*182) = 341 * (3*1000) := by decide
#print axioms pair
#print axioms triple
#print axioms triple121
#print axioms triple212
#print axioms quadruple
#print axioms quadruple1221
#print axioms quadruple2112
#print axioms final_ratio
