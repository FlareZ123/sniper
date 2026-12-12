import Std

namespace ProjectionSaturation11
set_option maxHeartbeats 0

-- The nonzero quotient layers give a rational bound, multiplied by 4L.
-- This is the exact expanded lower bound after paying for a maximal bin.
theorem maximal_bin_payment (a c B L r : Int)
    (hc : 0 <= c) (hB : a+1 <= B) (hF : a*a+2*a+4 <= 4*B)
    (hL : B <= L) (hr : L <= 4*(r+1)) :
    (a+c)*(a+c)+2*(a+c)+4 <=
      4*L+c*c+2*B*c+(L-B)*(4*r-L) := by
  have h1 := Int.mul_nonneg (show 0 <= B-a-1 by omega) hc
  have h2 := Int.mul_nonneg (show 0 <= L-B by omega) (show 0 <= 4*(r+1)-L by omega)
  grind

-- When baseline origin cardinality already dominates multiplicity.
theorem baseline_payment (a c B : Int)
    (hc : 0 <= c) (hB : a+1 <= B) (hF : a*a+2*a+4 <= 4*B) :
    (a+c)*(a+c)+2*(a+c)+4 <= 4*B+c*c+2*B*c := by
  have h1 := Int.mul_nonneg (show 0 <= B-a-1 by omega) hc
  grind

-- Exact identity relating the scaled layer lower bounds to maximal-bin payment.
theorem layer_expansion (B L c r : Int) :
    B*(4*L+c*c+2*L*c) +
      (L-B)*(4*L+(c-L)*(c-L)+2*L*(c-L)+4*L*r) =
    L*(4*L+c*c+2*B*c+(L-B)*(4*r-L)) := by
  grind

-- The usable intervals of fixed cardinalities in the maximal bin.
theorem regular_interval (L : Int) (h : 2 <= L) :
    L <= 4*((L-2)+1) := by omega

theorem elementary_two_interval (L : Int) (h : 8 <= L) :
    L <= 4*((L-6)+1) := by omega

theorem exceptional_four_interval : (4 : Int) <= 4*(0+1) := by decide

-- If the smaller balanced antisymmetric half spans a proper subgroup,
-- an odd index at least three pays the target (for half size >=3).
theorem half_span (t : Int) (ht : 3 <= t) :
    2*(2*t+1)*(2*t+1)+4*(2*t+1)+8 <= 12*t*(t+1) := by
  have h := Int.mul_nonneg (show 0 <= t-3 by omega) (show 0 <= t+2 by omega)
  grind

-- At the weak triangular lower bound, |G| >= 2*u^2-2,
-- even the larger balanced half receives the full +1 correction.
theorem dense_correction (u M : Int) (hu : 1 <= u) (hM : 2*u*u-2 <= M) :
    2*u*u+3*u <= 2*M+5 := by
  have h := Int.mul_nonneg (show 0 <= 2*u-1 by omega) (show 0 <= u-1 by omega)
  grind

end ProjectionSaturation11
#print axioms ProjectionSaturation11.maximal_bin_payment
#print axioms ProjectionSaturation11.baseline_payment
#print axioms ProjectionSaturation11.layer_expansion
#print axioms ProjectionSaturation11.regular_interval
#print axioms ProjectionSaturation11.elementary_two_interval
#print axioms ProjectionSaturation11.exceptional_four_interval
#print axioms ProjectionSaturation11.half_span
#print axioms ProjectionSaturation11.dense_correction
