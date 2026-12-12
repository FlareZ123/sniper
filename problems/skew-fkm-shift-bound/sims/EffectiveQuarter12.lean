import Std
namespace EffectiveQuarter12

-- Reference tail recurrence, after clearing denominators.
theorem tailRatio (m g h : Int) :
    (h+1-g)*(m-h) - (h-g)*(m-h) = m-h := by grind

-- Relative multiplier used to compare reference and Euler ratios.
theorem referenceMultiplier (h g : Int) :
    (h+1-g)*h - (h-g)*(h+1) = g := by grind

theorem shrinkMean (m h : Int) (hm : 10000 ≤ m) (hh : 500 ≤ h) :
    0 ≤ h*(m-2)-320*m := by
  have p : 0 ≤ (h-500)*(m-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem smallRangeMultiplier (h : Int) (hh : 25 ≤ h) :
    20*h ≤ (h+1)*(h-2) := by
  have p : 0 ≤ (h-25)*(h+4) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem smallRangeProduct (h : Int) (hh : 1 ≤ h) :
    3*(10*h+1)*(9*h+1) ≤ 90*h*(3*h+1) := by
  have p : 0 ≤ (h-1)*33 := Int.mul_nonneg (by omega) (by decide)
  grind

theorem topRangeMultiplier : (12*23*23*5000 : Nat) > 10*25*25*5001 := by decide

theorem middleGrowth : (207*64*13 : Nat) > 250*49*14 := by decide

theorem lateGrowth : (743*48*48*60 : Nat) > 1000*41*41*61 := by decide

theorem earlyGrowth : (30*83 : Nat) > 11*208 := by decide

theorem highExponent : (17*17 : Nat) = 31*9+10 := by decide
-- Exact rational arithmetic: upper bound on exp(6/11)*(12/11)/(1-1/33000).
-- The exponential upper bound at x=6/11 is 3967/2299.
theorem radixBudget : (3967*12*33000*10 : Nat) < 2299*11*32999*19 := by decide

#print axioms tailRatio
#print axioms referenceMultiplier
#print axioms shrinkMean
#print axioms smallRangeMultiplier
#print axioms smallRangeProduct
#print axioms topRangeMultiplier
#print axioms middleGrowth
#print axioms lateGrowth
#print axioms earlyGrowth
#print axioms highExponent
#print axioms radixBudget
end EffectiveQuarter12
