import Std

set_option maxHeartbeats 4000000

namespace EllipseAngularScale90

-- Exact geometric-sum derivative of the upper odd arctangent polynomial.
theorem arctan_upper_polynomial_derivative (q : Rat) :
    (1+q^2)*(1-q^2+q^4-q^6+q^8-q^10+q^12-q^14+q^16-q^18+q^20)
      = 1+q^22 := by grind

-- At a physical root R_x<0, replacing the true coordinate drift by
-- a larger value only decreases the directional residual derivative.
theorem conservative_direction (d upper rx rell : Rat)
    (hd : d <= upper) (hr : rx < 0) (hs : 0 < rell+upper*rx) :
    0 < rell+d*rx := by
  have hnon : 0 <= upper-d := by grind
  have hneg : 0 <= -rx := by grind
  have hprod := Rat.mul_nonneg hnon hneg
  grind

-- Exact sign of the physical arc-length integrand derivative, with the
-- nonnegative factors supplied by 0<t<pi/2 and 0<ell<1.
theorem arc_integrand_derivative (ell c2 m : Rat)
    (hl : ell <= 1) (hc : 0 < c2) (hm : 0 <= m) :
    0 < c2+(1-ell)*m := by
  have hn : 0 <= 1-ell := by grind
  have hp := Rat.mul_nonneg hn hm
  grind

-- Formula a*beta'=-beta-2*ell^(3/2)*b' gives a strict upper bound.
theorem angular_derivative (beta scale db : Rat)
    (hs : 0 < scale) (hd : 0 < db) :
    -beta-2*scale*db < -beta := by
  have hp := Rat.mul_pos hs hd
  grind

#print axioms arctan_upper_polynomial_derivative
#print axioms conservative_direction
#print axioms arc_integrand_derivative
#print axioms angular_derivative
end EllipseAngularScale90
