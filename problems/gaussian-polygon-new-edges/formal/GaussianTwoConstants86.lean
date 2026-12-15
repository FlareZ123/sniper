import Std
namespace GaussianTwoConstants86

def atanPartial (z : Rat) (n : Nat) : Rat :=
  (List.range n).foldl (fun s j =>
    s + (if j%2=0 then 1 else -1)*z^(2*j+1)/((2*j+1:Nat):Rat)) 0

theorem piInterval :
  (314159265:Rat)/10^8 < 16*atanPartial (1/5) 16-4*atanPartial (1/239) 17 ∧
  16*atanPartial (1/5) 17-4*atanPartial (1/239) 16 < (314159266:Rat)/10^8 := by decide +kernel

theorem normalizerConstant : 1016^2*314159265^3 > 32*1000^2*10^24 := by decide +kernel
theorem tailConstant : 2^18*10^8 < 12*5^18 := by decide +kernel
theorem segmentMargin : (35:Rat)/(9*(3142/1000)^2*(1415/1000)) > 275/1000 ∧
    (1415/1000:Rat)^2>2 ∧ (314159266:Rat)/10^8<3142/1000 := by decide +kernel

#print axioms piInterval
#print axioms normalizerConstant
#print axioms tailConstant
#print axioms segmentMargin
end GaussianTwoConstants86
