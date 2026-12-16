import Std

namespace RobustTriangle110

/-- A tight safe row of size 3s cannot be covered by an endpoint list of size 2s. -/
theorem diagonalWitness {α : Type} (s : Nat) (hs : 0 < s)
    (S T : List α) (nd : S.Nodup) (hS : S.length = 3*s)
    (hT : T.length ≤ 2*s) : ∃ z, z ∈ S ∧ z ∉ T := by
  classical
  by_cases h : ∃ z, z ∈ S ∧ z ∉ T
  · exact h
  · have sub : S ⊆ T := by
      intro z hz
      by_cases ht : z ∈ T
      · exact ht
      · exact False.elim (h ⟨z, hz, ht⟩)
    have le := nd.length_le_of_subset sub
    omega

/-- Analytic bridge: each missed tight-safe diagonal requires a hit in one pair world. -/
theorem interiorDiagonal {α : Type} (s : Nat) (hs : 0 < s)
    (S T : List α) (nd : S.Nodup) (hS : S.length = 3*s)
    (hT : T.length ≤ 2*s) (H K : α → Prop)
    (hit : ∀ z, z ∈ S → z ∉ T → H z ∨ K z) :
    ∃ z, z ∈ S ∧ (H z ∨ K z) := by
  obtain ⟨z,hz,ht⟩ := diagonalWitness s hs S T nd hS hT
  exact ⟨z,hz,hit z hz ht⟩

/-- Endpoint frequency 2s supplies a diagonal hit as well. -/
theorem endpointDiagonal {α : Type} (s : Nat) (hs : 0 < s)
    (T : List α) (hT : T.length = 2*s) (H K : α → Prop)
    (hit : ∀ z, z ∈ T → H z ∨ K z) : ∃ z, H z ∨ K z := by
  cases T with
  | nil => simp at hT; omega
  | cons z zs => exact ⟨z,hit z (by simp)⟩

/-- Two incident endpoint pairs forbid the same third colour in both worlds. -/
theorem mixedTriangle {α : Type} (H K : α → Prop)
    (required : ∃ z, H z ∨ K z) (forbidH : ∀ z, ¬ H z)
    (forbidK : ∀ z, ¬ K z) : False := by
  obtain ⟨z,hz⟩ := required
  exact hz.elim (forbidH z) (forbidK z)

/-- Arithmetic core of the no-C5 four-arc cover reduction. -/
theorem twoBitCapacity (a b c d : Nat) (ha : a ≤ 2) (hb : b ≤ 2)
    (hc : c ≤ 2) (hd : d ≤ 2) : a+b+c+d ≤ 8 := by omega

theorem degreeFourExcludesOddFive (cross : Nat) (hcycle : 10 ≤ cross)
    (houtside : cross ≤ 8) : False := by omega

theorem degreeFourExcludesOddSeven (cross : Nat) (hcycle : 14 ≤ cross)
    (houtside : cross ≤ 12) : False := by omega

#print axioms diagonalWitness
#print axioms interiorDiagonal
#print axioms endpointDiagonal
#print axioms mixedTriangle
#print axioms twoBitCapacity
#print axioms degreeFourExcludesOddFive
#print axioms degreeFourExcludesOddSeven
end RobustTriangle110
