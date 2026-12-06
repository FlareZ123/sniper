import Std

namespace SmoothAffineAsymptoticAgent36

/-- Exact separation of overshoot gain and directional mismatch. -/
theorem affine_gain_split (V a e r S : Rat) :
    V*a*((1+e)*r-S) = V*a*e*S - V*a*(1+e)*(S-r) := by grind

/-- The extra boundary mass has strict loss when the radial gap is positive. -/
theorem concentrated_penalty (I q G M beta : Rat)
    (hI : I ≤ q*(G-M)) (hM : M ≤ G) (hg : q ≤ beta) :
    I-beta*G ≤ -beta*M := by
  have h := Rat.mul_le_mul_of_nonneg_right hg (by grind : 0 ≤ G-M)
  grind

theorem strict_extra_mass (I q G M beta : Rat)
    (hI : I ≤ q*(G-M)) (hM : M ≤ G) (hg : q < beta)
    (he : -beta*M ≤ I-beta*G) : G=M := by
  by_cases hn : G=M
  · exact hn
  · have hpos : 0 < G-M := by grind
    have h := Rat.mul_lt_mul_of_pos_right hg hpos
    grind

/-- For p=3/2, write the positive overshoot e=z^2. The exact
    scalar maximum is 4 b^3/(27 c^2), with z=2b/(3c). -/
theorem cubic_penalty_identity (b c z : Rat) :
    4*b*b*b - 27*c*c*(b*z*z-c*z*z*z)
      = (3*c*z-2*b)*(3*c*z-2*b)*(3*c*z+b) := by grind

theorem cubic_penalty_bound (b c z : Rat) (hb : 0 ≤ b) (hc : 0 ≤ c) (hz : 0 ≤ z) :
    27*c*c*(b*z*z-c*z*z*z) ≤ 4*b*b*b := by
  have he := cubic_penalty_identity b c z
  have h1 : 0 ≤ c*z := Rat.mul_nonneg hc hz
  have h2 : 0 ≤ 3*c*z+b := by grind
  have hs : 0 ≤ (3*c*z-2*b)*(3*c*z-2*b) := by
    by_cases h : 0 ≤ 3*c*z-2*b
    · exact Rat.mul_nonneg h h
    · have h' : 0 ≤ -(3*c*z-2*b) := by grind
      have hh := Rat.mul_nonneg h' h'
      grind
  have hp := Rat.mul_nonneg hs h2
  grind

/-- For p=2 the exact scalar coefficient is b^2/(4c). -/
theorem quadratic_penalty_identity (b c z : Rat) :
    b*b - 4*c*(b*z-c*z*z) = (b-2*c*z)*(b-2*c*z) := by grind

/-- For n=3, p=2, the unit-ball ratio P/Q=4 makes the coefficient beta. -/
theorem ball3_coefficient (beta P Q : Rat) (h : P=4*Q) :
    beta*P = 4*Q*beta := by grind

#print axioms affine_gain_split
#print axioms concentrated_penalty
#print axioms strict_extra_mass
#print axioms cubic_penalty_identity
#print axioms cubic_penalty_bound
#print axioms quadratic_penalty_identity
#print axioms ball3_coefficient

end SmoothAffineAsymptoticAgent36
