import Std

namespace MeteredHazard15
-- Exact integer cross-products for the rational estimates in the manuscript.
theorem singletonCorrection : 500*7*11*5 < 8*493*5*10 := by decide
theorem singletonCap : (5*10+8)*25 = 29*5*10 := by decide
theorem singletonLower : 29*2+7+7*10 = 27*5 := by decide
theorem topSingletonError : 8*2+27+30 = 73 := by decide
theorem normalizedTopSingleton : 500*(117*3+5+7*6) < 14*493*30 := by decide
theorem pairErasureSum : 29*49+5*495 < 16*5*49 := by decide
theorem pairUpperError : 500*8*20+700*3 < 9*493*20 := by decide
theorem pairLowerError : 3*(2*29*2+2*50+7) < 7*2*50 := by decide

#print axioms singletonCorrection
#print axioms singletonCap
#print axioms singletonLower
#print axioms topSingletonError
#print axioms normalizedTopSingleton
#print axioms pairErasureSum
#print axioms pairUpperError
#print axioms pairLowerError
end MeteredHazard15
