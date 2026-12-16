import Std
namespace HeinzCompressionEndpoint14

-- In the nontrivial two-projection block, the characteristic discriminant
-- of (I-PQ)^*(I-PQ) is 4s-3s^2.
theorem blockDiscriminant (s : Rat) :
    (2-s)^2-4*(1-s)^2 = 4*s-3*s^2 := by grind

theorem upperGapSquare (s : Rat) :
    (s+2/3)^2-(4*s-3*s^2) = 4*(s-1/3)^2 := by grind

theorem charAtFourThirds (s : Rat) :
    (4/3)^2-(2-s)*(4/3)+(1-s)^2 = (s-1/3)^2 := by grind

-- Rational arithmetic for the fixed 3 by 3 rank-two dilation witness.
theorem witnessNormRatio :
    ((11/12*3+(-1/4)*(-2))^2+((-1/12)*3+3/4*(-2))^2)/(3^2+(-2)^2) = (109:Rat)/104 := by grind

theorem witnessMargin : (1+9/400 : Rat)^2 < 109/104 := by grind

#print axioms blockDiscriminant
#print axioms upperGapSquare
#print axioms charAtFourThirds
#print axioms witnessNormRatio
#print axioms witnessMargin
end HeinzCompressionEndpoint14
