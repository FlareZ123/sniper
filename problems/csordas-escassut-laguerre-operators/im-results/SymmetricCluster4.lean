import Std
namespace SymmetricCluster4

-- Newton's inequality gives r <= k/(k+1); use the midpoint theta=(1+r)/2.
theorem midpoint_identity (r : Rat) :
    1 - (1+r)/2 = (1-r)/2 := by grind

theorem midpoint_positive (r : Rat) (h0 : 0 <= r) (h1 : r < 1) :
    0 < (1+r)/2 ∧ (1+r)/2 < 1 ∧ r < (1+r)/2 := by grind

theorem endpoint_gap (r theta : Rat) (ht : theta = (1+r)/2) :
    2*(theta-r) = 1-r := by grind

-- Linear tilt cancels to leading order in the normalized odd jet.
theorem linear_tilt_cancellation (b u theta : Rat) :
    b*((1+u)-(1+3*u)*theta) = b*((1+3*u)*(1-theta)-2*u) := by grind

-- The top two parity-matched terms leave a gap even with a finite odd factor.
theorem odd_factor_cancellation (eps c theta : Rat) :
    c*eps + c*eps*(-theta) = c*eps*(1-theta) := by grind

-- Quantitative certificate for robust Laguerre negativity.
theorem robust_negative (d x y z : Rat) (hd : 0 < d)
    (hx : d/4 <= x) (hz : d/4 <= z)
    (hy0 : -(d/8) <= y) (hy1 : y <= d/8) :
    y*y - x*z < 0 := by
  have hpos : 0 < d/4 := by grind
  have hxx : 0 <= x-d/4 := by grind
  have hzz : 0 <= z-d/4 := by grind
  have hprod := Rat.mul_nonneg hxx hzz
  have hsum : 0 <= (x-d/4)+(z-d/4) := by grind
  have hmul := Rat.mul_nonneg (Rat.le_of_lt hpos) hsum
  have hxy : 0 <= d/8-y := by grind
  have hyz : 0 <= d/8+y := by grind
  have hysq := Rat.mul_nonneg hxy hyz
  have hdsq := Rat.mul_pos hd hd
  grind

#print axioms midpoint_identity
#print axioms midpoint_positive
#print axioms endpoint_gap
#print axioms linear_tilt_cancellation
#print axioms odd_factor_cancellation
#print axioms robust_negative
end SymmetricCluster4
