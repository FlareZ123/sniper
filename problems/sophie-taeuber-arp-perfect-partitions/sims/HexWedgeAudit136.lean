import HexWedgeAlgebra136

/-!
Independent kernel-level regression checks for the final polynomial obstruction
used by Agent136's direct all-height wedge argument.  This does not formalize
the analytic finite-difference bootstrap or the reciprocal-geometry input.
-/

open HexWedgeAlgebra136

def auditLinear : Poly := fun k => if k = 1 then 1 else 0
def auditQuadratic : Poly := fun k => if k = 2 then 1 else 0
def auditConstant : Poly := fun k => if k = 0 then 3 else 0

theorem auditLinear_supported : Supported auditLinear 1 := by
  intro k hk
  have h : k ≠ 1 := by omega
  simp [auditLinear, h]

theorem auditLinear_nonzero : auditLinear 1 ≠ 0 := by
  simp [auditLinear]

theorem auditQuadratic_supported : Supported auditQuadratic 2 := by
  intro k hk
  have h : k ≠ 2 := by omega
  simp [auditQuadratic, h]

theorem auditQuadratic_nonzero : auditQuadratic 2 ≠ 0 := by
  simp [auditQuadratic]

theorem auditConstant_supported : Supported auditConstant 0 := by
  intro k hk
  have h : k ≠ 0 := by omega
  simp [auditConstant, h]

theorem audit_cap_without_internal_rows :
    ∃ k, 1 < k ∧ capPoly auditLinear [] k ≠ 0 := by
  exact cap_nonaffine auditLinear 1 (by omega)
    auditLinear_supported auditLinear_nonzero [] (by simp)

theorem audit_cap_with_quadratic_internal_row :
    ∃ k, 1 < k ∧
      capPoly auditLinear [(auditQuadratic, 2)] k ≠ 0 := by
  exact cap_nonaffine auditLinear 1 (by omega)
    auditLinear_supported auditLinear_nonzero [(auditQuadratic, 2)] (by
      intro x hx
      simp only [List.mem_singleton] at hx
      subst x
      exact ⟨auditQuadratic_supported, Or.inr auditQuadratic_nonzero⟩)

theorem audit_cap_with_constant_internal_row :
    ∃ k, 1 < k ∧
      capPoly auditLinear [(auditConstant, 0)] k ≠ 0 := by
  exact cap_nonaffine auditLinear 1 (by omega)
    auditLinear_supported auditLinear_nonzero [(auditConstant, 0)] (by
      intro x hx
      simp only [List.mem_singleton] at hx
      subst x
      exact ⟨auditConstant_supported, Or.inl rfl⟩)

#print axioms audit_cap_without_internal_rows
#print axioms audit_cap_with_quadratic_internal_row
#print axioms audit_cap_with_constant_internal_row
