import Std

namespace OddStaircase130

theorem entropyGap : (1/10 : Rat)*(2/5)/(47*69*94)>1/10^7 ∧ (1/10 : Rat)/(47*69)>48/10^11 := by decide +kernel
theorem largeTDerivative : (11/900 : Rat)*(1+1/45000)<13/1000 ∧ (3/2 : Rat)/900*(1+1/45000)<2/1000 ∧ (98/100 : Rat)*(99/100)/121>1/1000 := by decide +kernel
theorem smallTDerivative : (3 : Rat)/(5/4*3-1/4)=6/7 ∧ (21/7 : Rat)-13/7>1 ∧ (5/4 : Rat)*2/(1+5/4*2)>1/2 := by decide +kernel
end OddStaircase130
