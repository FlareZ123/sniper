import Std

namespace NCIThreeZeroAgent3

/-- The state left after filling the first bag and clearing its common meet
    is exactly the part of the two-bag domain disjoint from the second bag. -/
theorem two_bag_baseline (A B C I J : Prop)
    (cover : I ∨ J) (ha : I → A) (hb : J → B)
    (hc1 : I → (C ↔ B)) (hc2 : J → (C ↔ A)) :
    (A ∧ ¬ C) ↔ ¬ B := by
  cases cover with
  | inl hi =>
    have h := hc1 hi
    have hA := ha hi
    constructor
    · intro hAC hB
      exact hAC.2 (h.mpr hB)
    · intro hB
      exact ⟨hA, fun hC => hB (h.mp hC)⟩
  | inr hj =>
    have h := hc2 hj
    have hB := hb hj
    constructor
    · intro hAC
      exact False.elim (hAC.2 (h.mpr hAC.1))
    · intro hnB
      exact False.elim (hnB hB)

/-- Exact correction of the all-disjoint baseline from the total mass identity. -/
theorem disjoint_baseline_mass (K B A0 A1 B0 B1 W M : Int)
    (hK : K = A0 + A1) (hB : B = B0 + B1)
    (hW : W = 1 + K - B) (hM : M = 1 + A1 - B1) :
    W - M = A0 - B0 := by omega

/-- Selecting any submass of the resources not above the next positive label
    yields exactly the required reduced guard. B = C+1 and bx = beta+1. -/
theorem mass_guard (K C ax beta Aselected Bselected : Int)
    (hA0 : 0 ≤ Aselected) (hA1 : Aselected ≤ K - ax)
    (hB0 : 0 ≤ Bselected) (hB1 : Bselected ≤ C - beta) :
    -C + beta ≤ Aselected - Bselected ∧
      Aselected - Bselected ≤ K - ax := by omega

/-- Three overlap pairs have the same triple meet. Restricted words in the
    third overlap therefore contribute precisely the common-word subsequence. -/
theorem three_overlap_membership (p q r d : Prop)
    (hpq : p ∧ q ↔ d) (hpr : p ∧ r ↔ d) (hqr : q ∧ r ↔ d) :
    (r ∧ (p ∨ q) ↔ d) ∧ (q ∧ (p ∨ r) ↔ d) ∧
      (p ∧ (q ∨ r) ↔ d) := by
  grind

/-- Disjoint-base shifts preserve a local pullback transition. -/
theorem lifted_transition (D P Q U : Prop) (hDP : ¬ (D ∧ P))
    (hDU : ¬ (D ∧ U)) (h : Q ↔ (P ∧ ¬ U) ∨ (U ∧ ¬ P)) :
    (D ∨ Q) ↔ ((D ∨ P) ∧ ¬ U) ∨ (U ∧ ¬ (D ∨ P)) := by
  grind

#print axioms two_bag_baseline
#print axioms disjoint_baseline_mass
#print axioms mass_guard
#print axioms three_overlap_membership
#print axioms lifted_transition

end NCIThreeZeroAgent3
