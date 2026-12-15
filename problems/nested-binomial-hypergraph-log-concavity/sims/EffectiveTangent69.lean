import Std

namespace EffectiveTangent69

def L : Rat := 1000000

def W : Rat := 1000000

theorem firstCoefficient : 3*(L-100)>2*(L+1) := by decide +kernel
theorem slowBand : (L/2)/(L/100+1)-1>=48 ∧ (1000/1001 : Rat)>999/1000 := by decide +kernel
theorem entropyMargin : (1 : Rat)+(42/37)*(5/3)<(98/100)*3 ∧ (42/37 : Rat)/(3+5/7)<31/100 := by decide +kernel
theorem fastBand : (L/10)*(L/100)/(11*L/100+1)>9*L/1000 ∧ 3+2*L/1000<3*L/1000 := by decide +kernel
theorem factorCurvature : (1/5 : Rat)/(1+4/15)^2>1/10 := by decide +kernel
theorem cutoffOvershoot : (5/4 : Rat)*(1+1/1000)<126/100 ∧ L/6000>4 ∧ L/90000>2 := by decide +kernel
theorem slowResponse : (1/6 : Rat)+4/5+1/1000<99/100 := by decide +kernel
theorem fastResponse : (1/10 : Rat)/(31/10+1/L)>1/32 ∧ (64/65 : Rat)+2/1000<99/100 := by decide +kernel
theorem centeredResponse : (9/10 : Rat)/100-1/250=1/200 := by decide +kernel
theorem bulkCurvature : (999/1000 : Rat)^2*(142/100)>140/100 := by decide +kernel
theorem geometricMargin : 4/(1-(1/100 : Rat))+1/(1-(1/100 : Rat))^2<6 := by decide +kernel
theorem reverseProduct : (47 : Nat)*(47^2-1)/24=4324 ∧ (4324 : Nat)*16^2<2000000 := by decide +kernel
theorem gammaEnvelope : (92 : Rat)*16^2+(2/9)*16^6+1<10000000 := by decide +kernel
theorem qEnvelope : (92 : Rat)*8^2+(5/18)*8^6<100000 ∧ 2*92*8+(5/3 : Rat)*8^5<100000 := by decide +kernel
theorem cubicCorrection : (1/2 : Rat)-2/9=5/18 := by decide +kernel
theorem gammaMoment : (512 : Nat)+512^2+4*512^3<1000000000 ∧ 2*(10001 : Nat)^2+3<300000000 := by decide +kernel
theorem errorExponent : (5/100 : Rat)*10^12>5*10^8+100 ∧ (1/30 : Rat)*10^12>10^5 := by decide +kernel
theorem nearPole : (18/64 : Rat)-1/1000>1/4 ∧ (18/10 : Rat)-1/1000>179/100 := by decide +kernel
theorem seamCurvature : W^2/(W/3+60)^2>89/10 ∧ (999/1000 : Rat)*(89/10)>88/10 := by decide +kernel
theorem seamLocation : W/(W/3+40)>29/10 ∧ 36*W/(W/3+40)>100 ∧ W/3+40<34*W/100 := by decide +kernel
theorem seamDifference : 972/W<1/1000 ∧ (1100/10^8 : Rat)/(9/100)<1/1000 := by decide +kernel

#print axioms firstCoefficient
#print axioms slowBand
#print axioms entropyMargin
#print axioms fastBand
#print axioms factorCurvature
#print axioms cutoffOvershoot
#print axioms slowResponse
#print axioms fastResponse
#print axioms centeredResponse
#print axioms bulkCurvature
#print axioms geometricMargin
#print axioms reverseProduct
#print axioms gammaEnvelope
#print axioms qEnvelope
#print axioms cubicCorrection
#print axioms gammaMoment
#print axioms errorExponent
#print axioms nearPole
#print axioms seamCurvature
#print axioms seamLocation
#print axioms seamDifference
end EffectiveTangent69
