import Std

/-! Rational comparisons for the effective large-odd-t transfer.
    Analytic bounds, coefficient positivity, Rouché, and the bulk dependency
    are in the written proof; this file certifies the scalar arithmetic. -/
namespace EntireTransfer77

def q : Rat := 1/16

theorem coeffLogBound : (1/4 : Rat)+1/(64*11^4)<26/100 := by decide +kernel
theorem tailRatio : (1/2 : Rat)+1/(8*64*11)<3/5 := by decide +kernel
theorem weightedTail : (3/5 : Rat)^64<q ∧ 2*(1+q/(1-q)+q/(22*(1-q)^2))<3 := by decide +kernel
theorem circleMoments : 1+2*q/(1-q)+q/(1-q)^2 < (5/4 : Rat) := by decide +kernel

theorem firstTermExponents :
  (1/(16*11^2) : Rat)<1/1000 ∧
  (2*(21/5)*(11/10) : Rat)<(15/100)*64 ∧
  (1/2-15/100-1/1000 : Rat)>1/3 ∧
  (3/10-1/1000 : Rat)>1/4 := by decide +kernel

theorem perturbation : (24/12000 : Rat)=1/500 ∧ (1/500+1/2000 : Rat)=1/400 := by decide +kernel
theorem bracket : (8/25+5/400 : Rat)<34/100 ∧ (8/200+5/(400*11) : Rat)<1/6 := by decide +kernel
theorem criticalGap : (5/400 : Rat)<1/50 ∧ (3/2*3 : Rat)<5 := by decide +kernel
theorem gates : (4/3 : Rat)^64/(9*64^2)>2 ∧ (11/12 : Rat)^64<1/2 := by decide +kernel
theorem constantDominance : (50/3 : Rat)*(11/4)/64<3/4 ∧ 2*(3/4 : Rat)^64+6*(11/4)/64<1 := by decide +kernel
theorem logConcaveTail : (142/100 : Rat)*(1-2/1000)/(1+2/(1000^2*64))>140/100 := by decide +kernel
theorem prefixTail : (1/2 : Rat)^64+(51/100 : Rat)^64<1/1000 := by decide +kernel

end EntireTransfer77
