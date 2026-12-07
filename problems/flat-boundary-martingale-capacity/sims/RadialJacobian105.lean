import Lean
import Std

namespace RadialJacobian105

-- The two quantile-Jacobian identities, with the reciprocal-slope
-- denominator cleared. U,V are negative log derivatives at X,Y;
-- A,B are the derivatives of the increasing quantiles.
theorem constant_identity (l t u v a b : Rat) :
    (l*v+t*u)*(l*u*a*a+t*v*b*b)-u*v*(l*a+t*b)*(l*a+t*b)
      = l*t*(v*b-u*a)*(v*b-u*a) := by
  grind

theorem linear_identity (l t u v a b x y : Rat) :
    (l*v+t*u)*(l*u*a*a*y+t*v*b*b*x)
      -u*v*(l*a+t*b)*(l*a*y+t*b*x)
      = l*t*(v*b-u*a)*(v*b*x-u*a*y) := by
  grind

-- Constant generator W0: strict positive derivative when both interpolation
-- weights are positive and V B > U A.
theorem constant_jacobian_strict (l t u v a b h : Rat)
    (hl : 0 < l) (ht : 0 < t) (hu : 0 < u) (hv : 0 < v)
    (ha : 0 < a) (hb : 0 < b)
    (hH : h*(l*v+t*u) <= u*v) (hgap : u*a < v*b) :
    0 < l*u*a*a+t*v*b*b-h*(l*a+t*b)*(l*a+t*b) := by
  let den := l*v+t*u
  have hd : 0 < den := by
    have h1 := Rat.mul_pos hl hv
    have h2 := Rat.mul_pos ht hu
    grind
  have hc : 0 < l*a+t*b := by
    have h1 := Rat.mul_pos hl ha
    have h2 := Rat.mul_pos ht hb
    grind
  have hpos := Rat.mul_pos (Rat.mul_pos hl ht)
    (Rat.mul_pos (show 0 < v*b-u*a by grind) (show 0 < v*b-u*a by grind))
  have hreserve := Rat.mul_nonneg (show 0 <= u*v-h*den by grind)
    (Rat.mul_nonneg (Rat.le_of_lt hc) (Rat.le_of_lt hc))
  have hident := constant_identity l t u v a b
  have hcleared : 0 < den*(l*u*a*a+t*v*b*b-h*(l*a+t*b)*(l*a+t*b)) := by
    grind
  by_cases hn : 0 < l*u*a*a+t*v*b*b-h*(l*a+t*b)*(l*a+t*b)
  · exact hn
  · have hbad := Rat.mul_nonneg (Rat.le_of_lt hd)
      (show 0 <= -(l*u*a*a+t*v*b*b-h*(l*a+t*b)*(l*a+t*b)) by grind)
    grind

-- Linear generator W1: the bracket is nonnegative, so the separate
-- positive cross term A B gives a strictly positive full derivative.
theorem linear_jacobian_bracket (l t u v a b h x y : Rat)
    (hl : 0 < l) (ht : 0 < t) (hu : 0 < u) (hv : 0 < v)
    (ha : 0 < a) (hb : 0 < b) (hx : 0 <= x) (hy : 0 <= y)
    (hH : h*(l*v+t*u) <= u*v)
    (hgap : u*a <= v*b) (hsec : u*a*y <= v*b*x) :
    0 <= l*u*a*a*y+t*v*b*b*x-h*(l*a+t*b)*(l*a*y+t*b*x) := by
  let den := l*v+t*u
  have hd : 0 < den := by
    have h1 := Rat.mul_pos hl hv
    have h2 := Rat.mul_pos ht hu
    grind
  have hc : 0 <= l*a+t*b := by
    have h1 := Rat.mul_pos hl ha
    have h2 := Rat.mul_pos ht hb
    grind
  have he : 0 <= l*a*y+t*b*x := by
    have h1 := Rat.mul_nonneg (Rat.le_of_lt (Rat.mul_pos hl ha)) hy
    have h2 := Rat.mul_nonneg (Rat.le_of_lt (Rat.mul_pos ht hb)) hx
    grind
  have hpos := Rat.mul_nonneg (Rat.le_of_lt (Rat.mul_pos hl ht))
    (Rat.mul_nonneg (show 0 <= v*b-u*a by grind) (show 0 <= v*b*x-u*a*y by grind))
  have hreserve := Rat.mul_nonneg (show 0 <= u*v-h*den by grind)
    (Rat.mul_nonneg hc he)
  have hident := linear_identity l t u v a b x y
  have hcleared : 0 <= den*(l*u*a*a*y+t*v*b*b*x-h*(l*a+t*b)*(l*a*y+t*b*x)) := by
    grind
  by_cases hn : 0 <= l*u*a*a*y+t*v*b*b*x-h*(l*a+t*b)*(l*a*y+t*b*x)
  · exact hn
  · have hbad := Rat.mul_pos hd
      (show 0 < -(l*u*a*a*y+t*v*b*b*x-h*(l*a+t*b)*(l*a*y+t*b*x)) by grind)
    grind

