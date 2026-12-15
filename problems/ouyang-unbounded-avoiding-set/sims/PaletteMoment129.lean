import Std
import Std.Tactic

/-! Rational sublemmas for the analytic W5 five-phase determinant proof.
    No matrix or real-log theorem is claimed formalized here. -/
namespace PaletteMoment129

theorem moment_rewrite (mu : Rat) :
    (mu - 2)^2 + (4*mu - 6) = mu^2 - 2 := by grind

theorem moment_upper (mu : Rat) (h3 : mu ≤ 3) :
    mu / 2 - 1 - (mu^2 - 2)/25 ≤ 11/50 := by
  have h : 0 ≤ (3-mu)*(19-2*mu) := by
    apply Rat.mul_nonneg <;> grind
  grind

theorem exp_endpoint :
    (9 : Rat)/2 < 1 + 77/50 + (77/50)^2/2 +
                    (77/50)^3/6 + (77/50)^4/24 := by grind

theorem log_threshold : (11 : Rat)/50 < 2/9 := by grind

theorem cancel_square (r c : Rat) (hr : 0 ≤ r) (hc : r ≤ c) :
    1 + r^2 - c*r ≤ 1 := by
  have h : 0 ≤ r*(c-r) := Rat.mul_nonneg hr (by grind)
  grind

theorem phi_squared_bound : (223 : Rat)^2 < 5*100^2 := by grind

theorem near_unit_det_bound : (5 : Rat)/2 < (49/50)^2 * (523/200) := by grind

theorem phi_lower : (111 : Rat)^2 < 5*50^2 := by grind

theorem determinant_radius_lower : (79 : Rat)^2 < (5/2)*50^2 := by grind

theorem scaled_endpoint (t : Rat) (ht : 15/16 ≤ t) (ht1 : t ≤ 1) :
    t^2 + 5/2 - (12719/5000)*t < 1 := by
  have h : 0 ≤ (t-15/16)*(12719/5000-t-15/16) := by
    apply Rat.mul_nonneg <;> grind
  grind

-- Convex interpolation on the radial interval [0,K], with positive K.
theorem radial_convex (b K a c : Rat) (hb : 0 ≤ b) (hK : b ≤ K)
    (ha : a^2 ≤ 1) (hend : a^2 + K^2 - c*a*K ≤ 1) :
    a^2 + b^2 - c*a*b ≤ 1 := by
  by_cases hk : K = 0
  · have hb0 : b = 0 := by grind
    subst K; subst b; grind
  · have hkpos : 0 < K := by grind
    have h1 : 0 ≤ b*(K-b) := Rat.mul_nonneg hb (by grind)
    have h2 : 0 ≤ b*(1 - (a^2 + K^2 - c*a*K)) := Rat.mul_nonneg hb (by grind)
    have h3 : 0 ≤ (K-b)*(1-a^2) := Rat.mul_nonneg (by grind) (by grind)
    have h4 : 0 ≤ K*(1-(a^2+b^2-c*a*b)) := by
      have h5 : 0 ≤ K*b*(K-b) := Rat.mul_nonneg (Rat.mul_nonneg (by grind) hb) (by grind)
      grind
    by_cases hn : a^2+b^2-c*a*b ≤ 1
    · exact hn
    · have hh : 0 < K*((a^2+b^2-c*a*b)-1) := Rat.mul_pos hkpos (by grind)
      grind

#print axioms moment_rewrite
#print axioms moment_upper
#print axioms exp_endpoint
#print axioms log_threshold
#print axioms cancel_square
#print axioms phi_squared_bound
#print axioms near_unit_det_bound
#print axioms phi_lower
#print axioms determinant_radius_lower
#print axioms scaled_endpoint
#print axioms radial_convex
end PaletteMoment129
