import Std
namespace GroupedCutoff134
theorem modeLower : ((4/5:Rat)*(9/10))^3>1/4 := by grind
theorem modeUpper : (3/2:Rat)^3<4 := by grind
theorem modeRange (t:Rat) (ht:32≤t) : 2*t/3≤9*t/10-7 := by grind
theorem bootstrap (t:Rat) (ht:64≤t) : t/10≤t/5-t/40-1/25-4 := by grind
theorem scaleLower : (19/12:Rat)^3<4 := by grind
theorem scaleGap : (19/12:Rat)+12/19-2>1/5 := by grind
theorem cutoffBudget : 3*50000000000-1>8500*(2^24:Nat) := by decide
theorem finiteError : (569/17000:Rat)<67/2000 := by grind
theorem logSlope : -(217/2000:Rat)+67/2000= -(3/40) := by grind
theorem expError : (6*321:Rat)/2^25<1/100 := by grind
theorem negativeBound : (2/3:Rat)*(100/99)*2^20*(3/8)^19<1/128 := by grind
theorem residueBound : (8/3:Rat)*2^20/2^96<1/1000 := by grind
theorem gammaTail : (5/2:Rat)^8>820 := by grind
theorem cutLower : (1/4:Rat)*(15/16)*(127/128)*(23/20)>1/4 := by grind
theorem cutRemainder : (41:Rat)/(4096^2)<1/1000 := by grind
theorem totalError : (1/128:Rat)+1/500<1/100 := by grind
theorem tailRatio : (11/12:Rat)^3<4/5 := by grind
theorem tailBudget : 508000*40320*8^8 < (2^24:Nat)^4 := by decide
theorem chebBudget : (11/4:Rat)^3/(1-3/2^24)<22 := by grind
theorem contradiction : (22*11/1000:Rat)<1/4 := by grind
#print axioms modeLower
#print axioms modeUpper
#print axioms modeRange
#print axioms bootstrap
#print axioms scaleLower
#print axioms scaleGap
#print axioms cutoffBudget
#print axioms finiteError
#print axioms logSlope
#print axioms expError
#print axioms negativeBound
#print axioms residueBound
#print axioms gammaTail
#print axioms cutLower
#print axioms cutRemainder
#print axioms totalError
#print axioms tailRatio
#print axioms tailBudget
#print axioms chebBudget
#print axioms contradiction
end GroupedCutoff134
