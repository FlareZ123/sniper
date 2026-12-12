import Std
namespace FiniteBoostCore119
open Lean.Grind Std
variable {F : Type} [Lean.Grind.Field F]

def A (D r s : F) : F := r*r+D*s*s
def H (D x t : F) : F := x*x+D*t*t
def N (D x t r s : F) : F := H D x t-A D r s
def rx (D x r s a b : F) : F := x-r*a-D*s*b
def rt (t r s a b : F) : F := t-r*b+s*a
def rr (D x t r a b : F) : F := r-x*a-D*t*b
def rs (x t s a b : F) : F := s-x*b+t*a

theorem residual_norm (D x t r s a b : F) :
  N D (rx D x r s a b) (rt t r s a b) (rr D x t r a b) (rs x t s a b) =
    N D x t r s * (1-A D a b) := by
  simp [N,H,A,rx,rt,rr,rs]; grind

theorem C_quadratic (D x t r s a b : F) :
  (rx D x r s a b)^2 - N D x t r s*(1-A D a b) =
    x*x - N D x t r s - 2*x*r*a - 2*x*D*s*b +
    (r*r+N D x t r s)*a*a + 2*D*r*s*a*b +
    (D*D*s*s+D*N D x t r s)*b*b := by
  simp [rx,A]; grind

theorem quadratic_not_zero (D n r s : F) (hD : D ≠ 0) (hn : n ≠ 0) (h2 : (2:F) ≠ 0) :
    ¬ ((r*r+n=0) ∧ (2*D*r*s=0) ∧ (D*D*s*s+D*n=0)) := by
  intro h
  have hr : r ≠ 0 := by intro h0; rw [h0] at h; grind
  have hs : s ≠ 0 := by
    intro h0
    rw [h0] at h
    have hi := Field.mul_inv_cancel hD
    grind
  have hD' := Field.mul_inv_cancel hD
  have h2' := Field.mul_inv_cancel h2
  have hr' := Field.mul_inv_cancel hr
  have hs' := Field.mul_inv_cancel hs
  grind

theorem image_norm (D x t a b : F) :
    A D (x*a+D*t*b) (x*b-t*a) = H D x t * A D a b := by
  simp [A,H]; grind

theorem no_zero_spatial_when_H_zero (D x t r s a b : F) (hh : H D x t = 0)
    (hn : N D x t r s ≠ 0) : ¬ (rr D x t r a b = 0 ∧ rs x t s a b = 0) := by
  intro h
  have hr : r=x*a+D*t*b := by simp [rr] at h; grind
  have hs : s=x*b-t*a := by simp [rs] at h; grind
  have hi := image_norm D x t a b
  unfold N at hn
  rw [hr,hs,hi,hh] at hn
  grind

#print axioms residual_norm
#print axioms C_quadratic
#print axioms quadratic_not_zero
#print axioms image_norm
#print axioms no_zero_spatial_when_H_zero
end FiniteBoostCore119
