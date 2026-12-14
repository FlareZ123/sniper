import Std

namespace Agent99TwoChain

/-- In a product of two linearly ordered finite chains, an antichain
projects injectively to either coordinate. This is the order-theoretic
core of the two-chain width bound; no finite-cardinality API is assumed. -/
theorem first_projection_injective {ι : Type} {a b : Nat}
    (f : ι → Fin a × Fin b)
    (anti : ∀ i j, i ≠ j →
      ¬ ((f i).1 ≤ (f j).1 ∧ (f i).2 ≤ (f j).2) ∧
      ¬ ((f j).1 ≤ (f i).1 ∧ (f j).2 ≤ (f i).2)) :
    Function.Injective (fun i => (f i).1) := by
  intro i j hij
  change (f i).1 = (f j).1 at hij
  by_cases hne : i = j
  · exact hne
  · have htotal := Fin.le_total (f i).2 (f j).2
    rcases htotal with h | h
    · exact False.elim ((anti i j hne).1
        ⟨by rw [hij]; exact Fin.le_refl _, h⟩)
    · exact False.elim ((anti i j hne).2
        ⟨by rw [hij]; exact Fin.le_refl _, h⟩)

/-- Symmetric projection bound, exchanging the two chain factors. -/
theorem second_projection_injective {ι : Type} {a b : Nat}
    (f : ι → Fin a × Fin b)
    (anti : ∀ i j, i ≠ j →
      ¬ ((f i).1 ≤ (f j).1 ∧ (f i).2 ≤ (f j).2) ∧
      ¬ ((f j).1 ≤ (f i).1 ∧ (f j).2 ≤ (f i).2)) :
    Function.Injective (fun i => (f i).2) := by
  intro i j hij
  change (f i).2 = (f j).2 at hij
  by_cases hne : i = j
  · exact hne
  · have htotal := Fin.le_total (f i).1 (f j).1
    rcases htotal with h | h
    · exact False.elim ((anti i j hne).1
        ⟨h, by rw [hij]; exact Fin.le_refl _⟩)
    · exact False.elim ((anti i j hne).2
        ⟨h, by rw [hij]; exact Fin.le_refl _⟩)

#print axioms first_projection_injective
#print axioms second_projection_injective

end Agent99TwoChain
