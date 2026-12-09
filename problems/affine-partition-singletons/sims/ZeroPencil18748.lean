import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace ZeroPencil18748
theorem excessCoarse (e : Nat) (h : 198+17*e <= 17*122-102*e) : e <= 15 := by omega
theorem zeroPairContradiction : forall e : Fin 16, 2 <= e.val ->
  (110-7*e.val)^2 < 36*(296-18*e.val) := by decide
theorem zeroMinThree : forall e : Fin 2,
  (110-7*e.val)^2 < 48*(296-18*e.val) := by decide
theorem zeroMinTwo : forall e : Fin 2,
  110-7*e.val < 2+9*(16-e.val) := by decide
theorem minCrossTwo : forall a : Fin 10, 2 <= a.val ->
  18 <= a.val*(11-a.val) := by decide
theorem minCrossThree : forall a : Fin 9, 3 <= a.val ->
  24 <= a.val*(11-a.val) := by decide
theorem intermediateChoices : forall i : Fin 10, 1 <= i.val ->
  12*((12*(11-i.val))%17) <= 43 -> i.val=1 ∨ i.val=8 := by decide
theorem intermediateLineCount : forall k : Fin 19,
  (18+7*k.val)%17=11 -> k.val=16 := by decide
theorem intermediateCost (k : Nat) (h : k=16) : 210 < 18*9+7*k := by omega
theorem cleanWeighted15 : 307-18*10 > (45*44/2)/78 := by decide
theorem cleanUnweighted13 : 307-18*13 > (41*40/2)/78 := by decide
theorem splitCentral : forall a b c : Fin 5,
  8*(a.val+b.val)+c.val=11 -> c.val=3 ∧ a.val+b.val=1 := by decide
#print axioms excessCoarse
#print axioms zeroPairContradiction
#print axioms zeroMinThree
#print axioms zeroMinTwo
#print axioms minCrossTwo
#print axioms minCrossThree
#print axioms intermediateChoices
#print axioms intermediateLineCount
#print axioms intermediateCost
#print axioms cleanWeighted15
#print axioms cleanUnweighted13
#print axioms splitCentral
end ZeroPencil18748
