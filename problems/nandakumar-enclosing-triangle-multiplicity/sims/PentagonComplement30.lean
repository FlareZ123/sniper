import Std
set_option warningAsError true
set_option maxHeartbeats 1500000

namespace PentagonComplement30

-- Clearing the derivative of F(z)=z+(1+z^2)/(2*z)*(1-x^2-2*C*x)/(1+x^2),
-- with x'=J*z and x=J*(1+z^2)/2.  Calculus itself is analytic.
theorem far_derivative_factor (z x J C : Rat)
    (hx : 2*x=J*(1+z*z)) :
    2*z*z*(1+x*x)*(1+x*x) + (z*z-1)*(1-x*x-2*C*x)*(1+x*x)
      + z*(1+z*z)*J*z*((-2*x-2*C)*(1+x*x)-(1-x*x-2*C*x)*2*x)
    = ((1+x*x)*(1+z*z)-4*z*z)*(x*x+2*C*x-1) := by
  have h := congrArg (fun t : Rat => t*z*z*((-2*x-2*C)*(1+x*x)-(1-x*x-2*C*x)*2*x)) hx
  grind

-- The stable branch is increasing at every feasible z>=1, x<5/8.
theorem stable_factor_negative (x z : Rat) (hx0 : 0 < x)
    (hx : x < 5/8) (hz : 1 <= z) :
    (1+x*x)*(1+z*z)-4*z*z < 0 := by
  have hx2 := Rat.mul_lt_mul_of_pos_right hx hx0
  have hx3 := Rat.mul_lt_mul_of_pos_left hx (show (0:Rat)<5/8 by grind)
  have hz2 := Rat.mul_nonneg (show 0<=z-1 by grind) (show 0<=z+1 by grind)
  have h := Rat.mul_lt_mul_of_pos_right (show 1+x*x<2 by grind) (show 0<1+z*z by grind)
  grind

-- d/dz[z(1+1/x^2)] has this numerator; it is strictly negative.
theorem convex_numerator (x z : Rat) (hx0 : 0 < x) (hx : x < 1)
    (hz : 1 <= z) : x*x*(1+z*z)+1-3*z*z<0 := by
  have h1 := Rat.mul_lt_mul_of_pos_right hx hx0
  have h2 := Rat.mul_nonneg (show 0<=z-1 by grind) (show 0<=z+1 by grind)
  have h3 := Rat.mul_lt_mul_of_pos_right (show x*x<1 by grind) (show 0<1+z*z by grind)
  grind

-- The p^2/J ratio is <1, giving a genuine nonzero-height bound
-- from the necessary extouch cut depth, not a numerical truncation.
theorem height_ratio_bound (x y : Rat) (hx0 : 0<x) (hx : x<5/8)
    (hy0 : 0<y) (hy : y<1) :
    2*x*x*x*(1+y*y)<(1+x*x)*(1+x*x) := by
  have hx2a := Rat.mul_lt_mul_of_pos_right hx hx0
  have hx2b := Rat.mul_lt_mul_of_pos_left hx (show (0:Rat)<5/8 by grind)
  have hx3a := Rat.mul_lt_mul_of_pos_right (show x*x<25/64 by grind) hx0
  have hx3b := Rat.mul_lt_mul_of_pos_left hx (show (0:Rat)<25/64 by grind)
  have hy2 := Rat.mul_lt_mul_of_pos_right hy hy0
  have hpos := Rat.mul_pos hx0 (Rat.mul_pos hx0 hx0)
  have h1 := Rat.mul_lt_mul_of_pos_left (show 1+y*y<2 by grind) (show 0<2*x*x*x by grind)
  have hxnon : 0<=x*x := Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_nonneg hxnon (show 0<=x*x+2 by grind)
  grind

theorem height_ratio_identity (x y p J : Rat)
    (hp : p*(1+x*x)=2*y*x*x) (hJ : J*(1+y*y)=2*x*y*y) :
    p*p*(1+x*x)*(1+x*x) = J*2*x*x*x*(1+y*y) := by
  have h1 := congrArg (fun t : Rat => t*t) hp
  have h2 := congrArg (fun t : Rat => t*2*x*x*x) hJ
  grind

-- Stable cubic normalized by d^2, avoiding near-unit cancellation.
theorem normalized_cubic (d s r L D B : Rat)
    (hL : L=1-2*d+d*d*(1+s*s)) (hD : D=1-d) (hB : B=1-d*r) :
    B*B*B-(L+2*D)*B+2*L =
      d*d*(1+s*s-(4-d*(1+s*s))*r+3*r*r-d*r*r*r) := by
  grind

-- Exact product of the two stationary contact heights.
theorem product_height (p q B D w : Rat) (hw : w=q-p)
    (h : (p+q)*(p+q)*B*B =
       4*(1-B)*(B-D)*(B-D)+w*w*(2-B)*(2-B)) :
    p*q*B*B=(1-B)*((B-D)*(B-D)+w*w) := by
  grind

theorem normalized_height (p q B D w d r s : Rat)
    (hB : B=1-d*r) (hD : D=1-d) (hw : w=d*s)
    (h : p*q*B*B=(1-B)*((B-D)*(B-D)+w*w)) :
    p*q*(1-d*r)*(1-d*r)=d*d*d*r*((1-r)*(1-r)+s*s) := by
  grind

-- At a double zero, weighted left stationarity gives a nonpositive
-- derivative of K at the zero: z p_eff (1+x^2)=2 x^2.
theorem weighted_derivative (x z h p : Rat)
    (hx : 0<x) (hz : 0<z) (hh : p<=h)
    (hp : z*p*(1+x*x)=2*x*x) : 2*x*x<=z*h*(1+x*x) := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hh (show 0<=z by grind)
  have hxnon : 0<=x*x := Rat.mul_nonneg (by grind) (by grind)
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (show 0<=1+x*x by grind)
  grind

#print axioms far_derivative_factor
#print axioms stable_factor_negative
#print axioms convex_numerator
#print axioms height_ratio_bound
#print axioms height_ratio_identity
#print axioms normalized_cubic
#print axioms product_height
#print axioms normalized_height
#print axioms weighted_derivative
end PentagonComplement30
