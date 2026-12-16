import Std

set_option autoImplicit false
set_option warningAsError true

namespace ForestCharge23

variable {V D : Type} (H K F : V → V → Prop)

def Witness (u v : V) : Prop := ∃ x, H u x ∧ K x v

/-- The difficult tree-of-error-components configuration cannot occur.
Only support correctness is needed here; it follows from the literal integer
entry correctness. All component relations are on the *target* graph. -/
theorem no_single_assigned_cross
    (comp : V → D) (a b x : V)
    (hH : ∀ u v, H u v → H v u)
    (hK : ∀ u v, K u v → K v u)
    (hF : ∀ u v, F u v → F v u)
    (hComp : ∀ u v, F u v → comp u = comp v)
    (hCross : H a x ∧ K x b)
    (hCol : ∀ p, p ≠ a → Witness H K p b → F p b)
    (hRow : ∀ q, q ≠ b → Witness H K a q → F a q)
    (hNoReverse : ∀ p q, comp p = comp b → comp q = comp a →
      ¬ Witness H K p q)
    (hB : ∃ z, H b z)
    (hA : ∃ z, K a z)
    (hCleanH : ∀ z, H b z →
      (Witness H K z x ↔ F z x) ∧ (Witness H K x z ↔ F x z))
    (hCleanK : ∀ z, K a z →
      (Witness H K x z ↔ F x z) ∧ (Witness H K z x ↔ F z x)) : False := by
  classical
  by_cases hp : ∃ p, H p x ∧ p ≠ a
  · obtain ⟨p, hpx, hpa⟩ := hp
    have hbcomp : comp p = comp b := hComp p b (hCol p hpa ⟨x, hpx, hCross.2⟩)
    have hQ : ∀ q, K x q → q = b := by
      intro q hxq
      by_cases hqb : q = b
      · exact hqb
      · have hacomp : comp q = comp a :=
          (hComp a q (hRow q hqb ⟨x, hCross.1, hxq⟩)).symm
        exact False.elim (hNoReverse p q hbcomp hacomp ⟨x, hpx, hxq⟩)
    obtain ⟨z, haz⟩ := hA
    have hxz : F x z := (hCleanK z haz).1.mp ⟨a, hH a x hCross.1, haz⟩
    obtain ⟨y, hzy, hyx⟩ := (hCleanK z haz).2.mpr (hF x z hxz)
    have hyb : y = b := hQ y (hK y x hyx)
    subst y
    exact hNoReverse b a rfl rfl ⟨z, hH z b hzy, hK a z haz⟩
  · have hP : ∀ p, H p x → p = a := by
      intro p hpx
      by_cases hpa : p = a
      · exact hpa
      · exact False.elim (hp ⟨p, hpx, hpa⟩)
    obtain ⟨z, hbz⟩ := hB
    have hzx : F z x := (hCleanH z hbz).1.mp ⟨b, hH b z hbz, hK x b hCross.2⟩
    obtain ⟨y, hxy, hyz⟩ := (hCleanH z hbz).2.mpr (hF z x hzx)
    have hya : y = a := hP y (hH x y hxy)
    subst y
    exact hNoReverse b a rfl rfl ⟨z, hbz, hK a z hyz⟩

/-- If two active assigned endpoints have distinct clean components, the
appropriate two-step witness cannot exist in either orientation. -/
theorem disjoint_assignment_no_witness
    (comp : V → D) (a b : V) (c d : D) (hne : c ≠ d)
    (ha : ∀ x, H a x → comp x = c)
    (hb : ∀ x, K x b → comp x = d) : ¬ Witness H K a b := by
  intro ⟨x, hx, hy⟩
  exact hne ((ha x hx).symm.trans (hb x hy))

/-- A positive product from an assigned endpoint forces an active partner
with the same assignment if the partner is already confined. -/
theorem shared_witness_equal_assignment
    (comp : V → D) (a b x : V) (c d : D)
    (ha : ∀ y, H a y → comp y = c)
    (hb : ∀ y, K y b → comp y = d)
    (hx : H a x ∧ K x b) : c = d :=
  (ha x hx.1).symm.trans (hb x hx.2)

#print axioms no_single_assigned_cross
#print axioms disjoint_assignment_no_witness
#print axioms shared_witness_equal_assignment

end ForestCharge23
