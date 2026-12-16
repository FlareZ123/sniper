import Std
namespace KummerPhase126
set_option maxHeartbeats 0
set_option maxRecDepth 10000

def poly (a b : Rat) := 2*a^6-4*a^5-(3*a^3+a^2)*b-(3*a-1)*b*b

theorem edgeIdentity (a : Rat) :
  4*poly a (a*(a-3)/2)=a*a*(a-1)^2*(8*a*a-9*a+9) := by
  unfold poly
  grind
#print axioms edgeIdentity

theorem derivativeRatio (j : Rat) (h : 3 ≤ j) :
  3*(j-1/3) ≤ 4*(j-2)*(j-1) := by
  have h1 : 0 ≤ j-3 := by grind
  have h2 : 0 ≤ 4*j-3 := by grind
  have h3 := Rat.mul_nonneg h1 h2
  grind
#print axioms derivativeRatio

theorem ratioConstants :
  (3:Rat)/(1+1/6)-2 = 4/7 ∧
  (1:Rat)/6*(1+7/2*(4/3))=17/18 ∧ (17:Rat)/18<1 ∧
  (1:Rat)/6*(1+3/2)=5/12 ∧ (5:Rat)/12<1 ∧
  (9:Rat)/(4*3)=3/4 := by decide +kernel
#print axioms ratioConstants

theorem baseCoefficientArithmetic :
  ((7:Rat)/36)/(1/8)=14/9 ∧
  (2:Rat)*(1/6)=1/3 ∧
  (1:Rat)/27+2*(-1/24)*(14/9)+2*(-1/3)*(3/6)+
    (1/4)*(14/9)^2+2*(3/36)=28/81 ∧
  (28:Rat)/81*(8/3)/2=112/243 := by decide +kernel
#print axioms baseCoefficientArithmetic

theorem polyMonotone (a b B : Rat) (ha : 3 ≤ a) (hb : 0 ≤ b) (hB : b ≤ B) :
  poly a B ≤ poly a b := by
  unfold poly
  have ha0 : 0 ≤ a := by grind
  have hB0 : 0 ≤ B := by grind
  have hdiff : 0 ≤ B-b := by grind
  have hsum : 0 ≤ B+b := by grind
  have h1 : 0 ≤ 3*a^3+a^2 := by
    have h2 := Rat.mul_nonneg ha0 ha0
    have h3 := Rat.mul_nonneg h2 ha0
    grind
  have h2 : 0 ≤ 3*a-1 := by grind
  have h3 := Rat.mul_nonneg h1 hdiff
  have h4 := Rat.mul_nonneg hdiff hsum
  have h5 : 0 ≤ B*B-b*b := by grind
  have h6 := Rat.mul_nonneg h2 h5
  grind
#print axioms polyMonotone

theorem nonrealWindow :
  ((5:Rat)/4)^5*((5/4)+1)/((5/4)-1)*
    (1-(4:Rat)/5)*(1-((4:Rat)/5)^2)*(1-((4:Rat)/5)^3) = 4941/5120 ∧
  (4941:Rat)/5120<1 := by decide +kernel
#print axioms nonrealWindow
end KummerPhase126
