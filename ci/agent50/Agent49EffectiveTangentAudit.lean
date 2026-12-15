import Std

namespace Agent49EffectiveTangentAudit

def W : Rat := 1000000

theorem seamCurvatureEndpoint : W^2 / (W/3+60)^2 > 89/10 := by decide +kernel
theorem seamLocationEndpoint : W/(W/3+40)>29/10 := by decide +kernel
theorem factorLowerEnvelope : (1/5 : Rat)/(1+4/15)^2>1/10 := by decide +kernel
theorem responseMargins :
    (1/6 : Rat)+4/5+1/1000<99/100 ∧
    (64/65 : Rat)+2/1000<99/100 := by decide +kernel
theorem cubicCoefficient : (1/2 : Rat)-2/9=5/18 := by decide +kernel

#print axioms seamCurvatureEndpoint
#print axioms seamLocationEndpoint
#print axioms factorLowerEnvelope
#print axioms responseMargins
#print axioms cubicCoefficient

end Agent49EffectiveTangentAudit
