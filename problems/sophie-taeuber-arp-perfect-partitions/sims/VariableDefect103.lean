import Std

namespace VariableDefect103

/-
The Q-dependent corridor extraction uses a full-neighbor square scale
W = n^sigma and assumes a putative population r > Q^20 n^epsilon.
All exponents are represented over a common positive denominator:
  epsilon = e/N, sigma = s/N.
The geometric estimates are
  m >= r/(Q^2 W), h <= Q^2 W,
  T0^2/A <= Q^8 W^4/r,
  L/(h*sqrt(r)) >= sqrt(r)/(Q^10 W^5).
Taking 20*s < e makes the seed and barrier margins strict.
-/

theorem barrier_margin (e s : Nat) (h : 20*s < e) :
    10*s < e := by omega

theorem transverse_seed_margin (e s : Nat) (h : 20*s < e) :
    8*s < e := by omega

theorem corridor_length_margin (e s : Nat) (h : 20*s < e) :
    s < e := by omega

theorem height_is_sub_epsilon_scale (e s : Nat) (h : 20*s < e) :
    2*s < e := by omega

theorem barrier_power_positive (e s : Nat) (h : 20*s < e) :
    2*e > 20*s := by omega

theorem seed_error_power_negative (e s : Nat) (h : 20*s < e) :
    e > 8*s := by omega

/- The separate variable-defect gate used by a possible extension D <= n^delta. -/
theorem strict_template_gate
    (N d : Nat) (h : 9*d < N) : 18*d < 2*N := by omega

theorem local_projection_error_negative
    (N d s : Nat) (hD : 9*d < N) (hS : 4*s < N) :
    9*d + 5*s < 6*N := by omega

#print axioms barrier_margin
#print axioms transverse_seed_margin
#print axioms corridor_length_margin
#print axioms height_is_sub_epsilon_scale
#print axioms barrier_power_positive
#print axioms seed_error_power_negative
#print axioms strict_template_gate
#print axioms local_projection_error_negative

end VariableDefect103
