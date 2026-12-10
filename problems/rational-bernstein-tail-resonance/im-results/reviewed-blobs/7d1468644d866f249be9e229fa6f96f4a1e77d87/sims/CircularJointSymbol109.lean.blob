import Std
/-! Algebraic discriminant identities used in the joint-radius circle symbol estimate. -/
namespace CircularJointSymbol109
variable {K : Type} [Field K]
theorem one_sub_z_sq {C D R r : K}
    (hdisc : C^2 - D^2 = 4 * R^2 * r^2)
    (htwo : (2:K) != 0) (hr : R * r != 0) (hden : C + D != 0) :
    1 - ((C-D)/(2*R*r))^2 = 2*D/(C+D) := by
  have hden_ne : 2*R*r != 0 := by
    have h := mul_ne_zero htwo hr
    simpa [mul_assoc] using h
  field_simp [hden_ne, hden]
  nlinarith [hdisc]
theorem circle_discriminant_factorization {R r Y : K}
    (C : K) (hC : C = 1+r^2+R^2+Y) :
    C-2*R*r = 1+(r-R)^2+Y ∧ C+2*R*r = 1+(r+R)^2+Y := by
  rw [hC]
  constructor <;> ring
theorem discriminant_factorization {R r Y : K}
    (C : K) (hC : C = 1+r^2+R^2+Y) :
    C^2-4*R^2*r^2 = (1+(r-R)^2+Y)*(1+(r+R)^2+Y) := by
  rw [hC]
  ring
#print axioms one_sub_z_sq
#print axioms circle_discriminant_factorization
#print axioms discriminant_factorization
end CircularJointSymbol109
