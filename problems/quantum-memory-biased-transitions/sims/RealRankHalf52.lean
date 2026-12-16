import Std

def Cross {A B : Type} (x y : A × B) : Prop :=
  x.1 = y.1 ∨ x.2 = y.2

-- Two distinct pairs sharing one coordinate force every cross pair
-- to share that coordinate (the orthogonality then fixes the other line).
theorem shared_first {A B : Type} (x y z : A × B)
    (h₁ : x.1 = y.1) (h₂ : x.2 ≠ y.2)
    (hx : Cross x z) (hy : Cross y z) : x.1 = z.1 := by
  unfold Cross at hx hy
  rcases hx with hx | hx
  · exact hx
  · rcases hy with hy | hy
    · exact h₁.trans hy
    · exact False.elim (h₂ (hx.trans hy.symm))

theorem distinct_pairs {A B : Type} (x y z : A × B)
    (h₁ : x.1 ≠ y.1) (h₂ : x.2 ≠ y.2)
    (hx : Cross x z) (hy : Cross y z) :
    (x.1 = z.1 ∧ y.2 = z.2) ∨ (y.1 = z.1 ∧ x.2 = z.2) := by
  unfold Cross at hx hy
  rcases hx with hx | hx <;> rcases hy with hy | hy
  · exact False.elim (h₁ (hx.trans hy.symm))
  · exact Or.inl ⟨hx, hy⟩
  · exact Or.inr ⟨hy, hx⟩
  · exact False.elim (h₂ (hx.trans hy.symm))

theorem three_disjoint_pairs {A B : Type} (x y w z : A × B)
    (h₁ : x.1 ≠ y.1) (h₂ : x.2 ≠ y.2)
    (h₃ : x.1 ≠ w.1) (h₄ : y.1 ≠ w.1)
    (h₅ : x.2 ≠ w.2) (h₆ : y.2 ≠ w.2)
    (hx : Cross x z) (hy : Cross y z) (hw : Cross w z) : False := by
  rcases distinct_pairs x y z h₁ h₂ hx hy with ⟨a,b⟩ | ⟨a,b⟩
  · rcases hw with c | c
    · exact h₃ (a.trans c.symm)
    · exact h₆ (b.trans c.symm)
  · rcases hw with c | c
    · exact h₄ (a.trans c.symm)
    · exact h₅ (b.trans c.symm)

-- If both antipodal pairs have the same binary-test sum, the
-- doubled weighted mean is that integer, independent of pair weights.
theorem opposite_pair_mean (a b c d p q : Nat)
    (h₁ : a+b=c+d) : p*(a+b)+q*(c+d)=(p+q)*(a+b) := by
  rw [← h₁, Nat.add_mul]

#print axioms shared_first
#print axioms distinct_pairs
#print axioms three_disjoint_pairs
#print axioms opposite_pair_mean
