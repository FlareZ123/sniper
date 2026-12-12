import Std

/-! Exact scalar certificates for the companion all-real three-numerator
    Fox--Wright multiplier theorem. Analytic Gamma, Laplace, Fourier and
    Rouché arguments are proved in the manuscript, not in this file. -/
namespace ThreeNumerator51

-- B in [-1/24,3/16], reference shift a=1/12.
-- |B-a| <= 1/8: 1/24 + 1/12 = 1/8 and 3/16-1/12 = 5/48 < 1/8.
theorem shiftLowerMargin : (1 : Nat)*12*8 + 1*24*8 = 24*12 := by decide
theorem shiftUpperMargin : (3 : Nat)*12*8 - 1*16*8 < 16*12 := by decide
-- Jensen/partial-fraction envelope d(u) <= u^3/720 gives weighted I <= 16/720 = 1/45.
theorem cubicMoment : (16 : Nat)*45 = 720 := by decide
-- 2*1/8 + (2/12)^2/2 + (5/2)/45 = 23/72 < 1/3.
theorem weightedLogMass : (1 : Nat)*18 + 1 + 4 = 23 := by decide
theorem weightedLogMassStrict : (23 : Nat)*3 < 72 := by decide
-- Exp(1/3) <= 1 + 1/3 + 1/18 + 1/162 + (1/1944)/(1-1/15)
-- is strictly below 7/5 (ratio after n=4 <= 1/15).
theorem exponentialMargin : (1 : Nat)*136080 + 45360 + 7560 + 840 + 75 < 190512 := by decide
-- sqrt(2)/(2*pi) < 1/4 using sqrt(2)<3/2 and pi>3.
theorem sqrtTwoBound : (2 : Nat)*4 < 9 := by decide
-- 1/9 + (7/12)*(2/5) = 31/90 < 1/2.
theorem sampleMargin : (1 : Nat)*10 + 7*3 = 31 := by decide
theorem sampleMarginStrict : (31 : Nat)*2 < 90 := by decide

#print axioms shiftLowerMargin
#print axioms shiftUpperMargin
#print axioms cubicMoment
#print axioms weightedLogMass
#print axioms weightedLogMassStrict
#print axioms exponentialMargin
#print axioms sqrtTwoBound
#print axioms sampleMargin
#print axioms sampleMarginStrict
end ThreeNumerator51
