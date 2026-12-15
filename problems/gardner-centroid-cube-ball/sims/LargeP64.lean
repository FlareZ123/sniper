import Std
set_option exponentiation.threshold 1024
set_option maxRecDepth 10000
namespace GardnerPiecewise

-- Small dimensions n=3,4,5.
theorem baseThree : (1086/1000 : Rat)^3 < (157/50) * (2449/1000) / 6 := by grind
theorem baseFour : (1086/1000 : Rat)^4 < (157/50)^2 * (4898/1000) / 32 := by grind
theorem baseFive : (1086/1000 : Rat)^5 < (157/50)^2 * (1095/100) / 60 := by grind
theorem sqrtSixLower : (2449/1000 : Rat)^2 < 6 := by grind
theorem sqrtTwentyFourLower : (4898/1000 : Rat)^2 < 24 := by grind
theorem sqrtOneTwentyLower : (1095/100 : Rat)^2 < 120 := by grind
theorem smallRadicalCertificate : 59^3 * 352^2 * 100000^351 < 107065^351 := by decide
theorem smallFinalMargin : 1000*118*176*107065 < 1086*117*175*100000 := by decide
theorem smallDomain (n : Nat) (hn : 3 ≤ n) : 3*(n+1) ≤ 4*n := by omega

-- Large dimensions n>=6.
theorem baseSixHigh : (1137/1000 : Rat)^6 < (157/50)^3 * (2236/1000) / 32 := by grind
theorem baseSevenHigh : (1137/1000 : Rat)^7 < (157/50)^3 * (5916/1000) / 70 := by grind
theorem sqrtFiveLower : (2236/1000 : Rat)^2 < 5 := by grind
theorem sqrtThirtyFiveLower : (5916/1000 : Rat)^2 < 35 := by grind
theorem sqrtSevenEighthsLower : (935/1000 : Rat)^2 < 7/8 := by grind
theorem radialRatio : (157/100 : Rat) * (935/1000) > (1137/1000)^2 := by grind
theorem exponentialCertificate : 2^95 * 7^7 * 2500^768 < 2773^768 := by decide
theorem finalRationalMargin : 1000*64*112*2773 < 1137*63*111*2500 := by decide
theorem radialDomain (n : Nat) (hn : 6 ≤ n) : 7*(n+2) ≤ 8*(n+1) := by omega
theorem exponentDomain (n : Nat) (hn : 6 ≤ n) : 6*(n+1) ≤ 7*n := by omega

#print axioms baseThree
#print axioms baseFour
#print axioms baseFive
#print axioms smallRadicalCertificate
#print axioms smallFinalMargin
#print axioms exponentialCertificate
#print axioms finalRationalMargin
end GardnerPiecewise
