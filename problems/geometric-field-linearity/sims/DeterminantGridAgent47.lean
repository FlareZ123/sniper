import Std

namespace DeterminantGrid
def Shares {A B : Type} (x y : A × B) : Prop := x.1 = y.1 ∨ x.2 = y.2

-- Two pairs with a common first coordinate and unequal second coordinates
-- force any pair sharing a coordinate with both to have that first coordinate.
theorem commonFirst {A B : Type} {x y z : A × B}
    (hxy : x.1 = y.1) (hne : x.2 ≠ y.2)
    (hx : Shares z x) (hy : Shares z y) : z.1 = x.1 := by
  rcases hx with h | h
  · exact h
  rcases hy with h' | h'
  · exact h'.trans hxy.symm
  exact False.elim (hne (h.symm.trans h'))

theorem commonSecond {A B : Type} {x y z : A × B}
    (hxy : x.2 = y.2) (hne : x.1 ≠ y.1)
    (hx : Shares z x) (hy : Shares z y) : z.2 = x.2 := by
  rcases hx with h | h
  · rcases hy with h' | h'
    · exact False.elim (hne (h.symm.trans h'))
    · exact h'.trans hxy.symm
  · exact h

-- Three distinct pairs, any two sharing a coordinate, all share one coordinate.
theorem threePairs {A B : Type} {x y z : A × B}
    (hne : x ≠ y) (hxy : Shares x y)
    (hx : Shares z x) (hy : Shares z y) :
    (x.1 = y.1 ∧ z.1 = x.1) ∨ (x.2 = y.2 ∧ z.2 = x.2) := by
  rcases hxy with h | h
  · have h' : x.2 ≠ y.2 := by
      intro h2
      exact hne (Prod.ext h h2)
    exact Or.inl ⟨h, commonFirst h h' hx hy⟩
  · have h' : x.1 ≠ y.1 := by
      intro h1
      exact hne (Prod.ext h1 h)
    exact Or.inr ⟨h, commonSecond h h' hx hy⟩

-- The binary m=3 top bound: Q^2 planes not through the normalized point,
-- but 2 Q^2 - 2 nonzero vectors other than the normalizing vector.
theorem binaryTopThree (Q : Nat) (hQ : 2 ≤ Q) :
    Q^2 < 2 * Q^2 - 2 := by
  have h4 : 4 ≤ Q^2 := by
    have h := Nat.mul_le_mul hQ hQ
    simpa [Nat.pow_succ] using h
  omega

-- The m>=4 top bound. r=m-1 >=3.
theorem binaryTopHigher (Q r : Nat) (hQ : 2 ≤ Q) (hr : 3 ≤ r) :
    Q^2 + Q + 1 < 2 * Q^r - 2 := by
  have h1 : Q ≤ Q * Q := by
    have h := Nat.mul_le_mul_left Q hQ
    omega
  have h2 : 2 * (Q * Q) ≤ Q * Q * Q := by
    have h := Nat.mul_le_mul_left (Q * Q) hQ
    omega
  have h3 : 4 ≤ Q * Q := by exact Nat.mul_le_mul hQ hQ
  have hp : Q^3 ≤ Q^r := Nat.pow_le_pow_right (by omega) hr
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at hp ⊢
  omega

#print axioms commonFirst
#print axioms commonSecond
#print axioms threePairs
#print axioms binaryTopThree
#print axioms binaryTopHigher

end DeterminantGrid
