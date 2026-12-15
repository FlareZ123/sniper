import Std.Tactic

/-! Rational majorants for the uniform implicit-derivative argument.
The special functions and analytic differentiation are proved separately. -/
namespace PhaseUniform69
set_option maxHeartbeats 0

theorem second_majorant (A L : Rat) (hL : 1 ≤ L) (hA : L ≤ A) :
    A*L + 2*A + A*A ≤ 4*A*A := by
  have ha : 0 ≤ A := by grind
  have ha1 : 1 ≤ A := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hA ha
  have h2 := Rat.mul_le_mul_of_nonneg_left ha1 ha
  grind

theorem third_majorant (A L : Rat) (hL : 1 ≤ L) (hA : L ≤ A) :
    A*L + 3*A + 3*A*A + A*A*A + 3*A*A + 3*A*A*A ≤ 14*A*A*A := by
  have ha : 0 ≤ A := by grind
  have ha1 : 1 ≤ A := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hA ha
  have h2 := Rat.mul_le_mul_of_nonneg_left ha1 ha
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 ha
  grind

theorem relative_remainder (E T L M q R : Rat)
    (hE : 0 ≤ E) (hT : 0 ≤ T) (hM : 0 ≤ M)
    (hq : T*T ≤ q*(L*L*L))
    (hR : R*(L*L*L*L) ≤ M*(E*T)*(E*T)*(E*T)) :
    R*(L*L*L*L) ≤ M*(E*T)*(E*E)*q*(L*L*L) := by
  have he2 : 0 ≤ E*E := Rat.mul_nonneg hE hE
  have het : 0 ≤ E*T := Rat.mul_nonneg hE hT
  have hmet : 0 ≤ M*(E*T) := Rat.mul_nonneg hM het
  have hfactor : 0 ≤ M*(E*T)*(E*E) := Rat.mul_nonneg hmet he2
  have h := Rat.mul_le_mul_of_nonneg_left hq hfactor
  grind

#print axioms second_majorant
#print axioms third_majorant
#print axioms relative_remainder
end PhaseUniform69
