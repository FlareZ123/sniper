import Std
namespace AxialStress7

-- On each affine-log cell the scalar drift is u=s*A and w=s^2*A.
theorem drift_error (s A A1 A2 : Rat) :
    (s*A1)*(s*A1)+2*(s*A)*(s*A2) =
      (s*A1)*(s*A1)+2*(s*s*A)*A2 := by grind

theorem drift_error_lower (s A A1 A2 C : Rat) (hA : 0 ≤ A) (_hC : 0 ≤ C)
    (h2 : -C ≤ A2) :
    -2*C*(s*s*A) ≤ (s*A1)*(s*A1)+2*(s*A)*(s*A2) := by
  have sq : ∀ x : Rat, 0 ≤ x*x := by
    intro x
    by_cases h : 0 ≤ x
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -x := by grind
      have hx := Rat.mul_nonneg h' h'
      grind
  have hw : 0 ≤ s*s*A := Rat.mul_nonneg (sq s) hA
  have hp := Rat.mul_nonneg hw (show 0 ≤ A2+C by grind)
  have hs := sq (s*A1)
  grind

theorem L_factor (s A A1 : Rat) :
    (s*A)*(s*s*A1) = (s*s*A)*(s*A1) := by grind

theorem J_factor (s A A1 A2 : Rat) :
    2*(s*A)*(s*A1)*(s*s*A1)+(s*A)*(s*A)*(s*s*A2) =
      (s*s*A)*(2*s*s*A1*A1+s*s*A*A2) := by grind

-- Both the drift and its first derivative glue at Q=Q'=0.
theorem zero_contact_glue (s1 s2 A A1 : Rat) (hA : A=0) (hA1 : A1=0) :
    s1*A=s2*A ∧ s1*A1=s2*A1 ∧ s1*s1*A=s2*s2*A ∧ s1*s1*A1=s2*s2*A1 := by grind

#print axioms drift_error
#print axioms drift_error_lower
#print axioms L_factor
#print axioms J_factor
#print axioms zero_contact_glue
end AxialStress7
