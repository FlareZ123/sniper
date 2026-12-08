import Lean

namespace Rank16Margin97

-- All quantities below are exact rationals or universal polynomial identities.
-- The analytic norm/spectral/PSD estimates are established in the manuscript.

def d : Rat := 1 / 1000000000000
def t : Rat := 1 / 1000000

theorem deltaSquare : d = t^2 := by simp only [d, t]; grind

theorem pointwiseBalance : (60:Rat)*t+(465/2)*d < 1/1000 := by simp only [d, t]; grind

theorem atomLower : (1-1/1000:Rat)/16 > 1/17 := by grind

theorem atomUpper : (1+1/1000:Rat)/16 < 1/15 := by grind

theorem totalBalance : (31:Rat)^2 > (1+14/15)*480 := by grind

theorem totalBalanceWithRemainder : (61/2:Rat)^2 > (1+14/15)*480 ∧ (61/2)*t+480*d < 31*t := by simp only [d, t]; grind

theorem atomSquareSum : (1/16:Rat)+(31/16)^2*d < 1/15 := by simp only [d]; grind

theorem deficitSum : (32:Rat)*(31/16)^2*d+32*t+64*d < 33*t := by simp only [d, t]; grind

theorem deficitLower : (2/17:Rat)^2-33*t > (1/9)^2 := by simp only [t]; grind

theorem signAgreement : (4:Rat)*(2/15)*240*d < (2/9)^2 := by simp only [d]; grind

theorem deficitDenominator : (2/17:Rat)+1/9 > 2/9 := by grind

theorem rootDenominator : (1/17:Rat)>(1/5)^2 := by grind

theorem productNorm : (4:Rat)*(31/16)/(1/5+1/4) < 18 := by grind

theorem perturbNorm : (4:Rat)*(1/15)*240 = 8^2 := by grind

theorem matrixNorm : (8:Rat)*((9/2)*33+18+8)+48*(31/16) < 1500 := by grind

theorem tailRoot : (16/5:Rat)^2>10 := by grind

theorem topSquare : (16:Rat)*(16/5)*(1500*t) = 48/625 := by simp only [t]; grind

theorem topRoot : (7/25:Rat)^2 > 48/625 := by grind

theorem exactSpectralProjection : (8+7/25:Rat)^2*(48/625)+(8+1500*t)^2*(1500*t)^2 < 8 := by simp only [t]; grind

theorem procrustesNorm : (2:Rat)*(1500*t/8)^2 < (27/100000)^2 := by simp only [t]; grind

theorem sqrtMomentTransfer : (6:Rat)^2*3*462*15*(27/100000)^2 < (1/4)^2 := by grind

theorem sqrtGap : (9/4:Rat)^2 < 6 := by grind

theorem contradictionMargin : (240:Rat)*d < 4/(16*462) := by simp only [d]; grind

theorem reserveValue : (15:Rat)*d/64 = 15/64000000000000 := by simp only [d]; grind

-- Coordinatewise square expansion of the binary cubic residual terms.
theorem coefficientFour (u v r s : Int) :
  (r-u)^2+2*(s-v)*v = u^2-2*v^2-2*u*r+2*v*s+r^2 := by grind

theorem coefficientDifference (u v r s : Int) :
  2*u*(s-v)-2*v*(r-u)=2*u*s-2*v*r := by grind

theorem pairResidual (r s : Int) : (r+s)^2+(r-s)^2=2*(r^2+s^2) := by grind

theorem actionBalance (a e : Int) :
  360*a+24*(17*a-2+e)=48*(16*a-1)+24*e := by grind

theorem capSquare (a b e : Int) :
  (2*a*b+2*a*e)^2 = 4*a^2*b^2+8*a^2*b*e+4*a^2*e^2 := by grind

theorem diagonalResidual : (3:Int)^2+15-8*3=0 := by grind

theorem spectralTraceIdentity (T Q : Int) :
  (384-Q)-16*(48-T)+6*64 = 16*T-Q := by grind

theorem sphericalIdentity (a b c : Rat) :
  (5/32)*(2*a+2*b+4*a+12*b+4*c)-(9*a+9*b+2*c)/48 =
  (3*a+6*b+c)/12+(4*a+12*b+4*c)/8 := by grind

#print axioms deltaSquare
#print axioms pointwiseBalance
#print axioms atomLower
#print axioms atomUpper
#print axioms totalBalance
#print axioms totalBalanceWithRemainder
#print axioms atomSquareSum
#print axioms deficitSum
#print axioms deficitLower
#print axioms signAgreement
#print axioms deficitDenominator
#print axioms rootDenominator
#print axioms productNorm
#print axioms perturbNorm
#print axioms matrixNorm
#print axioms tailRoot
#print axioms topSquare
#print axioms topRoot
#print axioms exactSpectralProjection
#print axioms procrustesNorm
#print axioms sqrtMomentTransfer
#print axioms sqrtGap
#print axioms contradictionMargin
#print axioms reserveValue
#print axioms coefficientFour
#print axioms coefficientDifference
#print axioms pairResidual
#print axioms actionBalance
#print axioms capSquare
#print axioms diagonalResidual
#print axioms spectralTraceIdentity
#print axioms sphericalIdentity

end Rank16Margin97
