import Std

namespace SunWeightedFour131

-- The all-field Hadamard reduction uses these integer polynomial identities;
-- the passage to a field of characteristic different from two is in the proof.
theorem hadamardXsubY (a b c d : Int) :
    (a+b-c-d)-(a+c-b-d) = 2*(b-c) := by omega

theorem hadamardXaddY (a b c d : Int) :
    (a+b-c-d)+(a+c-b-d) = 2*(a-d) := by omega

theorem hadamardInverseA (a b c d : Int) :
    (a+b+c+d)+(a+b-c-d)+(a+c-b-d)+(a+d-b-c) = 4*a := by omega

theorem hadamardCentered (a b c d : Int) :
    2*(b+2*c+3*d)-3*(a+b+c+d) = -2*(a+b-c-d)-(a+c-b-d) := by omega

def val13 (a : Fin 4) : Nat := [0,1,3,4][a.val]!
def occurs13 (s : Fin 13) : Prop :=
    ∃ a b c : Fin 4, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      (val13 a+2*val13 b+3*val13 c)%13 = s.val

instance (s : Fin 13) : Decidable (occurs13 s) := by unfold occurs13; infer_instance

theorem val13Injective : ∀ a b : Fin 4, val13 a = val13 b → a = b := by decide

theorem exactImage13 : ∀ s : Fin 13,
    occurs13 s ↔ (s.val = 0 ∨ s.val = 1 ∨ s.val = 2 ∨ s.val = 4 ∨ s.val = 5 ∨ s.val = 6 ∨ s.val = 7 ∨ s.val = 9 ∨ s.val = 10 ∨ s.val = 11) := by decide

theorem missing13 : ¬ occurs13 ⟨3, by decide⟩ ∧ ¬ occurs13 ⟨8, by decide⟩ ∧
    ¬ occurs13 ⟨12, by decide⟩ := by decide

#print axioms hadamardXsubY
#print axioms hadamardXaddY
#print axioms hadamardInverseA
#print axioms hadamardCentered
#print axioms val13Injective
#print axioms exactImage13
#print axioms missing13
end SunWeightedFour131
