import Lean

/-! Logical core of universal fibers for linearly presented multipartite
    monomial ideals. The finite maximal-fiber and linear-syzygy bridges
    are given in the analytic manuscript. -/
namespace PartiteFiber108

variable {k : Nat} {V C : Type}
abbrev Base (k : Nat) (V : Type) := Fin k → V

def StrictAgreement (h h' g : Base k V) : Prop :=
  (∀ i, h i = g i → h' i = g i) ∧ ∃ i, h i ≠ g i ∧ h' i = g i

/-- A one-coordinate swap to the target, at a differing coordinate, strictly
    increases the agreement set. -/
theorem swapImproves (h h' g : Base k V) (i : Fin k)
    (hd : h i ≠ g i) (hs : h' i = g i)
    (hf : ∀ j, j ≠ i → h' j = h j) : StrictAgreement h h' g := by
  refine ⟨?_, i, hd, hs⟩
  intro j hj
  by_cases e : j = i
  · subst j; exact hs
  · exact (hf j e).trans hj

/-- If a tuple relation has the first-step property for multipartite swaps,
    a maximal fiber contains every active value. Maximal agreement at a
    specified active value and maximal fiber inclusion exist by finiteness. -/
theorem universalFiber
    (G : Base k V → C → Prop) (g : Base k V)
    (maxFiber : ∀ h, (∀ t, G g t → G h t) → ∀ t, G h t → G g t)
    (maxAgree : ∀ c, (∃ h, G h c) →
      ∃ h, G h c ∧ ∀ h', G h' c → ¬StrictAgreement h h' g)
    (step : ∀ h q c t, G h c → G q t → h ≠ q → c ≠ t →
      G h t ∨ ∃ h' i, G h' c ∧ h i ≠ q i ∧ h' i = q i ∧
        (∀ j, j ≠ i → h' j = h j)) :
    ∀ c, (∃ h, G h c) → G g c := by
  classical
  intro c hc
  by_cases absent : G g c
  · exact absent
  · exfalso
    obtain ⟨h,hh,optimal⟩ := maxAgree c hc
    have sub : ∀ t, G g t → G h t := by
      intro t ht
      have hne : h ≠ g := by intro e; subst h; exact absent hh
      have cne : c ≠ t := by intro e; subst t; exact absent ht
      rcases step h g c t hh ht hne cne with hht | ⟨h',i,hc',hd,hs,hf⟩
      · exact hht
      · exact False.elim (optimal h' hc' (swapImproves h h' g i hd hs hf))
    exact absent (maxFiber h sub c hh)

/-- Three distinct occupied slots of a three-slot generator exhaust its
    support, so meeting three disjoint parts forces a multipartite triple. -/
theorem threeSlots (a b c : Fin 3) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) (x : Fin 3) : x = a ∨ x = b ∨ x = c := by
  omega

#print axioms swapImproves
#print axioms universalFiber
#print axioms threeSlots
end PartiteFiber108
