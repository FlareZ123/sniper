import Std

/-! Independent kernel-checked rational margins for the quantitative
bounded-alphabet-budget theorem.  These are arithmetic certificates only;
the analytic, necklace, and Rouché arguments remain prose proofs. -/
namespace BudgetQuantitative35
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def r : Rat := 7/100

theorem primitiveOddLatticeMajorant :
    (1 : Rat) * (1 + (1-1)/11)^(-6) +
    3 * (1 + (9-1)/11)^(-6) +
    5 * (1 + (25-1)/11)^(-6) +
    11^6 * ((1 : Rat)/7^11 + (1 : Rat)/(20*7^10)) < 9/8 := by
  decide +kernel

theorem primitiveTailD6 :
    (1 : Rat) * (1 + (1-1)/6)^(-6) +
    3 * (1 + (9-1)/6)^(-6) +
    5 * (1 + (25-1)/6)^(-6) +
    6^6 * ((1 : Rat)/7^11 + (1 : Rat)/(20*7^10)) - 1 < 1/50 := by
  decide +kernel

theorem adjacentCancellationCap :
    (2 : Rat) * (1/25) / (1-r^2) < 1/10 := by
  decide +kernel

theorem exteriorModeMargin :
    (9 : Rat)/10 - 22/100 - (22/10)*r*(3-2*r)/(1-r)^2 - 1/10 > 7/100 := by
  decide +kernel

theorem lowAlphabetTailMargin :
    (15 : Rat)/(7^14) < 1/10 := by
  decide +kernel

theorem dominantSampleMass :
    (2 : Rat)*(1/32)/(1-1/32) < 1 ∧
    2*(1/32)*(2-1/32)/(1-1/32)^2 < 1 := by
  decide +kernel

theorem growingModeExponent :
    (39999-2400 : Rat)/(2*60^2) > 5 := by
  decide +kernel

theorem longLossTailAtHundred :
    (2 : Rat)*100^2/(2^49) < 1/8 := by
  decide +kernel

theorem expLower324 :
    7 * 272046401839138071888048268049422861492420567181170204857993103 >
      100 * 18695571849552311354407044484896473867347345032118324268216875 := by
  decide +kernel

theorem expLower81 :
    953163607849586257837726817907595065477977439042201529 >
      25 * 37329599549993872642517089843750000000000000000000000 := by
  decide +kernel

theorem tightenedShortExponentScale :
    (8 : Rat) * (21/10) / 168 = 1/10 := by
  decide +kernel

theorem tightenedLongExponentScale :
    (12 : Rat) * (21/10) / 168 = 3/20 := by
  decide +kernel

theorem tightenedLongExpBound :
    (1 : Rat) / (1-3/20) < 2 := by
  decide +kernel

theorem tightenedShortLossBoundary :
    (9 : Rat)/8 * (1/10) / (1-1/10) = 1/8 := by
  decide +kernel

theorem tightenedRadiusBounds :
    (6 : Rat) * (21/10) * (6 * (21/10)) < 28224 ∧
    (12 : Rat) * (21/10) * (12 * (21/10)) < 28224 ∧
    (8 : Rat) * (21/10) * (8 * (21/10)) < 28224 := by
  decide +kernel

#print axioms primitiveOddLatticeMajorant
#print axioms primitiveTailD6
#print axioms adjacentCancellationCap
#print axioms exteriorModeMargin
#print axioms lowAlphabetTailMargin
#print axioms dominantSampleMass
#print axioms growingModeExponent
#print axioms longLossTailAtHundred
#print axioms expLower324
#print axioms expLower81
#print axioms tightenedShortExponentScale
#print axioms tightenedShortLossBoundary
#print axioms tightenedLongExponentScale
#print axioms tightenedLongExpBound
#print axioms tightenedRadiusBounds
end BudgetQuantitative35
