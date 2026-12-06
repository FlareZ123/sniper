import Std

namespace VariablePort54
abbrev C := Fin 3

def count (a b x : C) : Int := (if a = x then 1 else 0) + (if b = x then 1 else 0)
def target (m x : C) : Int := if m = x then 0 else 1

def unit (m a b : C) : Prop :=
  ∃ x : C, x ≠ 2 ∧ (target m x - count a b x = 1 ∨ target m x - count a b x = -1)

instance (m a b : C) : Decidable (unit m a b) := inferInstanceAs (Decidable (∃ x : C, x ≠ 2 ∧ (target m x - count a b x = 1 ∨ target m x - count a b x = -1)))

def link2 (m n a b : C) : Prop := a = b ∨ (a = n ∧ b = m)
instance (m n a b : C) : Decidable (link2 m n a b) := inferInstanceAs (Decidable (a = b ∨ (a = n ∧ b = m)))

theorem selected_inward : ∀ m a c : C, a ≠ m → (c = a ∨ c = m) → unit m a c := by decide

theorem length_two : ∀ m n a b : C, a ≠ m → b ≠ n → link2 m n a b → unit m a b ∧ unit n a b := by decide

theorem length_three : ∀ m n a b : C, a ≠ m → b ≠ n → a ≠ b → ∃ c : C, unit m a c ∧ unit n b c := by decide

theorem background_inward : ∀ m : C, ∃ a b : C, a ≠ b ∧ unit m 2 a ∧ unit m 2 b := by decide

theorem direct_core : ∀ m n : C, m ≠ n → ∃ x : C, x ≠ 2 ∧ (target m x - target n x = 1 ∨ target m x - target n x = -1) := by decide

theorem leaf_background : ∀ m : C, unit m 2 2 := by decide

def next (m : C) : C := ⟨(m.val+1)%3, by omega⟩
def prev (m : C) : C := ⟨(m.val+2)%3, by omega⟩

theorem cyclic_ports : ∀ m : C, next m ≠ m ∧ prev m ≠ m ∧ next m ≠ prev m := by decide

theorem cyclic_link : ∀ m n : C, m ≠ n → link2 m n (next m) (prev n) := by decide

theorem link2_bijection : ∀ m n a : C, a ≠ m → ∃ b : C, b ≠ n ∧ link2 m n a b ∧ (∀ b' : C, b' ≠ n → link2 m n a b' → b' = b) := by decide

theorem link2_inverse : ∀ m n b : C, b ≠ n → ∃ a : C, a ≠ m ∧ link2 m n a b ∧ (∀ a' : C, a' ≠ m → link2 m n a' b → a' = a) := by decide

theorem distinct_pairs_slack : ∀ m n : C, m ≠ n → ∃ a b c d : C, a ≠ m ∧ b ≠ m ∧ c ≠ n ∧ d ≠ n ∧ a ≠ b ∧ c ≠ d ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b = d := by decide

#print axioms selected_inward
#print axioms length_two
#print axioms length_three
#print axioms background_inward
#print axioms direct_core
#print axioms leaf_background
#print axioms cyclic_ports
#print axioms cyclic_link
#print axioms link2_bijection
#print axioms link2_inverse
#print axioms distinct_pairs_slack
end VariablePort54
