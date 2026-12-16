import Std

namespace PaletteFourAgent11

def f₁ (y₁ y₂ : Fin 3) : Fin 3 := ⟨(y₁.val + y₂.val) % 3, Nat.mod_lt _ (by decide)⟩
def f₂ (y₁ y₂ : Fin 3) : Fin 3 := ⟨(y₁.val + 3 - y₂.val) % 3, Nat.mod_lt _ (by decide)⟩
def g₁ (x₁ x₂ : Fin 3) : Fin 3 := ⟨(2 * (x₁.val + x₂.val)) % 3, Nat.mod_lt _ (by decide)⟩
def g₂ (x₁ x₂ : Fin 3) : Fin 3 := ⟨(2 * (x₁.val + 3 - x₂.val)) % 3, Nat.mod_lt _ (by decide)⟩

theorem saturation : ∀ x₁ x₂ y₁ y₂ : Fin 3,
    x₁ = f₁ y₁ y₂ ∨ x₂ = f₂ y₁ y₂ ∨ y₁ = g₁ x₁ x₂ ∨ y₂ = g₂ x₁ x₂ := by decide

theorem no_single_swap (k a b : Nat) (ha : a < k) (hb : b < k)
    (h : a % k = b % k) : a = b := by
  simpa [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] using h

theorem no_three_cross (a b c : Bool) :
    ¬ (a ≠ b ∧ b ≠ c ∧ c ≠ a) := by
  cases a <;> cases b <;> cases c <;> decide

theorem no_two_one {α : Type} (x y t : α) (hxy : x ≠ y)
    (hx : x = t) (hy : y = t) : False := hxy (hx.trans hy.symm)

theorem shadow_noninclusion {α : Type} (P Q : α → Prop) (a b u v : α)
    (huP : P u) (hvP : P v) (huQ : ¬ Q u) (hvQ : ¬ Q v) (huv : u ≠ v) :
    ¬ (∀ x, P x ∧ x ≠ a → Q x ∧ x ≠ b) := by
  intro h
  by_cases hua : u = a
  · have hva : v ≠ a := by
      intro h' ; exact huv (hua.trans h'.symm)
    exact hvQ (h v ⟨hvP, hva⟩).1
  · exact huQ (h u ⟨huP, hua⟩).1

#print axioms saturation
#print axioms no_single_swap
#print axioms no_three_cross
#print axioms no_two_one
#print axioms shadow_noninclusion
end PaletteFourAgent11
