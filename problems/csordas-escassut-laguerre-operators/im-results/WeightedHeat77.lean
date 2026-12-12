import Std

namespace WeightedHeat77

/-- The singular near upper-upper force cancels to second order in
    the horizontal separation when differentiating weighted height. -/
theorem upper_pair_cancel (vi vj wi wj di dj dx : Rat) :
    (vi*di-vj*dj)*dx-(wi-wj)*(vi-vj) =
    vi*(di-dj)*dx+(vi-vj)*(dj*dx-(wi-wj)) := by grind

/-- The corresponding cross-conjugate horizontal pair decomposition. -/
theorem cross_pair_cancel (vi vj di dj dx : Rat) :
    (vi*di-vj*dj)*dx = vi*(di-dj)*dx+(vi-vj)*dj*dx := by grind

/-- The squared AM-GM identity for own-conjugate plus real-root loss. -/
theorem own_real_square (v S : Rat) :
    (1+2*v*v*S)*(1+2*v*v*S)-8*v*v*S =
    (1-2*v*v*S)*(1-2*v*v*S) := by grind

/-- Far-pair separation relative to the larger regularization scale. -/
theorem far_pair (a b d eta : Rat) (h : a <= b+d) (hf : eta*b < d)
    (he : 0 < eta) : eta*a < (1+eta)*d := by
  have hh := Rat.mul_nonneg (show 0 <= eta by grind) (show 0 <= b+d-a by grind)
  grind

/-- Comparable near-pair scales. -/
theorem near_pair (a b d eta : Rat) (h : b <= a+d) (hd : d <= eta*a) :
    b <= (1+eta)*a := by grind

/-- Combining the two differential bounds eliminates the dissipation term. -/
theorem weighted_derivative (n np vp D C K eps : Rat)
    (hn : -C*n-eps*D <= np) (hv : vp <= -D/2+K*n)
    (he : 0 <= eps) : -(C+2*eps*K)*n <= np-2*eps*vp := by
  have hp := Rat.mul_nonneg he (show 0 <= -D/2+K*n-vp by grind)
  grind

/-- Weighted count minus a small multiple of weighted height is positive. -/
theorem weighted_positive (N V c A : Rat)
    (hN : 0 <= N) (hV : V <= A*N) (hc : 0 <= c)
    (hsmall : c*A <= 1/2) : N/2 <= N-c*V := by
  have h1 := Rat.mul_nonneg hc (show 0 <= A*N-V by grind)
  have h2 := Rat.mul_nonneg hN (show 0 <= 1/2-c*A by grind)
  grind

#print axioms upper_pair_cancel
#print axioms cross_pair_cancel
#print axioms own_real_square
#print axioms far_pair
#print axioms near_pair
#print axioms weighted_derivative
#print axioms weighted_positive
end WeightedHeat77