theorem secant_cross (u v a b x y : Rat)
    (hu : 0 <= u) (hb : 0 <= b) (hx : 0 <= x)
    (huv : u <= v) (hsec : a*y <= b*x) :
    u*a*y <= v*b*x := by
  have h1 := Rat.mul_nonneg hu (show 0 <= b*x-a*y by grind)
  have h2 := Rat.mul_nonneg (show 0 <= v-u by grind) (Rat.mul_nonneg hb hx)
  grind

-- The single-branch case: log derivative of rho(theta Y)/rho(Y).
theorem single_branch_ratio_strict (th hy hz : Rat)
    (hth : 0 <= th) (ht1 : th < 1) (hhy : 0 < hy) (hhz : hz <= hy) :
    0 < hy-th*hz := by
  have h1 := Rat.mul_nonneg hth (show 0 <= hy-hz by grind)
  have h2 := Rat.mul_pos hhy (show 0 < 1-th by grind)
  grind

-- Lower bound for every left-left kernel, including strict n=0 case
-- when the actual positive-knot means e,f are strictly below 1.
theorem ll_corners_strict (p c tail e f : Rat)
    (hp : 0 <= p) (ht : 0 < tail) (hc : 2*c <= p+tail)
    (he : 0 <= e) (hf : 0 <= f) (he1 : e < 1) (hf1 : f < 1) :
    0 < (p-c)*(e+f)-p*e*f+tail := by
  have h0 := Rat.mul_pos (Rat.mul_pos (show 0 < 1-e by grind) (show 0 < 1-f by grind)) ht
  have h1 := Rat.mul_nonneg (Rat.mul_nonneg he (show 0 <= 1-f by grind)) (show 0 <= p+tail-c by grind)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 <= 1-e by grind) hf) (show 0 <= p+tail-c by grind)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg he hf) (show 0 <= p+tail-2*c by grind)
  grind

-- Mixed endpoint identity with all measure moment relations explicit.
theorem mixed_endpoint_identity (mu al a p u v r d k k2 c : Rat)
    (hr : r = a-al) (hd : d=mu-al)
    (hp : d=p*(r+(1-a)*u)) (hk : k=p*u) (hk2 : k2=p*v)
    (hc : c=(a-mu)*k+(1-a)*k2) :
    mu*(d*(1-k)-c)-d*(k-k2)
      = p*(mu*r*(1-u)+(mu*a-al)*(v-u)) := by
  grind

theorem mixed_endpoint_strict (mu al a p u v r : Rat)
    (hm : 0 < mu) (hr : 0 < r) (hu : u < 1)
    (hp : 0 < p) (ha : mu*a <= al) (hv : v <= u) :
    0 < p*(mu*r*(1-u)+(mu*a-al)*(v-u)) := by
  have h1 := Rat.mul_pos (Rat.mul_pos hm hr) (show 0 < 1-u by grind)
  have h2 := Rat.mul_nonneg (show 0 <= al-mu*a by grind) (show 0 <= u-v by grind)
  have h3 : 0 < mu*r*(1-u)+(mu*a-al)*(v-u) := by grind
  exact Rat.mul_pos hp h3

theorem mixed_interpolation_strict (e z h : Rat)
    (he : 0 <= e) (he1 : e < 1) (hz : 0 < z) (hh : 0 <= z+h) :
    0 < z+e*h := by
  have h1 := Rat.mul_pos (show 0 < 1-e by grind) hz
  have h2 := Rat.mul_nonneg he hh
  grind

-- Ramp-knot jump in the right/right calculation is nonnegative.
theorem ramp_knot_jump (s x th yp rho j : Rat)
    (hs : 0 < s) (hx : x <= s) (hth : 0 <= th)
    (hyp : 0 <= yp) (hr : 0 <= rho)
    (hj : s*j = th*yp*rho*(s-x)) :
    0 <= j := by
  have hp := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hth hyp) hr) (show 0 <= s-x by grind)
  by_cases hn : 0 <= j
  · exact hn
  · have hbad := Rat.mul_pos hs (show 0 < -j by grind)
    grind

#print axioms constant_identity
#print axioms linear_identity
#print axioms constant_jacobian_strict
#print axioms linear_jacobian_bracket
#print axioms secant_cross
#print axioms single_branch_ratio_strict
#print axioms ll_corners_strict
#print axioms mixed_endpoint_identity
#print axioms mixed_endpoint_strict
#print axioms mixed_interpolation_strict
#print axioms ramp_knot_jump

end RadialJacobian105
