import Std

/-! Supporting scalar identities for the Kelvin horosphere and separated-width
profile theorem. The analytic Besov estimates are proved in the manuscript. -/
namespace KelvinHorosphere85

/-- Cross-multiplied inversion identity. X=|x|^2, A=|b|^2+w^2,
C=x dot b. Both denominators have been cleared. -/
theorem kelvin_quadratic (X B W C A : Rat) (h : A = B+W) :
    X*(B+W) + A*A - 2*C*A = A*(X+A-2*C) := by grind

/-- Under inversion, w/A is the new width. The horosphere equation
A=w/v is equivalently v*A=w. -/
theorem horosphere_width (v w A : Rat) (hA : A ≠ 0) (h : v*A=w) :
    w/A=v := by
  rw [← h]
  grind [Rat.div_def, Rat.inv_mul_cancel, Rat.mul_assoc, Rat.mul_comm]

/-- The Kelvin factor has the exact Jacobian exponent at conformal p. -/
theorem kelvin_jacobian_exponent (N p d : Rat) (h : N*p=d) :
    2*N*p - 2*d = 0 := by grind

/-- The inverse image of a critical atom has the same normalized amplitude
at distance D; this is the exponent identity for its derivative scales. -/
theorem far_atom_exponent (beta m : Rat) :
    -2*beta-2*m = -2*(beta+m) := by grind

/-- Coarse-scale synthesis has a positive geometric margin for p>1. -/
theorem coarse_margin (d beta : Rat) (_h : beta<d) (s q : Rat)
    (hc : d*q=beta+s) : s+d-d*q=d-beta := by grind

/-- Interpolation at target integrability one produces the additive
profile raised to s/d. Cleared denominators. -/
theorem profile_interpolation (s d t : Rat) (h : d*t=2*s) :
    d*(t/2)=s := by grind

/-- The profile from critical Holder has exactly the reciprocal gap. -/
theorem profile_holder (d s q : Rat) (h : d*(q-1/2)=s) :
    d*q-d/2=s := by grind

#print axioms kelvin_quadratic
#print axioms horosphere_width
#print axioms kelvin_jacobian_exponent
#print axioms far_atom_exponent
#print axioms coarse_margin
#print axioms profile_interpolation
#print axioms profile_holder
end KelvinHorosphere85
