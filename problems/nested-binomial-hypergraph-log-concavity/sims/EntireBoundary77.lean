import Std

namespace EntireBoundary77
abbrev q : Rat := 1/150
abbrev l : Rat := 6*q
abbrev r : Rat := 2*q
abbrev s0 : Rat := r/(1-r)
abbrev s1 : Rat := r/(1-r)^2
abbrev s2 : Rat := r*(1+r)/(1-r)^3

theorem indexBounds : (2*(21/5 : Rat)+1)^2/64<7/5 ∧ (2*(21/5 : Rat)+1)/64<3/20 := by decide +kernel
theorem curvatureLoss : (1 : Rat)+6/64<11/10 := by decide +kernel
theorem circleTail : (2*(1/12 : Rat)/(1-1/12))+(1/12)/(4*(1-1/12)^2)<1/4 := by decide +kernel
theorem amplitudeLoss : (7/5 : Rat)/2+(7/5)*(3/20)/6=147/200 := by decide +kernel
theorem innerAmplitude : (12/64^2 : Rat)+6/64<1/10 := by decide +kernel
theorem factorialBound : (11/4 : Rat)*64*(4/9)^64<1/1000 := by decide +kernel
theorem twoTermTail : 3/(1-3*q)+2/(1-q)+1/(1-q)^2<7 := by decide +kernel
theorem twoTermValue : 3/(1-3*q)+1/(1-q)<5 := by decide +kernel
theorem centralSuccessor : (4/5 : Rat)-8*q>7/10 := by decide +kernel
theorem centeredTail : l/(1-l)^2+2*(5/4*s0+3/2*s1+1/4*s2)<(3/20 : Rat) := by decide +kernel
theorem firstMoment : 1+2*(5/4 : Rat)+l/(1-l)+2*(5/4*s0+1/4*s1)<6 := by decide +kernel
theorem risingCorrection : (72/64^2 : Rat)+9*3*q/(64*4)+1/2*(3*q)^2+1/1000<1/50 := by decide +kernel
theorem derivativeSign : (1/2 : Rat)*(7/10/(1+3/20)^2-3/20)-1/50>1/6 := by decide +kernel
theorem uniformPeakUpper : (12*(3/20) : Rat)/64^2<1/1000 := by decide +kernel
theorem bulkFactorLoss : (24/64^2 : Rat)+(24/64^3)^2<7/1000 := by decide +kernel
theorem bulkCurvature : (142/100 : Rat)*(1-(7/1000)/(4/5))>140/100 := by decide +kernel
end EntireBoundary77
