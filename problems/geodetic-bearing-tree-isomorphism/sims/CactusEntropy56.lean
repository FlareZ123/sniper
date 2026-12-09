import Std

namespace CactusEntropy56

-- The seven groups of rational guard inequalities, cleared of positive denominators.
-- lambda = 169/125. No square-root or analytic claims are formalized here.

theorem unarySum : 169*5 >= 3*125 ∧
    25*(169*5-3*125)^2 >= 13*(125*5)^2 := by decide
theorem unaryAxis : 9*169^2 >= 13*125^2 := by decide
theorem doubleSum : 5*169^3 >= 6*125^3 ∧
    5*(5*169^3-6*125^3)^2 >= 8*(5*125^3)^2 := by decide
theorem doubleAxis : 9*169^6 >= 40*125^6 := by decide
theorem unaryLeaf : 169^3 >= 125^3 ∧
    (169^3-125^3)^2 >= 2*125^6 ∧ 9*169^6 >= 50*125^6 := by decide
theorem cherry : 3*169^4 >= 10*125^4 := by decide
theorem leafUnaryLeaf : 3*169^5 >= 10*125^5 ∧ 169^5 >= 2*125^5 ∧
    (169^5-2*125^5)^2 >= 5*125^10 ∧ 9*169^10 >= 125*125^10 := by decide

#print axioms unarySum
#print axioms unaryAxis
#print axioms doubleSum
#print axioms doubleAxis
#print axioms unaryLeaf
#print axioms cherry
#print axioms leafUnaryLeaf

end CactusEntropy56
