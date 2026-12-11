import Std
namespace BlockVertex29

theorem convex_step (x w e : Rat) (hw : 0 <= w) (h1 : w <= 1)
    (he : e=1 ∨ e= -1) :
    0 <= ((x+1)^2+(x-1)^2-2*x^2)/4 - w*e/2 := by
  have hsq : (x+1)^2+(x-1)^2-2*x^2=2 := by grind
  rw [hsq]
  rcases he with h|h <;> rw [h] <;> grind

theorem convex_step_strict (x w e : Rat) (hw : 0 <= w) (h1 : w < 1)
    (he : e=1 ∨ e= -1) :
    0 < ((x+1)^2+(x-1)^2-2*x^2)/4 - w*e/2 := by
  have hsq : (x+1)^2+(x-1)^2-2*x^2=2 := by grind
  rw [hsq]
  rcases he with h|h <;> rw [h] <;> grind

theorem variance_interp (m t : Rat) :
    (1-t)*m^2+t*(m+1)^2-(m+t)^2=t*(1-t) := by grind

theorem interval_concavity (a b t : Rat) (ht : 0 <= t) (h1 : t <= 1) :
    (1-t)*a+t*b <= (1-t)*a+t*b+t*(1-t)/4 := by
  have h : 0 <= t*(1-t) := Rat.mul_nonneg ht (by grind)
  grind

theorem interval_strict (a b t : Rat) (ht : 0 < t) (h1 : t < 1) :
    (1-t)*a+t*b < (1-t)*a+t*b+t*(1-t)/4 := by
  have h : 0 < t*(1-t) := Rat.mul_pos ht (by grind)
  grind

theorem boundary_formula (r ell e : Rat) :
    8*(-(ell/2-1/4)*r+r/4+r*(1-r)/4-(1-(1-2*r)*e)/8)
    = (6-4*ell)*r-2*r*r-1+(1-2*r)*e := by grind

theorem boundary_left (ell e : Rat) (hl : ell < 7/10) (he : 1/2 < e) :
    0 < (6-4*ell)/3-2/9-1+e/3 := by grind

theorem boundary_right (ell e : Rat) (hl : ell < 7/10) (he : e < 1/7) :
    0 < 3-4*ell-e := by grind

theorem boundary_derivative_left (ell e : Rat) (hl : ell < 7/10) (he : e < 3/5) :
    0 < 6-4*ell-4/3-(8/3)*e := by grind

theorem large_residual (r ell e : Rat) (hr : 1 <= r) (hl : ell < 7/10)
    (he : e < 1/7) : 0 < r*(4-4*ell)-1-e := by
  have h : 0 <= (r-1)*(4-4*ell) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem threshold_left (ell e : Rat) (hl : ell < 7/10) (he : 1/2 < e) :
    (2/3:Rat)-e < 3-4*ell := by grind

#print axioms convex_step
#print axioms convex_step_strict
#print axioms variance_interp
#print axioms interval_concavity
#print axioms interval_strict
#print axioms boundary_formula
#print axioms boundary_left
#print axioms boundary_right
#print axioms boundary_derivative_left
#print axioms large_residual
#print axioms threshold_left
end BlockVertex29
