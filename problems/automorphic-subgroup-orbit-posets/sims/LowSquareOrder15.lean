import Std

namespace LowSquareOrder15

def binaryInt (b : Bool) : Int := if b then 1 else 0

def binaryMinor {α : Type} (u v : α → Bool) (i j : α) : Int :=
  binaryInt (u i) * binaryInt (v j) - binaryInt (u j) * binaryInt (v i)

/-- Two unequal nonzero binary vectors have an integral minor equal to ±1.
Consequently their independence cannot disappear at any prime. This is the
arithmetic core of the two-vector quotient-space rank argument; it does not
formalize the marked-group or classical decomposition bridges. -/
theorem binary_vectors_have_unit_minor {α : Type} (u v : α → Bool)
    (hu : ∃ i, u i = true) (hv : ∃ i, v i = true) (hne : u ≠ v) :
    ∃ i j, binaryMinor u v i j = 1 ∨ binaryMinor u v i j = -1 := by
  classical
  have hd : ∃ i, u i ≠ v i :=
    Classical.byContradiction (fun h =>
      hne (funext (fun i => Classical.byContradiction (fun hi => h ⟨i, hi⟩))))
  obtain ⟨i, hi⟩ := hd
  cases hui : u i <;> cases hvi : v i
  · exact False.elim (hi (hui.trans hvi.symm))
  · obtain ⟨j, hj⟩ := hu
    refine ⟨i, j, Or.inr ?_⟩
    simp [binaryMinor, binaryInt, hui, hvi, hj]
  · obtain ⟨j, hj⟩ := hv
    refine ⟨i, j, Or.inl ?_⟩
    simp [binaryMinor, binaryInt, hui, hvi, hj]
  · exact False.elim (hi (hui.trans hvi.symm))

/-- Coordinate elimination preserves the literal binary alphabet. -/
def outside {α : Type} (coordinates u : α → Bool) : α → Bool :=
  fun i => u i && !(coordinates i)

theorem outside_true_iff {α : Type} (coordinates u : α → Bool) (i : α) :
    outside coordinates u i = true ↔ u i = true ∧ coordinates i = false := by
  simp [outside]

/-- The unit-minor witness applies after quotienting a coordinate subspace. -/
theorem residual_vectors_have_unit_minor {α : Type}
    (coordinates u v : α → Bool)
    (hu : ∃ i, outside coordinates u i = true)
    (hv : ∃ i, outside coordinates v i = true)
    (hne : outside coordinates u ≠ outside coordinates v) :
    ∃ i j,
      binaryMinor (outside coordinates u) (outside coordinates v) i j = 1 ∨
      binaryMinor (outside coordinates u) (outside coordinates v) i j = -1 :=
  binary_vectors_have_unit_minor _ _ hu hv hne

#print axioms binary_vectors_have_unit_minor
#print axioms outside_true_iff
#print axioms residual_vectors_have_unit_minor

end LowSquareOrder15
