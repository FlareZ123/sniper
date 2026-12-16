import Std

namespace GapBounds60

theorem sharpenedRatio : 325*19 < (101*63 : Nat) := by decide

theorem tailBound : (1586352157072064096167 : Nat) < 1822590012318373380096 := by decide

theorem residualRatio : (66*66 : Nat) < 12*13*49 := by decide

theorem residualOdd26 :
  44 * (2 * 22^25 + 66^25) < (7^26 : Nat) * 15511210043330985984000000 := by decide

theorem residualEven28 :
  10 * 44^2 * (2 * 22^26 + 66^26) < (7^28 : Nat) * 27 * 403291461126605635584000000 := by decide

#print axioms sharpenedRatio
#print axioms tailBound
#print axioms residualRatio
#print axioms residualOdd26
#print axioms residualEven28
end GapBounds60
