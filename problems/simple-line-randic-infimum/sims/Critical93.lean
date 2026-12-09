import Std
/-! Rational checks for the critical modified-index coercivity and sharp-profile algebra. -/
namespace Critical93
set_option maxHeartbeats 2000000
private theorem sq_nn (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Rat.pow_nonneg hx
  · have h : 0 ≤ -x := by grind
    have h2 : 0 ≤ (-x)^2 := Rat.pow_nonneg h
    grind
private theorem mul_nn (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b :=
  Rat.mul_nonneg ha hb

theorem critical_identity (t d p s : Rat) (h : (d+1)*p=1) :
  s-d*p=(s+t*p-1)-(t-1)*p := by grind

theorem four_light (d : Rat) (h : 4 ≤ d) :
  2*(d-1)^2 ≥ 3*(d+2) := by
  have h1 := mul_nn (d-4) (2*d+1) (by grind) (by grind)
  grind

theorem degree_three_clique (s : Rat) :
  (s-1/2)^2/4+5*s^2/12 ≥ 5/128 := by
  have h := sq_nn (s-3/16)
  grind

theorem degree_three_no_universal (a u : Rat) :
  (a+u-1/2)^2/4+a^2/2+u/8-1/32 =
  1/128+(a-1/8)^2/2+(a+u-1/4)^2/4 := by grind

theorem degree_three_universal (a u : Rat) :
  (a+u-1/2)^2/4+(a^2+2*a*u)/4+u/8-1/32 =
  (a-1/4)^2/2+u*(a-1/8)+u^2/4 := by grind

theorem degree_three_universal_small (a u : Rat) :
  (a-1/4)^2/2+u*(a-1/8)+u^2/4 =
  (u+2*a-1/4)^2/4+1/64-a^2/2 := by grind

theorem degree_three_universal_large (a u : Rat) (ha : 1/8 ≤ a) (hb : a ≤ 1/5) (hu : 0 ≤ u) :
  (a-1/4)^2/2+u*(a-1/8)+u^2/4 ≥ 1/800 := by
  have h1 := mul_nn (1/5-a) (3/10-a) (by grind) (by grind)
  have h2 := mul_nn u (a-1/8) hu (by grind)
  have h3 := sq_nn u
  grind

theorem degree_three_universal_small_bound (a u : Rat) (ha : 0 ≤ a) (hb : a ≤ 1/8) :
  (u+2*a-1/4)^2/4+1/64-a^2/2 ≥ 1/128 := by
  have h1 := mul_nn (1/8-a) (1/8+a) (by grind) (by grind)
  have h2 := sq_nn (u+2*a-1/4)
  grind

theorem heavy_margin (p : Rat) (hp : 1/16 ≤ p) (_h : p ≤ 1/4) :
  1 ≥ (51/50)*(1-p) := by grind

theorem big_degree_small_row (p s : Rat) (_hp : 0 ≤ p) (h : p ≤ 1/16) (hs : s ≤ 1/2) :
  (s+2*p-1)^2/4 ≥ p^2 := by
  have h1 := mul_nn (1-s-4*p) (1-s) (by grind) (by grind)
  grind

theorem degree_four_reserve : (3:Rat)/4*(2/175)>1/150 := by grind

theorem tangent_algebra (z : Rat) (_hz : 0 ≤ z) : 2*z ≤ 1+z^2 := by
  have h := sq_nn (z-1)
  grind

theorem critical_profile_numer (t r : Rat) (ht : t ≠ 0) (hr : 1+(t-1)*r ≠ 0) :
  1/(2*(1+(t-1)*r)) = 1/(2*t)-(t-1)*(r-1)/(2*t^2)
       +(t-1)^2*(r-1)^2/(2*t^2*(1+(t-1)*r)) := by grind
#print axioms critical_identity
#print axioms four_light
#print axioms degree_three_clique
#print axioms degree_three_no_universal
#print axioms degree_three_universal
#print axioms degree_three_universal_small
#print axioms degree_three_universal_large
#print axioms degree_three_universal_small_bound
#print axioms heavy_margin
#print axioms big_degree_small_row
#print axioms degree_four_reserve
#print axioms tangent_algebra
#print axioms critical_profile_numer
end Critical93
