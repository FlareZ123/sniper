import Std
/-! Algebraic discriminant identities used in the joint-radius circle symbol estimate.
    Lean 4.36 core uses Lean.Grind.Field rather than Mathlib Field. -/
namespace CircularJointSymbol109
variable {K : Type} [Lean.Grind.Field K]

theorem one_sub_z_sq {C D R r : K}
    (hdisc : C^2 - D^2 = 4 * R^2 * r^2)
    (htwo : (2:K) ≠ 0) (hr : R * r ≠ 0) (hden : C + D ≠ 0) :
    1 - ((C-D)/(2*R*r))^2 = 2*D/(C+D) := by grind

theorem circle_discriminant_factorization {R r Y : K}
    (C : K) (hC : C = 1+r^2+R^2+Y) :
    C-2*R*r = 1+(r-R)^2+Y ∧ C+2*R*r = 1+(r+R)^2+Y := by
  constructor <;> grind

theorem discriminant_factorization {R r Y : K}
    (C : K) (hC : C = 1+r^2+R^2+Y) :
    C^2-4*R^2*r^2 = (1+(r-R)^2+Y)*(1+(r+R)^2+Y) := by grind

#print axioms one_sub_z_sq
#print axioms circle_discriminant_factorization
#print axioms discriminant_factorization
end CircularJointSymbol109
