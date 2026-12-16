import Lean
import Lean.Elab.Tactic.Omega

namespace OddPrimeSpherical

/-- The next corner in a four-cycle. -/
def nextCorner (i : Fin 4) : Fin 4 :=
  ⟨(i.val + 1) % 4, by omega⟩

/-- Parity of the total number of occurrences of side class `i` among the
    two side incidences at each corner of a four-sided prototile. -/
def sideIncidenceParity (c : Fin 4 → Nat) (i : Fin 4) : Nat :=
  (c i + c (nextCorner i)) % 2

/-- All side classes occur evenly at a clean ordinary vertex exactly when
    the four corner multiplicities have a common parity. -/
theorem all_side_incidence_even_iff_corner_parity_constant
    (c : Fin 4 → Nat) :
    (∀ i, sideIncidenceParity c i = 0) ↔
    (∀ i, c i % 2 = c 0 % 2) := by
  constructor
  · intro h i
    have h0 := h (0 : Fin 4)
    have h1 := h (1 : Fin 4)
    have h2 := h (2 : Fin 4)
    simp [sideIncidenceParity, nextCorner] at h0 h1 h2
    have hp01 : c (0 : Fin 4) % 2 = c (1 : Fin 4) % 2 := by omega
    have hp12 : c (1 : Fin 4) % 2 = c (2 : Fin 4) % 2 := by omega
    have hp23 : c (2 : Fin 4) % 2 = c (3 : Fin 4) % 2 := by omega
    have hcases : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
    rcases hcases with hi | hi | hi | hi
    · have hEq : i = (0 : Fin 4) := Fin.ext hi
      subst i
      rfl
    · have hEq : i = (1 : Fin 4) := Fin.ext hi
      subst i
      exact hp01.symm
    · have hEq : i = (2 : Fin 4) := Fin.ext hi
      subst i
      exact hp12.symm.trans hp01.symm
    · have hEq : i = (3 : Fin 4) := Fin.ext hi
      subst i
      omega
  · intro h i
    have hi := h i
    have hj := h (nextCorner i)
    simp [sideIncidenceParity]
    omega

/-- A nonconstant corner-parity vector forces an odd side-incidence class. -/
theorem nonconstant_corner_parity_forces_odd_side
    (c : Fin 4 → Nat)
    (h : ¬ ∀ i, c i % 2 = c 0 % 2) :
    ∃ i, sideIncidenceParity c i = 1 := by
  by_cases hex : ∃ i, sideIncidenceParity c i = 1
  · exact hex
  · have hnot : ∀ i, sideIncidenceParity c i ≠ 1 := by
      intro i hi
      exact hex ⟨i, hi⟩
    have hz : ∀ i, sideIncidenceParity c i = 0 := by
      intro i
      have h01 := Nat.mod_two_eq_zero_or_one (c i + c (nextCorner i))
      dsimp [sideIncidenceParity]
      rcases h01 with h0 | h1
      · exact h0
      · exact False.elim (hnot i h1)
    exact False.elim (h ((all_side_incidence_even_iff_corner_parity_constant c).1 hz))

/-- At a clean ordinary vertex, incoming side classes are a permutation of
    outgoing side classes. Hence each class has even total incidence. -/
theorem clean_vertex_even_side_incidence
    {α : Type} [BEq α] (incoming outgoing : List α)
    (hmatch : incoming.Perm outgoing) (x : α) :
    (incoming.count x + outgoing.count x) % 2 = 0 := by
  have hc := hmatch.count_eq x
  omega

/-- Thus a nonconstant corner-parity vector cannot describe a clean ordinary
    vertex when all four side classes are distinct. -/
theorem nonconstant_parity_excludes_clean_vertex
    (c : Fin 4 → Nat)
    (h : ¬ ∀ i, c i % 2 = c 0 % 2)
    (hclean : ∀ i, sideIncidenceParity c i = 0) : False := by
  exact h ((all_side_incidence_even_iff_corner_parity_constant c).1 hclean)

#print axioms all_side_incidence_even_iff_corner_parity_constant
#print axioms nonconstant_corner_parity_forces_odd_side
#print axioms clean_vertex_even_side_incidence

end OddPrimeSpherical
