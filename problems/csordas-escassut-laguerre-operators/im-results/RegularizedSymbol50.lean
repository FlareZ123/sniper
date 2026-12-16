import Std

theorem sq_nonneg (x : Rat) : 0 <= x*x := by
  by_cases hx : 0 <= x
  . exact Rat.mul_nonneg hx hx
  . have hn : 0 <= -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

-- Numerators after clearing the positive squared-distance denominators.
theorem regularized_mass_identity (t rho mu Y : Rat) :
  (t-rho)^2+(Y*mu)^2 = (rho-t)^2+mu^2*Y^2 := by grind

theorem reciprocal_mass_comparison (r y : Rat) :
  r*r <= r*r+y*y := by
  have hy := sq_nonneg y
  grind

theorem local_count_weight (r R Y : Rat) (_hR : 0 <= R) (hr : -R <= r) (hr' : r <= R) :
  r*r+Y*Y <= R*R+Y*Y := by
  have h := Rat.mul_nonneg (show 0 <= R-r by grind) (show 0 <= R+r by grind)
  grind

theorem far_shift_square (r Y : Rat) :
  r*r <= r*r+Y*Y := reciprocal_mass_comparison r Y

theorem gaussian_dual_subcritical (a gamma tau : Rat) (_hg : 0 < gamma)
    (ht : 4*gamma*tau = 1) (ha : 4*a*gamma < 1) :
  4*tau*(4*gamma*gamma*a) < 1 := by
  have he : 4*tau*(4*gamma*gamma*a) = 4*gamma*a := by grind
  grind

theorem endpoint_capacity (alpha a s farMass eps : Rat)
    (h : 2*alpha+farMass >= s-eps) (hs : 2*a < s-eps) :
  2*a < 2*alpha+farMass := by grind

theorem polynomial_remainder_degree (d m : Nat) (h : m < d-1) :
  1 < d-m := by omega

theorem near_root_factor_monic (x y c : Rat) :
  ((x-c)^2+y*y)*((x+c)^2+y*y) = (c*c-x*x-y*y)^2+4*c*c*y*y := by grind

#print axioms regularized_mass_identity
#print axioms reciprocal_mass_comparison
#print axioms local_count_weight
#print axioms gaussian_dual_subcritical
#print axioms endpoint_capacity
#print axioms polynomial_remainder_degree
#print axioms near_root_factor_monic
