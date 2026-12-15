import Std

/-! Exact rational algebra used in the endpoint-space area inequality,
parabolic replacement and sharp opposite-side avoidance. Geometric area,
convexity, integrals and real calculus are proved separately. -/
namespace SquareChord38

theorem plateau_bound :
    (2/5 : Rat)*(1+(7/38)^2/2)+49/919600+7/76 < 1/2 := by grind

theorem explicit_gain :
    (7/100 : Rat)^7/(1050*(2/5)^6) = 117649/61440000000000 := by grind

/-- The area functional with endpoint values p and q and derivative
energy E. Cross terms vanish by the integration-by-parts identity. -/
theorem area_decomposition (A p q E cross : Rat)
    (hc : cross = A*(p+q)) :
    ((A+p)^2+(A+q)^2-(A^2/3+2*cross+E))/2
      = 5*A^2/6+(p^2+q^2-E)/2 := by grind

theorem trace_margin (p q E : Rat) (hE : 0 ≤ E)
    (htrace : p^2+q^2 ≤ 2*E/3) :
    (p^2+q^2-E)/2 ≤ -E/6 := by grind

theorem sharp_constant (A c : Rat) (h : c = 5*A/6) :
    5*A^2/6 = 6*c^2/5 := by grind

/-- Endpoint-space split: concentrate the entire allowance in one side. -/
theorem split_allowance (u v c : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (hc : u+v ≤ c) : u^2+v^2 ≤ c^2 := by
  have h1 : 0 ≤ u*v := Rat.mul_nonneg hu hv
  have h2 : 0 ≤ c-(u+v) := by grind
  have h3 : 0 ≤ c+(u+v) := by grind
  have h4 : 0 ≤ (c-(u+v))*(c+(u+v)) := Rat.mul_nonneg h2 h3
  grind

/-- Numerator of derivative of (L-a)^2/L^3. -/
theorem projection_derivative (L a : Rat) :
    2*(L-a)*L-3*(L-a)^2 = (L-a)*(3*a-L) := by grind

theorem projection_monotone_sign (L a : Rat) (ha : 1/3 ≤ a)
    (hL : L ≤ 1) (hl : a ≤ L) : 0 ≤ (L-a)*(3*a-L) := by
  exact Rat.mul_nonneg (by grind) (by grind)

theorem full_half_bound (adj lr bt : Rat) (ha : adj ≤ 2)
    (hl : lr ≤ 3/10) (hb : bt ≤ 3/10) :
    (adj+lr+bt)/6 ≤ 13/30 := by grind

#print axioms plateau_bound
#print axioms explicit_gain
#print axioms area_decomposition
#print axioms trace_margin
#print axioms sharp_constant
#print axioms split_allowance
#print axioms projection_derivative
#print axioms projection_monotone_sign
#print axioms full_half_bound
end SquareChord38
