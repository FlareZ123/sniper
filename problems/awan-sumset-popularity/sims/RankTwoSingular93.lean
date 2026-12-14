import Lean

namespace AwanRankTwoSingular93

-- Euler identities for a homogeneous cubic plus a linear form.
theorem affine_singular_euler (f l : Int) (h0 : f+l=0) (h1 : 3*f+l=0) :
    f=0 ∧ l=0 := by omega

-- Restriction of the Hessian to the span of the singular point and
-- a direction where the linear part is nonzero has nonzero determinant.
theorem hessian_minor (q b c l : Int) (hq : q=0) (hb : b = -2*l) :
    q*c-b*b = -4*l*l := by grind

theorem hessian_minor_nonzero (q b c l : Int) (hq : q=0) (hb : b = -2*l)
    (hl : l ≠ 0) : q*c-b*b ≠ 0 := by
  rw [hessian_minor q b c l hq hb]
  exact Int.mul_ne_zero (Int.mul_ne_zero (by decide : (-4 : Int) ≠ 0) hl) hl

-- Prime-exponent bookkeeping for the two-coordinate lifting bound.
theorem ignored_loss (e n : Nat) (he : e ≤ 4*n) : e ≤ 4*n := he
theorem smooth_loss (e j n : Nat) (hj : j ≤ 2*n) :
    e - (e-j) ≤ 2*n := by omega
theorem low_gradient_loss (e j n : Nat) (hj : 2*n < j) (he : 2*j < e) :
    e - ((e-j)+(j-n)) ≤ n := by omega
theorem high_gradient_loss (e n : Nat) :
    e - (2*((e+1)/2-n)) ≤ 2*n := by omega
theorem high_gradient_lift (e n : Nat) (he : 4*n < e) :
    2*n < (e+1)/2 := by omega

theorem homogeneous_modulus (e j : Nat) :
    e ≤ 3*j+(e-3*j) := by omega

theorem cubic_rank_volume (r j e : Nat) (hr : 3 ≤ r) :
    e ≤ r*j+(e-3*j) := by
  have h : 3*j ≤ r*j := Nat.mul_le_mul_right j hr
  omega

#print axioms affine_singular_euler
#print axioms hessian_minor
#print axioms hessian_minor_nonzero
#print axioms ignored_loss
#print axioms smooth_loss
#print axioms low_gradient_loss
#print axioms high_gradient_loss
#print axioms high_gradient_lift
#print axioms homogeneous_modulus
#print axioms cubic_rank_volume

end AwanRankTwoSingular93
