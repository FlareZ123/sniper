import Std

-- Unreduced positive rational fractions, compared by cross multiplication.
-- This avoids native_decide and any trusted external arithmetic.
structure Frac where
  num : Nat
  den : Nat

def add (a b : Frac) : Frac := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def mul (a b : Frac) : Frac := ⟨a.num*b.num,a.den*b.den⟩
def div (a b : Frac) : Frac := ⟨a.num*b.den,a.den*b.num⟩
def sub (a b : Frac) : Frac := ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩
def lt (a b : Frac) : Prop := a.num*b.den < b.num*a.den
def eq (a b : Frac) : Prop := a.num*b.den = b.num*a.den
def expUpper (x : Frac) : Frac := add (add ⟨1,1⟩ x) (div (mul x x) (mul ⟨2,1⟩ (sub ⟨1,1⟩ (div x ⟨3,1⟩))))
def expLower3 (x : Frac) : Frac := add (add (add ⟨1,1⟩ x) (div (mul x x) ⟨2,1⟩)) (div (mul (mul x x) x) ⟨6,1⟩)

theorem planeMajorantFactor : lt (add ⟨1,1⟩ (div ⟨2,25⟩ (sub ⟨1,1⟩ ⟨4,25⟩))) ⟨2,1⟩ := by unfold lt; decide

theorem higherTreeTail : eq (div (mul ⟨1,5⟩ ⟨1,5⟩) (sub ⟨1,1⟩ ⟨1,5⟩)) ⟨1,20⟩ := by unfold eq; decide

theorem higherForestTail : eq (div ⟨1,20⟩ (sub ⟨1,1⟩ ⟨2,25⟩)) ⟨5,92⟩ := by unfold eq; decide

theorem forestValueUpper : lt (expUpper ⟨9,20⟩) ⟨8,5⟩ := by unfold lt; decide

theorem rootExponentUpper : lt (add ⟨3,5⟩ ⟨5,92⟩) ⟨2,3⟩ := by unfold lt; decide

theorem rootValueUpper : lt (expUpper ⟨2,3⟩) ⟨2,1⟩ := by unfold lt; decide

theorem characteristicForestLower : lt ⟨7,4⟩ (expLower3 ⟨4,7⟩) := by unfold lt; decide

theorem characteristicRatioLower : eq (add (add ⟨7,4⟩ (div (mul ⟨3,4⟩ ⟨3,4⟩) ⟨2,1⟩)) (div (mul ⟨1,5⟩ ⟨1,5⟩) ⟨2,1⟩)) ⟨1641,800⟩ := by unfold eq; decide

theorem ratioLowerGap : lt ⟨2,1⟩ ⟨1641,800⟩ := by unfold lt; decide

theorem characteristicRatioUpper : eq (div ⟨1,1⟩ (mul ⟨1,5⟩ ⟨7,4⟩)) ⟨20,7⟩ := by unfold eq; decide

theorem ratioUpperGap : lt ⟨20,7⟩ ⟨3,1⟩ := by unfold lt; decide

#print axioms planeMajorantFactor
#print axioms higherTreeTail
#print axioms higherForestTail
#print axioms forestValueUpper
#print axioms rootExponentUpper
#print axioms rootValueUpper
#print axioms characteristicForestLower
#print axioms characteristicRatioLower
#print axioms ratioLowerGap
#print axioms characteristicRatioUpper
#print axioms ratioUpperGap
