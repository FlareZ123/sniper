import Std

namespace LogSquare69
abbrev q : Rat := 1/1000
abbrev l : Rat := 3*q
abbrev s0 : Rat := q/(1-q)
abbrev s1 : Rat := q/(1-q)^2
abbrev s2 : Rat := q*(1+q)/(1-q)^3

theorem tailThreshold : (15/32 : Rat)*(19/4)-1/8>2 := by decide +kernel
theorem firstAmplitude : 1+(65/64 : Rat)^2/2<38/25 ∧ (25 : Rat)*(65/64)<36 ∧ (5/16 : Rat)<1/3 := by decide +kernel
theorem lastAmplitude : 1+(81/64 : Rat)^2/2<2 := by decide +kernel
theorem prefixExponent : (1/8 : Rat)+(22/25)*64<(9/10)*64 := by decide +kernel
theorem prefixRatio : (1/12 : Rat)+51/128<1/2 := by decide +kernel
theorem earlyCurvature : (32/41 : Rat)-2/64>1/3 := by decide +kernel
theorem derivativeParameter : (5/256 : Rat)<1/50 := by decide +kernel
theorem crossingWindow : (405/512 : Rat)<4/5 := by decide +kernel
theorem circleTail : 2*s0+s1/4+q<1/100 := by decide +kernel
theorem twoTermValue : l/(1-l)+s0+q<6*q := by decide +kernel
theorem twoTermDerivative : l/(1-l)+(5/4)*s0+s1/4+q<8*q := by decide +kernel
theorem firstMoment : 1+(5/4 : Rat)+l/(1-l)+(5/4)*s0+s1/4<3 := by decide +kernel
theorem centeredTail : l/(1-l)^2+(5/4)*s0+(3/2)*s1+s2/4<1/50 := by decide +kernel
theorem derivativeSign : (9/10 : Rat)/(2*(51/50)^2)-3/100>1/3 := by decide +kernel
theorem bulkCurvature : (142/100 : Rat)*(1-4/1000)>140/100 := by decide +kernel

#print axioms tailThreshold
#print axioms firstAmplitude
#print axioms lastAmplitude
#print axioms prefixExponent
#print axioms prefixRatio
#print axioms earlyCurvature
#print axioms derivativeParameter
#print axioms crossingWindow
#print axioms circleTail
#print axioms twoTermValue
#print axioms twoTermDerivative
#print axioms firstMoment
#print axioms centeredTail
#print axioms derivativeSign
#print axioms bulkCurvature
end LogSquare69
