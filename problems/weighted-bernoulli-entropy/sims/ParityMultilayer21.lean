import Lean

namespace ParityMultilayer21

-- Rational hyperbolic identities (B=b^2, V=v^2).
theorem shiftedSechNumerator (B V : Int) :
    1-B*V-2*(1-V) = -1+V*(2-B) := by grind only

theorem shiftedSechLoss (B V : Int) :
    (1-B*V)-(1-V) = V*(1-B) := by grind only

theorem derivativeSquare (a b : Int) :
    b*b-8*a*(b-2*a) = (4*a-b)*(4*a-b) := by grind only

theorem derivativeBound (a b : Int) :
    8*a*(b-2*a) ≤ b*b := by
  have h : 0 ≤ (4*a-b)*(4*a-b) := by
    by_cases hz : 0 ≤ 4*a-b
    · exact Int.mul_nonneg hz hz
    · have hneg : 4*a-b ≤ 0 := by omega
      exact Int.mul_nonneg_of_nonpos_of_nonpos hneg hneg
  grind only [derivativeSquare a b]

theorem psiUpperExponential :
    36*40^3 < 6*40^3+6*79*40^2+3*79^2*40+79^3 := by decide

theorem psiUpperConstant :
    40*(5*5-8*8) = -39*40 := by decide

theorem slowCoefficient (m s : Int) :
    m*(1-s*s)-m*(m-2)*s*s = m-m*(m-1)*s*s := by grind only

theorem noiseChain (m s y vp vpp : Int) :
    y*y*vpp-2*s*y*vp-2*(m-1)*s*y*vp = y*y*vpp-2*m*s*y*vp := by grind only

#print axioms shiftedSechNumerator
#print axioms shiftedSechLoss
#print axioms derivativeSquare
#print axioms derivativeBound
#print axioms psiUpperExponential
#print axioms psiUpperConstant
#print axioms slowCoefficient
#print axioms noiseChain
end ParityMultilayer21
