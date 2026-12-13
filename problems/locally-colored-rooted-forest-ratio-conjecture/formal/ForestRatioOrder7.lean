import Std

namespace ForestRatioOrder7
structure Frac where
  num : Nat
  den : Nat

def add (a b : Frac) : Frac := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def mul (a b : Frac) : Frac := ⟨a.num*b.num,a.den*b.den⟩
def div (a b : Frac) : Frac := ⟨a.num*b.den,a.den*b.num⟩
def sub (a b : Frac) : Frac := ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩
def lt (a b : Frac) : Prop := a.num*b.den < b.num*a.den
def eq (a b : Frac) : Prop := a.num*b.den = b.num*a.den

theorem criticalRadiusUpper : lt (div ⟨1,1⟩ (mul ⟨1641,800⟩ ⟨7,4⟩)) ⟨2,7⟩ := by unfold lt; decide

theorem planeMajorantAtSixth : eq (mul ⟨1,6⟩ (add ⟨1,1⟩ (div ⟨1,4⟩ (sub ⟨1,1⟩ (mul ⟨2,1⟩ ⟨1,4⟩))))) ⟨1,4⟩ := by unfold eq; decide

theorem forestMajorantAtSixth : eq (div ⟨1,1⟩ (sub ⟨1,1⟩ ⟨1,4⟩)) ⟨4,3⟩ := by unfold eq; decide

theorem smallDerivativeBound : eq (div (sub ⟨4,3⟩ ⟨1,1⟩) ⟨1,6⟩) ⟨2,1⟩ := by unfold eq; decide

theorem rhoSquareSmall : lt (mul ⟨2,7⟩ ⟨2,7⟩) ⟨1,12⟩ := by unfold lt; decide

theorem higherDerivativeBound : eq (div (mul ⟨2,1⟩ (mul ⟨2,7⟩ ⟨2,7⟩)) (sub ⟨1,1⟩ ⟨2,7⟩)) ⟨8,35⟩ := by unfold eq; decide

theorem higherDerivativeRelative : eq (div ⟨8,35⟩ ⟨7,4⟩) ⟨32,245⟩ := by unfold eq; decide

theorem thetaLower : eq (div ⟨7,4⟩ ⟨20,7⟩) ⟨49,80⟩ := by unfold eq; decide

theorem thetaFractionLower : eq (div ⟨49,80⟩ (add ⟨1,1⟩ ⟨49,80⟩)) ⟨49,129⟩ := by unfold eq; decide

theorem firstCorrectionGap : eq (mul ⟨3,2⟩ (mul (sub ⟨1,1⟩ ⟨32,245⟩) ⟨49,129⟩)) ⟨213,430⟩ := by unfold eq; decide

theorem firstCorrectionPositive : lt ⟨0,1⟩ ⟨213,430⟩ := by unfold lt; decide

-- Elementary inequality used in the coefficientwise derivative majorization.
theorem succ_le_pow_two (n : Nat) : n + 1 <= 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

#print axioms criticalRadiusUpper
#print axioms planeMajorantAtSixth
#print axioms forestMajorantAtSixth
#print axioms smallDerivativeBound
#print axioms rhoSquareSmall
#print axioms higherDerivativeBound
#print axioms higherDerivativeRelative
#print axioms thetaLower
#print axioms thetaFractionLower
#print axioms firstCorrectionGap
#print axioms firstCorrectionPositive
#print axioms succ_le_pow_two
end ForestRatioOrder7
