import Std

namespace OddPolylog130
abbrev q : Rat := 1/1000
abbrev l : Rat := 2*q
abbrev r : Rat := q
abbrev s0 (x : Rat) : Rat := x/(1-x)
abbrev s1 (x : Rat) : Rat := x/(1-x)^2
abbrev s2 (x : Rat) : Rat := x*(1+x)/(1-x)^3

theorem endpointT : (37 : Rat)^2/6480 < 212/1000 ∧ (37 : Rat)/6480 < 6/1000 ∧ (37 : Rat)^2/(2*6480)+37^3/(6*6480^2) < 11/100 := by decide +kernel
theorem endpointPrefix : (31/3 : Rat)*(62/10)-9-54>0 ∧ (2/3 : Rat)*(62/10)-7/3-11/(3*18)>0 ∧ (18 : Rat)/(6*19)-(6/1000)/6>15/100 ∧ (42/10 : Rat)^2<18 ∧ (84/10 : Rat)/(20*(42/10))=1/10 := by decide +kernel
theorem amplitudeBounds : (1/2 : Rat)-(288/100+69/100)/2+1/1000 < -5/4 ∧ (18 : Rat)-1-4/2-11/100>10 := by decide +kernel
theorem circleTail : (2*s0 r+s1 r/18+1/1000 : Rat)<1/10 := by decide +kernel
theorem twoTermTail : s0 l+(19/18 : Rat)*s0 r+s1 r/18 < 4*q := by decide +kernel
theorem centeredTail : (s1 l+s2 r+3*s1 r+2*s0 r)/2 < (5/1000 : Rat) := by decide +kernel
theorem firstMoment : (1+19/18 : Rat)+s0 l+(19/18)*s0 r+s1 r/18<4 := by decide +kernel
theorem bracketProduct : (15 : Rat)+36/1000<20 := by decide +kernel
theorem derivativeSign : (9/10 : Rat)/(2*(1+6/1000)^2)>44/100 ∧ (44/100 : Rat)-5/1000-1/1000-2/(100000000^2)>2/5 := by decide +kernel
theorem prefixMoment : (24 : Rat)/((3/100)^4*100000000^2)<1/1000 := by decide +kernel
theorem bulkCurvature : (142/100 : Rat)*(1-2/1000)>140/100 := by decide +kernel
end OddPolylog130
