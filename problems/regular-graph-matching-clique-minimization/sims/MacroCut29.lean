import Std
namespace MacroCut29
-- Two hub fractions a,b, either merge below 1 or saturate one at 1.
theorem mergeSquare (a b : Rat) :
    (a+b)^2-a^2-b^2=2*a*b := by grind

theorem mergeProduct (a b : Rat) :
    (1-2*a)*(1-2*b)-(1-2*(a+b))=4*a*b := by grind

theorem saturateSquare (a b : Rat) :
    1+(a+b-1)^2-a^2-b^2=2*(1-a)*(1-b) := by grind

theorem saturateProduct (a b : Rat) :
    (1-2*a)*(1-2*b)-(-1)*(1-2*(a+b-1))=4*(1-a)*(1-b) := by grind

theorem mergeGap (a b p : Rat) (ha : 0 <= a) (hb : 0 <= b) (hp : p <= 1) :
    -((a+b)^2-a^2-b^2)/2 + p*((1-2*a)*(1-2*b)-(1-2*(a+b)))/4 <= 0 := by
  have h : 0 <= a*b*(1-p) := Rat.mul_nonneg (Rat.mul_nonneg ha hb) (by grind)
  grind

theorem saturateGap (a b p : Rat) (ha : a <= 1) (hb : b <= 1) (hp : p <= 1) :
    -(1+(a+b-1)^2-a^2-b^2)/2 + p*((1-2*a)*(1-2*b)-(-1)*(1-2*(a+b-1)))/4 <= 0 := by
  have h : 0 <= (1-a)*(1-b)*(1-p) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) (by grind)) (by grind)
  grind

def logLower : Rat := 842/1215
def logUpper : Rat := 23581/34020

theorem star37_5 :
    logUpper - 1/2 + (3/8)*(1-3/8)/2 - (1-3/8)*(1-1/250)/2 < 0 := by decide +kernel

theorem rootLower : logUpper - 1 + (378/1000) - (378/1000)^2/2 < 0 := by decide +kernel

theorem rootUpper : logLower - 1 + (379/1000) - (379/1000)^2/2 > 0 := by decide +kernel

#print axioms mergeSquare
#print axioms mergeProduct
#print axioms saturateSquare
#print axioms saturateProduct
#print axioms mergeGap
#print axioms saturateGap
#print axioms star37_5
#print axioms rootLower
#print axioms rootUpper
end MacroCut29
