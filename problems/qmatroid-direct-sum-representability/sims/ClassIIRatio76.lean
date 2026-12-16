import Std

namespace ClassIIRatio76

def matrixOne (q : Nat) : Nat := (q+1)*(q*q-1)*(q*q-q)
def matrixInv (q : Nat) : Nat := (q^4-1)^2 - (q+1)*(q*q-1)^2 - (q*q-1)*(q*q-q)*(q-1)
def outsideRatio (q : Nat) : Nat := matrixOne q / (q*q-1) + (matrixInv q-matrixOne q)/(q-1)
def affineRatio (q : Nat) : Nat := q*(q+1)*(q^3+q^2+2*q-1)
def graphCount (q : Nat) : Nat := q*q*(q-2)^2*(q-1)*(q+1)^2/3

-- Exact scalar census identities; the geometric orbit reduction is in prose.
theorem ternary_ratio : outsideRatio 3 = 3*2*492 ∧ affineRatio 3 = 492 := by decide
theorem quaternary_ratio : outsideRatio 4 = 4*3*1740 ∧ affineRatio 4 = 1740 := by decide
theorem ternary_extensions : graphCount 3 = 96 ∧ 93*96*27*13 = 3133728 ∧ 93*492 = 45756 := by decide
theorem quaternary_extensions : graphCount 4 = 1600 ∧ 250*1600*64*21 = 537600000 ∧ 250*1740 = 435000 := by decide

-- Polynomial identity with denominators cleared, before division.
-- It holds over the integers and avoids truncated natural subtraction.
theorem matrix_formula (q : Int) :
  (q^4-1)^2 - (q+1)*(q*q-1)^2 - (q*q-1)*(q*q-q)*(q-1)
    = q^3*(q-1)^2*(q+1)*(q^2+q+2) := by
  grind

theorem ratio_formula (q : Int) :
  (q+1)*(q*q-1)*(q*q-q)*(q-1) +
  (q^3*(q-1)^2*(q+1)*(q^2+q+2)-(q+1)*(q*q-1)*(q*q-q))*(q*q-1)
    = (q*q-1)*(q-1)*q*q*(q-1)*(q+1)*(q^3+q^2+2*q-1) := by
  grind

#print axioms ternary_ratio
#print axioms quaternary_ratio
#print axioms ternary_extensions
#print axioms quaternary_extensions
#print axioms matrix_formula
#print axioms ratio_formula
end ClassIIRatio76
