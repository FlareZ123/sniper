import Std

namespace EntireMonotone77
abbrev l : Rat := 3/100
abbrev r : Rat := 1/100
abbrev s0 : Rat := r/(1-r)
abbrev s1 : Rat := r/(1-r)^2
abbrev s2 : Rat := r*(1+r)/(1-r)^3
abbrev s3 : Rat := r*(1+4*r+r*r)/(1-r)^4

theorem edgeIndexBound : (2*(21/5 : Rat)+1)^2/64<7/5 := by decide +kernel
theorem curvatureLoss : (1/1000 : Rat)+2/1000000<1/500 := by decide +kernel
theorem circleTail : (2*(1/16 : Rat)/(1-1/16))+(1/16)/(1-1/16)^2<1/4 := by decide +kernel
theorem innerAmplitude : (50/3 : Rat)*(11/4)/64<3/4 := by decide +kernel
theorem twoTermTail : 3/(1-3*(1/200 : Rat))+2/(1-1/200)+1/(1-1/200)^2<7 := by decide +kernel
theorem twoTermValue : 3/(1-3*(1/200 : Rat))+1/(1-1/200)<5 := by decide +kernel
theorem centralSuccessor : (4/5 : Rat)-8/200>3/4 := by decide +kernel
theorem centeredTail : l/(1-l)^2+2*(5/4*s0+3/2*s1+1/4*s2)<(1/10 : Rat) := by decide +kernel
theorem firstMoment : 1+2*(5/4 : Rat)+l/(1-l)+2*(5/4*s0+1/4*s1)<6 := by decide +kernel
theorem thirdMoment : 1+2*(5/4 : Rat)^3+l/(1-l)+2/64*(125*s0+75*s1+15*s2+s3)<6 := by decide +kernel
theorem coefficientCorrection : (3/1000 : Rat)*(7/5)+6/1000<11/1000 := by decide +kernel
theorem derivativeSign : (1/2 : Rat)*(3/4-1/10)-12/1000>3/10 := by decide +kernel
theorem bulkCurvature : (142/100 : Rat)*(1-2/999)/(1+2/(999^2*64))>140/100 := by decide +kernel
theorem transferLoss : (1/100 : Rat)+1/1000+1/1000<3/100 := by decide +kernel
end EntireMonotone77
