import Std

namespace DunklBalancedCutCritic

def delta (i j : Nat) : Int := if i = j then 1 else 0

def entry (a b c d i j : Nat) : Int :=
  (delta a i - delta b i) * (delta c j - delta d j)

/-- The two omitted A/B labels have the same unordered component multiset.
    No division by 2 is used, so the integer identity transfers to every field. -/
theorem paired_components_symmetric (a b c d i j : Nat)
    (h : (a = c ∧ b = d) ∨ (a = d ∧ b = c)) :
    entry a b c d i j = entry a b c d j i := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · simp [entry, Int.mul_comm]
  · simp only [entry]
    rw [show delta b j - delta a j = -(delta a j - delta b j) by omega,
        show delta b i - delta a i = -(delta a i - delta b i) by omega]
    simp only [Int.mul_neg]
    rw [Int.mul_comm]

/-- A component-preserving crossing edge contributes only to a diagonal entry. -/
theorem crossing_offdiag (a b i j : Nat) (hab : a = b) (hij : i ≠ j) :
    delta a i * delta b j = 0 := by
  subst b
  by_cases h : a = i
  · subst i
    simp [delta, hij]
  · simp [delta, h]

/-- For distinct nonreference components the complete-graph witness is a unit
    coordinate in the family of antisymmetric coefficient differences. -/
theorem independent_witness (a b r i j : Nat)
    (hab : a < b) (hij : i < j) (hri : r ≠ i) (hrj : r ≠ j) :
    entry a r b r i j - entry a r b r j i =
      (if a = i ∧ b = j then 1 else 0) := by
  simp only [entry, delta, hri, hrj, ite_false, Int.sub_zero]
  by_cases h1 : a = i <;> by_cases h2 : b = j <;>
    by_cases h3 : a = j <;> by_cases h4 : b = i <;>
    simp_all <;> omega

#print axioms paired_components_symmetric
#print axioms crossing_offdiag
#print axioms independent_witness

end DunklBalancedCutCritic
