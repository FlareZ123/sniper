import Std

/-! Small exact coefficient-support checks for the three-double case.
The analytic Vandermonde reduction, Newton identities and quartic census
are not formalized here. Indices are Laurent exponents modulo 8. -/
namespace NineHeavy56

def traceSupport (i : Fin 8) : Prop := i.val = 7 ∨ i.val = 0 ∨ i.val = 1

def secondSupport (i : Fin 8) : Prop :=
  i.val = 7 ∨ i.val = 0 ∨ i.val = 1 ∨ i.val = 2

def cleanTraceSupport (i : Fin 8) : Prop := i.val = 0 ∨ i.val = 1

instance (i : Fin 8) : Decidable (traceSupport i) := by unfold traceSupport; infer_instance
instance (i : Fin 8) : Decidable (secondSupport i) := by unfold secondSupport; infer_instance
instance (i : Fin 8) : Decidable (cleanTraceSupport i) := by unfold cleanTraceSupport; infer_instance

-- The s^(-3) coefficient in T^3 is exactly D^3.
theorem cubeIndex : ∀ i j k : Fin 8,
  traceSupport i → traceSupport j → traceSupport k →
  (i.val+j.val+k.val)%8=5 → i.val=7 ∧ j.val=7 ∧ k.val=7 := by decide

-- T*U has no s^(-3) coefficient.
theorem productIndex : ∀ i j : Fin 8,
  traceSupport i → secondSupport j → (i.val+j.val)%8≠5 := by decide

-- The s^(-2) coefficient of U^2 is exactly E^2.
theorem squareIndex : ∀ i j : Fin 8,
  secondSupport i → secondSupport j →
  (i.val+j.val)%8=6 → i.val=7 ∧ j.val=7 := by decide

-- With D=0, T^2 U and T^4 have no s^(-2) term.
theorem mixedIndex : ∀ i j k : Fin 8,
  cleanTraceSupport i → cleanTraceSupport j → secondSupport k →
  (i.val+j.val+k.val)%8≠6 := by decide

theorem fourthIndex : ∀ i j k l : Fin 8,
  cleanTraceSupport i → cleanTraceSupport j → cleanTraceSupport k →
  cleanTraceSupport l → (i.val+j.val+k.val+l.val)%8≠6 := by decide

-- The isolated coefficients can vanish only for D=0 and E=0 in F_17.
theorem cubeZero : ∀ x : Fin 17, (x.val*x.val*x.val)%17=0 → x.val=0 := by decide

theorem squareZero : ∀ x : Fin 17, (x.val*x.val)%17=0 → x.val=0 := by decide

-- Scalar Newton identities used for any two heights, checked over F_17.
theorem doubleThird : ∀ x y : Fin 17,
  (2*(x.val^3+y.val^3)+(x.val+y.val)^3)%17 =
  (3*(x.val+y.val)*(x.val^2+y.val^2))%17 := by decide

theorem doubleFourth : ∀ x y : Fin 17,
  (2*(x.val^4+y.val^4)+(x.val+y.val)^4)%17 =
  ((x.val^2+y.val^2)^2+2*(x.val+y.val)^2*(x.val^2+y.val^2))%17 := by decide

#print axioms cubeIndex
#print axioms productIndex
#print axioms squareIndex
#print axioms mixedIndex
#print axioms fourthIndex
#print axioms cubeZero
#print axioms squareZero
#print axioms doubleThird
#print axioms doubleFourth
end NineHeavy56
