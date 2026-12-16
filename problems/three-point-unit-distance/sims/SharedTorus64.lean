import Lean

-- Exact rational polynomial identities used in the real geometric proof.
theorem sphere_row_norm (b g : Rat) :
    (b-1)^2 * b + 4*g*(b-1)*g + 4*g^2 = b*((b-1)^2 + 4*g^2) := by grind

theorem sphere_axis_norm (b g : Rat) :
    4*g^2*b + 4*g*(1-b)*g + (1-b)^2 = (b-1)^2 + 4*g^2 := by grind

theorem sphere_row_inner (b g : Rat) :
    (b-1)*(2*g)*b + ((b-1)*(1-b)+4*g^2)*g + 2*g*(1-b) = g*((b-1)^2+4*g^2) := by grind

theorem sphere_second_h (b g rho alpha u : Rat)
    (hu : u = 2*alpha*rho-(b-1)*rho^2) :
    rho*(2*g*alpha+(1-b)*rho*g) = g*u := by grind

theorem sphere_second_alpha (b g rho alpha u : Rat)
    (hu : u = 2*alpha*rho-(b-1)*rho^2) :
    2*rho*u*((b-1)*alpha+2*g^2*rho)-(b-1)*u^2 = u*rho^2*((b-1)^2+4*g^2) := by grind

theorem torus_outer_branch (d rho r z2 : Rat)
    (hz : z2 = d^2+2*rho*r-r^2) :
    (z2+r^2-d^2)^2-4*rho^2*r^2=0 := by grind

theorem torus_equiv (d rho r2 z2 : Rat) (h : d^2+rho^2=1/4) :
    (r2+z2-1/4-rho^2)^2 + 4*rho^2*z2-rho^2 = (r2+z2-d^2)^2-4*rho^2*r2 := by grind

theorem sphere_translation_factor (s2 rho2 az lam : Rat) :
    ((s2-rho2)^2+4*rho2*az^2)-(s2-rho2-2*lam)*(s2-rho2) = 4*rho2*az^2+2*lam*(s2-rho2) := by grind

theorem grid_exponents : (5 : Nat)*2=2*5 ∧ 5*6=6*5 ∧ 2+4=6 := by decide

theorem grid_cutoff (k : Nat) (hk : k ≥ 1) : 20*k^5+2 ≤ 32*k^5 := by
  have h : 1 ≤ k^5 := by exact Nat.one_le_pow 5 k hk
  omega

#print axioms sphere_row_norm
#print axioms sphere_axis_norm
#print axioms sphere_row_inner
#print axioms sphere_second_h
#print axioms sphere_second_alpha
#print axioms torus_outer_branch
#print axioms torus_equiv
#print axioms sphere_translation_factor
#print axioms grid_exponents
#print axioms grid_cutoff
