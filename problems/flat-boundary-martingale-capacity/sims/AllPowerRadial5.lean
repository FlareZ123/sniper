import Lean
import Std
namespace AllPowerRadial5

-- Quantile derivative sign: X/Y >= X'/Y', with r<=1.
theorem triangle_cross_nonneg (x y xp yp r : Rat)
    (_hx : 0 <= x) (hy : 0 <= y) (hxp : 0 <= xp)
    (hr : r <= 1) (hsec : xp*y <= yp*x) : 0 <= yp*x-xp*r*y := by
  have h := Rat.mul_nonneg (Rat.mul_nonneg hxp hy) (show 0 <= 1-r by grind)
  grind

-- The right ramp has an upward Jacobian jump at Y=s.
theorem ramp_jump (x s th yp j : Rat)
    (hs : 0 < s) (hxs : x <= s) (hth : 0 <= th)
    (hyp : 0 <= yp) (hj : s*j=th*yp*(s-x)) : 0 <= j := by
  by_cases hn : 0 <= j
  · exact hn
  · have h1 := Rat.mul_nonneg (Rat.mul_nonneg hth hyp) (show 0 <= s-x by grind)
    have h2 := Rat.mul_pos hs (show 0 < -j by grind)
    grind

-- Two left ramps: the lower bound is the bilinear interpolation
-- of its four corner values (variables are normalized probabilities).
theorem ll_corners (p c h e f : Rat) :
    (p-c)*(e+f)-p*e*f+h =
      (1-e)*(1-f)*h + e*(1-f)*(p+h-c) +
      (1-e)*f*(p+h-c) + e*f*(p+h-2*c) := by grind

theorem ll_bound_nonneg (p c h e f : Rat)
    (hh : 0 <= h) (hp : 0 <= p) (hc : 2*c <= p+h)
    (he : 0 <= e) (he1 : e <= 1) (hf : 0 <= f) (hf1 : f <= 1) :
    0 <= (p-c)*(e+f)-p*e*f+h := by
  have h0 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 1-e by grind) (show 0 <= 1-f by grind)) hh
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg he (show 0 <= 1-f by grind)) (show 0 <= p+h-c by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 1-e by grind) hf) (show 0 <= p+h-c by grind)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg he hf) (show 0 <= p+h-2*c by grind)
  rw [ll_corners]
  grind

-- Exact LR reduction after replacing the left covariance by its lower bound.
theorem lr_reduce (p delta e d ct c k v : Rat) :
    e*(ct-c)+d*(p*delta*(1-e)-c)+delta*(d*(p*e+1-p-k)-(k-v)) =
      e*(ct-c)+d*(delta*(1-k)-c)-delta*(k-v) := by grind

-- The key mixed-kernel endpoint identity (b=1).
theorem mixed_endpoint (mu al a p u v r delta k k2 c : Rat)
    (hr : r=a-al) (hd : delta=mu-al)
    (hp : delta=p*(r+(1-a)*u)) (hk : k=p*u) (hk2 : k2=p*v)
    (hc : c=(a-mu)*k+(1-a)*k2) :
    mu*(delta*(1-k)-c)-delta*(k-k2) =
      p*(mu*r*(1-u)+(mu*a-al)*(v-u)) := by grind

theorem mixed_endpoint_pos (mu al a p u v r : Rat)
    (hm : 0 < mu) (hr : 0 < r) (hu : u < 1)
    (hp : 0 < p) (ha : mu*a <= al) (hv : v <= u) :
    0 < p*(mu*r*(1-u)+(mu*a-al)*(v-u)) := by
  have h1 := Rat.mul_pos (Rat.mul_pos hm hr) (show 0 < 1-u by grind)
  have h2 := Rat.mul_nonneg (show 0 <= al-mu*a by grind) (show 0 <= u-v by grind)
  have h3 : 0 < mu*r*(1-u)+(mu*a-al)*(v-u) := by grind
  exact Rat.mul_pos hp h3

theorem lr_interpolation (e A B H : Rat) :
    e*H+A-B = (1-e)*(A-B)+e*(A-B+H) := by grind

#print axioms triangle_cross_nonneg
#print axioms ramp_jump
#print axioms ll_corners
#print axioms ll_bound_nonneg
#print axioms lr_reduce
#print axioms mixed_endpoint
#print axioms mixed_endpoint_pos
#print axioms lr_interpolation
end AllPowerRadial5
