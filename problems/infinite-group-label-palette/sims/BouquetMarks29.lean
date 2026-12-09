import Std

def countAt (a b k : Fin 3) : Int := (if a = k then 1 else 0) + (if b = k then 1 else 0)
def primitive2 (a b c : Fin 3) : Prop :=
  Int.gcd (Int.gcd (countAt a b 0 - countAt b c 0) (countAt a b 1 - countAt b c 1))
    (countAt a b 2 - countAt b c 2) = 1
instance (a b c : Fin 3) : Decidable (primitive2 a b c) := inferInstanceAs (Decidable (_ = 1))
theorem degree_two_primitive : ∀ a b c : Fin 3, primitive2 a b c ↔ a ≠ c := by decide

def admissibleSteps (a b : Fin 3) : Prop := (a.val + b.val) % 3 ≠ 0
instance (a b : Fin 3) : Decidable (admissibleSteps a b) := inferInstanceAs (Decidable (_ ≠ 0))
theorem step_local : ∀ a b : Fin 3, admissibleSteps a b ↔
  ¬ (a = 0 ∧ b = 0) ∧ (a ≠ 0 → b ≠ 0 → a = b) := by decide

def goodPair (N s : Nat) : Prop := Nat.gcd N s = 1 ∧ Nat.gcd N (s-1) = 1
instance (N s : Nat) : Decidable (goodPair N s) := inferInstanceAs (Decidable (_ ∧ _))
theorem no_three : ∀ s : Fin 4, s.val % 2 = 1 → ¬ goodPair 3 s.val := by decide
theorem no_fifteen : ∀ s : Fin 16, s.val % 2 = 1 → ¬ goodPair 15 s.val := by decide
#print axioms degree_two_primitive
#print axioms step_local
#print axioms no_three
#print axioms no_fifteen
