import Std

/-! Supporting exact rational algebra for the odd hypergeometric quotient
    coercivity and Gamma-limit proof. The beta integrals and convergence
    argument are proved on paper, not formalized here. -/
namespace HyperGap36
set_option maxHeartbeats 1000000

def A (r : Rat) : Rat := (1-r)/(1+r)
def B (r : Rat) : Rat := 2*r/(1+r)^2
def C (r : Rat) : Rat := 2*r^2/(1+r)^2

theorem cap_factor (r : Rat) (hr : 0 < r) :
    A r*(1-r-2*r^2) = (1-r)*(1-2*r) := by
  unfold A; grind

theorem cap_ratio (r : Rat) (hr : 0 < r) :
    C r*(1-r^2)/2 = A r*r^2 := by
  unfold C A; grind

theorem cap_A_minus_C (r : Rat) (hr : 0 < r) :
    A r-C r = (1-3*r^2)/(1+r)^2 := by
  unfold A C; grind

theorem cap_A_minus_taper (r : Rat) (hr : 0 < r) :
    A r-(1-r)*(1-2*r) = A r*(r+2*r^2) := by
  unfold A; grind

theorem cap_AB_sum (r : Rat) (hr : 0 < r) :
    A r+B r+C r = 1 := by
  unfold A B C; grind

theorem cap_even_margin (a e j r : Rat) (hr : 0 < r)
    (ha : 0 ≤ a) (hj : 0 ≤ j) (he : e ≤ a*j*r^2) :
    2*(a*j-e)-(a*j+e/r) ≥ a*j*(1-r-2*r^2) := by
  have hp0 : 0 < r⁻¹ := Rat.inv_pos.mpr hr
  have hp : 0 ≤ 1/r := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left he (show 0 ≤ 2+1/r by grind)
  have hi : (2+1/r)*(a*j*r^2) = a*j*(2*r^2+r) := by grind
  rw [hi] at h2
  have heq : (2+1/r)*e = 2*e+e/r := by grind
  rw [heq] at h2
  grind

theorem cap_odd_negative_margin (a c j e r : Rat) (hr : 0 < r)
    (ha : 0 ≤ a) (hc : c ≤ a) (hj : 1 ≤ j) (he : 0 ≤ e)
    (he' : e/r ≤ 2*c) :
    2*(a*j+e)+(a*j-e/r) ≥ a*j := by
  have h0 := Rat.mul_le_mul_of_nonneg_left hj ha
  grind

theorem edge_split (h p u v s : Rat) (hs : s^2=1) (hp : 0 ≤ p) :
    (h-p/2)*u^2 + p/2*(u+s*v)^2-p/2*v^2 = h*u^2+p*s*u*v := by
  grind

theorem prefactor_polynomial (u : Rat) (hu : 0 ≤ u) (hu1 : u ≤ 1) :
    18*(12+53*u) ≥ 12*(2+u)*(3+u)^2 := by
  have h0 : 0 ≤ u*(1-u) := Rat.mul_nonneg hu (by grind)
  have h1 : 0 ≤ u*u*(1-u) := Rat.mul_nonneg (Rat.mul_nonneg hu hu) (by grind)
  grind

-- The direct antiderivatives after expanding (1-r)(1-2r)(1-r/2).
theorem integral_r :
    (1:Rat)/8-(7/2)/24+(7/2)/64-1/160 = 53/1920 := by decide +kernel

theorem integral_r2 :
    (1:Rat)/24-(7/2)/64+(7/2)/160-1/384 = 1/160 := by decide +kernel

theorem product_y2 (a : Rat) :
    a*(a-2)/8+a^3/4+a^2*(a^2-4)/24 = a*(a^2-1)*(a+6)/24 := by grind

theorem limit_value (a v : Rat) :
    -(v^2*a*(a-1)/2-2*v*a*(a^2-1)*(a+6)/24)/4 =
      v*a*(a-1)*((a+1)*(a+6)/48-v/8) := by grind

#print axioms cap_factor
#print axioms cap_ratio
#print axioms cap_A_minus_C
#print axioms cap_A_minus_taper
#print axioms cap_AB_sum
#print axioms cap_even_margin
#print axioms cap_odd_negative_margin
#print axioms edge_split
#print axioms prefactor_polynomial
#print axioms integral_r
#print axioms integral_r2
#print axioms product_y2
#print axioms limit_value
end HyperGap36
