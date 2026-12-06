import Std

set_option maxHeartbeats 4000000

namespace EllipseNearObstacle84

-- The half-angle change of variables, before dividing by 1+x.
theorem halfangle_jacobian (x : Rat) :
  (1+x)^2+(1-x)^2=2*(1+x^2) := by grind

theorem normal_c (x p : Rat) :
  (1+x)+(1-x)*p=(1+p)+(1-p)*x := by grind

theorem normal_d (x p : Rat) :
  (1-x)-(1+x)*p=(1-p)-(1+p)*x := by grind

theorem normal_e (x p : Rat) :
  (1+x)-(1-x)*p=(1-p)+(1+p)*x := by grind

theorem normal_f (x p : Rat) :
  (1-x)+(1+x)*p=(1+p)-(1-p)*x := by grind

-- The four numerator polynomials exchange in pairs on reflection.
theorem reflected_c (x p : Rat) :
  (1+p)+(1-p)*(-x)=(1+p)-(1-p)*x := by grind

theorem reflected_d (x p : Rat) :
  (1-p)-(1+p)*(-x)=(1-p)+(1+p)*x := by grind

theorem forcing_poly (a x : Rat) :
  (1+x)^2+(2*a^2-1)*(1-x)^2 =
  2*a^2*(1+x^2)+4*(1-a^2)*x := by grind

-- Subtracting the signed linear numerator removes exactly twice its
-- negative part; the coefficient on the cusp correction is consequently exact.
theorem cusp_correction (d : Rat) (hd : d <= 0) :
  max d (-d) - d = -2*d := by grind

def pp (x : Rat) : Rat := max 0 x

-- The scalar nonnegative-obstacle residual is monotone in the additive error.
theorem pp_mono (x y : Rat) (h : x <= y) : pp x <= pp y := by
  unfold pp
  grind

theorem pp_increment_nonneg (x e : Rat) (he : 0 <= e) :
  0 <= pp (x+e)-pp x ∧ pp (x+e)-pp x <= e := by
  unfold pp
  grind

theorem pp_increment_nonpos (x e : Rat) (he : e <= 0) :
  e <= pp (x+e)-pp x ∧ pp (x+e)-pp x <= 0 := by
  unfold pp
  grind

theorem pp_difference_inc (x y e : Rat) (hxy : x <= y) (he : 0 <= e) :
  pp (x+e)-pp x <= pp (y+e)-pp y := by
  unfold pp
  grind

theorem pp_difference_dec (x y e : Rat) (hxy : x <= y) (he : e <= 0) :
  pp (y+e)-pp y <= pp (x+e)-pp x := by
  unfold pp
  grind

-- This is exactly diffpos's case selection on the sign of the error bound.
theorem diffpos_lower (a b x l e : Rat) (hax : a <= x) (hxb : x <= b)
    (hle : l <= e) :
    pp ((if l < 0 then b else a)+l)-pp (if l < 0 then b else a)
      <= pp (x+e)-pp x := by
  have h := pp_mono (x+l) (x+e) (by grind)
  split <;> rename_i hl
  · have h' := pp_difference_dec x b l hxb (by grind)
    grind
  · have h' := pp_difference_inc a x l hax (by grind)
    grind

theorem diffpos_upper (a b x u e : Rat) (hax : a <= x) (hxb : x <= b)
    (heu : e <= u) :
    pp (x+e)-pp x <=
    pp ((if 0 < u then b else a)+u)-pp (if 0 < u then b else a) := by
  have h := pp_mono (x+e) (x+u) (by grind)
  split <;> rename_i hu
  · have h' := pp_difference_inc x b u hxb (by grind)
    grind
  · have h' := pp_difference_dec a x u hax (by grind)
    grind

-- A bilinear proposal uses nonnegative barycentric weights.
-- This is the scalar interpolation enclosure needed for its cellwise masses.
theorem interpolate (a b l u t : Rat) (ha : l <= a ∧ a <= u)
    (hb : l <= b ∧ b <= u) (ht : 0 <= t ∧ t <= 1) :
    l <= (1-t)*a+t*b ∧ (1-t)*a+t*b <= u := by
  have h1 : 0 <= (1-t)*(a-l) := by
    exact Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= t*(b-l) := by
    exact Rat.mul_nonneg ht.1 (by grind)
  have h3 : 0 <= (1-t)*(u-a) := by
    exact Rat.mul_nonneg (by grind) (by grind)
  have h4 : 0 <= t*(u-b) := by
    exact Rat.mul_nonneg ht.1 (by grind)
  grind

-- Uniform residual estimate: E <= R + rho*E, rho<1.
theorem residual_bound (E R rho : Rat) (h : E <= R + rho*E)
    (_hr : rho < 1) : (1-rho)*E <= R := by grind

#print axioms halfangle_jacobian
#print axioms normal_c
#print axioms normal_d
#print axioms normal_e
#print axioms normal_f
#print axioms reflected_c
#print axioms reflected_d
#print axioms forcing_poly
#print axioms cusp_correction
#print axioms pp_mono
#print axioms pp_increment_nonneg
#print axioms pp_increment_nonpos
#print axioms pp_difference_inc
#print axioms pp_difference_dec
#print axioms diffpos_lower
#print axioms diffpos_upper
#print axioms interpolate
#print axioms residual_bound

end EllipseNearObstacle84
