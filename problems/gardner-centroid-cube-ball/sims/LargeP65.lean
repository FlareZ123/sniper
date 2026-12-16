import Std
namespace Gardner65
theorem baseSix : (1137/1000 : Rat)^6 < (157/50)^3 * (2236/1000) / 32 := by grind
theorem baseSeven : (1137/1000 : Rat)^7 < (157/50)^3 * (5916/1000) / 70 := by grind
theorem sqrtFiveLower : (2236/1000 : Rat)^2 < 5 := by grind
theorem sqrtThirtyFiveLower : (5916/1000 : Rat)^2 < 35 := by grind
theorem sqrtSevenEighthsLower : (935/1000 : Rat)^2 < 7/8 := by grind
theorem radialRatio : (157/100 : Rat) * (935/1000) > (1137/1000)^2 := by grind
theorem exponentialCertificate : 2^29 * 100^195 < 111^195 := by decide
theorem finalRationalMargin : 1000*64*128*111 < 1137*63*127*100 := by decide
theorem radialDomain (n : Nat) (hn : 6 ≤ n) : 7*(n+2) ≤ 8*(n+1) := by omega
theorem exponentDomain (n : Nat) (hn : 6 ≤ n) : 6*(n+1) ≤ 7*n := by omega
#print axioms baseSix
#print axioms baseSeven
#print axioms sqrtFiveLower
#print axioms sqrtThirtyFiveLower
#print axioms sqrtSevenEighthsLower
#print axioms radialRatio
#print axioms exponentialCertificate
#print axioms finalRationalMargin
#print axioms radialDomain
#print axioms exponentDomain
end Gardner65
