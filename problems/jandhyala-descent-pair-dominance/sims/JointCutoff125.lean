import Std

namespace JointCutoff125
-- All named constants have common denominator 1,000,000.
def L0 : Nat := 810568
def U0 : Nat := 810571
def LD : Nat := 537328
def UD : Nat := 537331
def U1 : Nat := 518946
def Uh : Nat := 418000
def EA : Nat := 2063
def E1 : Nat := 25307
def EH : Nat := 172651
def C1 : Nat := 7230
def CH : Nat := 18880
def T : Nat := 32000
def scale : Nat := 1000000
-- Product inequalities have common denominator scale^2.
def low : Nat := L0 * LD - scale * C1

theorem crossOne : EA * E1 < C1 * C1 := by decide
theorem crossMany : EA * EH < CH * CH := by decide
theorem firstDefectGap : U0 * U1 + scale * C1 < low := by decide
theorem manyDefectGap : U0 * Uh + scale * (CH + T) < low := by decide
theorem twoOneGap : UD * UD + scale * (E1 + T) < low := by decide
theorem twoManyGap : Uh * Uh + scale * (EH + T) < low := by decide
theorem mixedGap : UD * Uh + 500000 * (E1+EH) + scale * T < low := by decide
theorem alternatingCross : U0 * UD + scale * (C1 + T) < L0*L0-scale*EA := by decide
theorem tripleSlope : U1 < LD := by decide
theorem tripleBase : 41*U1+3*(UD-U1) < 40*LD+L0-U1 := by decide
theorem triplePositive : U0 < 40*LD+L0-U1 := by decide

#print axioms crossOne
#print axioms crossMany
#print axioms firstDefectGap
#print axioms manyDefectGap
#print axioms twoOneGap
#print axioms twoManyGap
#print axioms mixedGap
#print axioms alternatingCross
#print axioms tripleSlope
#print axioms tripleBase
#print axioms triplePositive
end JointCutoff125
