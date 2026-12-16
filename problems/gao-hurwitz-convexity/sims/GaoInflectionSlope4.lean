import Init
set_option autoImplicit false
set_option maxHeartbeats 0

/-!
Exact rational certificates for the Agent4 curvature-parameter monotonicity theorem.
Analytic identities (Hurwitz parameter differentiation, Bernoulli B3 integral,
Euler tail, log2 lower bound) are proved in the linked prose manuscript.
Only rational inequality arithmetic is verified by Lean here.
-/

/-- Strict rational lower margin for H(e), a retained independent bracket. -/
theorem H_at_exp_one_lower_rational :
  (0 : Rat) <
      (5:Rat)/2 - (11:Rat)/4 - (1:Rat)/16 +
      2 * ((1:Rat)/8 + (1:Rat)/27 + (1:Rat)/64 + (1:Rat)/125) -
      (1:Rat)/24 := by decide +kernel

theorem H_at_exp_one_margin :
  (5:Rat)/2 - (11:Rat)/4 - (1:Rat)/16 +
      2 * ((1:Rat)/8 + (1:Rat)/27 + (1:Rat)/64 + (1:Rat)/125) -
      (1:Rat)/24 = (1853:Rat)/108000 := by decide +kernel

theorem exp_one_upper_series_bound :
  (65:Rat)/24 + (1:Rat)/100 < (11:Rat)/4 := by decide +kernel

theorem exp_one_lower_series_bound :
  (8:Rat)/3 < (65:Rat)/24 := by decide +kernel

theorem negative_variation_gap :
  (4:Rat) / ((8:Rat)/3)^3 < (1:Rat)/4 := by decide +kernel

/-- Rational bound for the uniform q>=2 derivative after B3 majorization.
The real-variable proof shows q^s * partial_q F'' < polynomial(log q),
which is bounded above by its value at log q=2/3. -/
theorem q_ge_two_uniform_margin :
  -((95:Rat)/96)*((2:Rat)/3)^2 +
    ((341:Rat)/576)*((2:Rat)/3) +
    ((19:Rat)/3456) = -((137:Rat)/3456) := by
  decide +kernel

theorem q_ge_two_poly_decreasing_at_log_two :
  -((95:Rat)/48)*((2:Rat)/3) + ((341:Rat)/576) < 0 := by
  decide +kernel

theorem log_two_strict_rational_lower :
  (2:Rat)/3 < (56:Rat)/81 := by decide +kernel

/-- Uniform positive q-derivative of F'_q: the endpoint Euler lower margin. -/
theorem q_ge_two_slope_margin :
  ((2:Rat)/3)*((127:Rat)/128) -
      ((1:Rat)/4 + (1:Rat)/16 + (7:Rat)/384) = (127:Rat)/384 := by
  decide +kernel

theorem q_ge_two_slope_margin_positive :
  (0:Rat) < (127:Rat)/384 := by decide +kernel

theorem cubic_tail_q_two_constant :
  ((163:Rat)/27) + ((58:Rat)/9)*((2:Rat)/3) +
      ((4:Rat)/3)*((2:Rat)/3)^2 > 0 := by decide +kernel

#print axioms H_at_exp_one_lower_rational
#print axioms H_at_exp_one_margin
#print axioms exp_one_upper_series_bound
#print axioms exp_one_lower_series_bound
#print axioms negative_variation_gap
#print axioms q_ge_two_uniform_margin
#print axioms q_ge_two_poly_decreasing_at_log_two
#print axioms log_two_strict_rational_lower
#print axioms cubic_tail_q_two_constant

#print axioms q_ge_two_slope_margin
#print axioms q_ge_two_slope_margin_positive
