import Std

namespace PhaseMultiplicity77

/-- The factorization excluding a quadruple heat-phase root for a heated
    square of a+b cos(theta). Use u=t^2 and r=t^3. -/
theorem factor_quartic (u : Rat) :
    2*u*u*u - 3*u*u + 1 = (u-1)*(u-1)*(2*u+1) := by grind

theorem no_quadruple (u : Rat) (hu : 0 < u)
    (h : 2*u*u*u - 3*u*u + 1 = 0) : u=1 := by
  have hz : (u-1)*(u-1)*(2*u+1)=0 := by
    rw [<- factor_quartic]; exact h
  have hp : 2*u+1 ≠ 0 := by grind
  have hsq := (Rat.mul_eq_zero.mp hz).resolve_right hp
  rcases Rat.mul_eq_zero.mp hsq with h1 | h1 <;> grind

theorem positive_square_one (t : Rat) (ht : 0 < t)
    (h : t*t=1) : t=1 := by
  have hz : (t-1)*(t+1)=0 := by grind
  have hp : t+1 ≠ 0 := by grind
  have h1 := (Rat.mul_eq_zero.mp hz).resolve_left hp
  grind

/-- Constant and extreme coefficient relation at a repeated root u=-1
    of the quadratic in cos(theta). -/
theorem repeated_minus_one (A B C : Rat)
    (h : A+C-B=0) (hd : B-4*C=0) : A=3*C ∧ B=4*C := by grind

/-- Exact positivity margins for the two explicit nongeneric input hulls. -/
theorem two_unit_double_input : (0 : Rat) < 3/4 - 1/2 - 1/32 := by grind
theorem two_offcircle_double_input : (0 : Rat) < 9/2 - 2 - 1/32 := by grind

/-- A positive rescaling and real shear preserve the sign of the crossing
    contribution at a real-part zero. -/
theorem shear_at_crossing (a b u v : Rat) (ha : 0 < a) (hu : u=0) :
    (0 < a*v+b*u ↔ 0 < v) := by
  simp [hu]
  constructor
  · intro h
    by_cases hn : 0 < v
    · exact hn
    · exfalso
      have hv : v <= 0 := by grind
      have hh := Rat.mul_nonneg (show 0 <= a by grind) (show 0 <= -v by grind)
      grind
  · intro hv
    have hh := Rat.mul_pos ha hv
    grind

#print axioms factor_quartic
#print axioms no_quadruple
#print axioms positive_square_one
#print axioms repeated_minus_one
#print axioms two_unit_double_input
#print axioms two_offcircle_double_input
#print axioms shear_at_crossing
end PhaseMultiplicity77
