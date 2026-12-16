import Std
set_option maxHeartbeats 0
namespace DelannoyTwoWeight34

-- c: first (outer) path weight; d: second (inner) path weight.
-- t^2=c*b, a*(b-d)=d*(b+1).
def H (c d t : Rat) := t^4+(d-1)*t^3+2*c*d*t+c^2*d

theorem spectral_identity (c d t a : Rat) (h : a*(t^2-c*d)=d*(t^2+c)) :
    (t^2-c*d)*(t^2-(1-a)*t+c*a) = H c d t := by
  have h' : (t^2-c*d)*(t^2-(1-a)*t+c*a)
      = (t^2-c*d)*(t^2-t)+(t+c)*(a*(t^2-c*d)) := by grind
  rw [h',h]
  unfold H
  grind

theorem threshold_identity (c d t : Rat) :
    H c d t = d*(t^3+2*c*t+c^2)-t^3*(1-t) := by unfold H; grind

-- At H=0, compare a/b= c(1-t)/(t(t+c)) with 1 or 1/2.
theorem spectral_equality (c t a : Rat) (h : t^2-(1-a)*t+c*a=0) :
    a*(t+c)=t*(1-t) := by grind

theorem equality_below_one (c t e : Rat) (hc : 0 < c) (ht : 0 < t)
    (h : e*t*(t+c)=c*(1-t)) (hb : 0 < t^2+2*c*t-c) : e < 1 := by
  have htc := Rat.mul_pos ht (show 0 < t+c by grind)
  by_cases he : e < 1
  · exact he
  · have hm := Rat.mul_nonneg (show 0 ≤ e-1 by grind) (show 0 ≤ t*(t+c) by grind)
    grind

-- The derivative of R_c(t)=t^3(1-t)/(t^3+2ct+c^2) has sign -F.
def F (c t : Rat) := t^4+6*c*t^2+4*c*(c-1)*t-3*c^2

theorem derivative_identity (c t : Rat) :
    (3*t^2-4*t^3)*(t^3+2*c*t+c^2)-t^3*(1-t)*(3*t^2+2*c)
      = -t^2*F c t := by unfold F; grind

-- At the lower band endpoint, c*(1-2t)=t^2; derivative positive.
theorem lower_endpoint_identity (c t : Rat) (h : c*(1-2*t)=t^2) :
    (1-2*t)^2*F c t=4*t^3*(t-1)^3 := by
  have h1 : (c*(1-2*t))^2=t^4 := by rw [h]; grind
  have h2 : (1-2*t)^2*F c t = (1-2*t)^2*t^4
    +(6*t^2-4*t)*(1-2*t)*(c*(1-2*t))+(4*t-3)*(c*(1-2*t))^2 := by unfold F; grind
  rw [h2,h1,h]; grind

theorem lower_endpoint_negative (c t : Rat) (ht : 0 < t) (ht' : t < 1/2)
    (h : c*(1-2*t)=t^2) : F c t < 0 := by
  have hsq := Rat.mul_pos (show 0 < 1-2*t by grind) (show 0 < 1-2*t by grind)
  have h2 := Rat.mul_pos ht ht
  have h3 := Rat.mul_pos h2 ht
  have h4 := Rat.mul_pos (show 0 < 1-t by grind) (show 0 < 1-t by grind)
  have h5 := Rat.mul_pos h4 (show 0 < 1-t by grind)
  have hm := Rat.mul_pos h3 h5
  have hI := lower_endpoint_identity c t h
  by_cases hf : F c t < 0
  · exact hf
  · have hp := Rat.mul_nonneg (show 0 ≤ (1-2*t)^2 by grind) (show 0 ≤ F c t by grind)
    grind

-- At the point where a/b=1/2 on the spectral equality locus,
-- c*(2-3t)=t^2 and F<0, so the interior maximizer is farther right.
theorem half_ratio_identity (c t : Rat) (h : c*(2-3*t)=t^2) :
    (2-3*t)^2*F c t=t^3*(t-1)^2*(9*t-8) := by
  have h1 : (c*(2-3*t))^2=t^4 := by rw [h]; grind
  have h2 : (2-3*t)^2*F c t = (2-3*t)^2*t^4
    +(6*t^2-4*t)*(2-3*t)*(c*(2-3*t))+(4*t-3)*(c*(2-3*t))^2 := by unfold F; grind
  rw [h2,h1,h]; grind

theorem half_ratio_negative (c t : Rat) (ht : 0 < t) (ht' : t < 2/3)
    (h : c*(2-3*t)=t^2) : F c t < 0 := by
  have hs := Rat.mul_pos (show 0 < 2-3*t by grind) (show 0 < 2-3*t by grind)
  have h2 := Rat.mul_pos ht ht
  have h3 := Rat.mul_pos h2 ht
  have h4 := Rat.mul_pos (show 0 < 1-t by grind) (show 0 < 1-t by grind)
  have h5 := Rat.mul_pos h3 h4
  have hm := Rat.mul_pos h5 (show 0 < 8-9*t by grind)
  have hI := half_ratio_identity c t h
  by_cases hf : F c t < 0
  · exact hf
  · have hp := Rat.mul_nonneg (show 0 ≤ (2-3*t)^2 by grind) (show 0 ≤ F c t by grind)
    grind

theorem ratio_below_half (c t e : Rat) (hc : 0 < c) (ht : 0 < t)
    (h : e*t*(t+c)=c*(1-t)) (hb : 0 < t^2+3*c*t-2*c) : e < 1/2 := by
  have htc := Rat.mul_pos ht (show 0 < t+c by grind)
  by_cases he : e < 1/2
  · exact he
  · have hm := Rat.mul_nonneg (show 0 ≤ 2*e-1 by grind) (show 0 ≤ t*(t+c) by grind)
    grind

-- Upper band endpoint c*(2t+1)=t^2: switch of maximum location.
theorem upper_endpoint_identity (c t : Rat) (h : c*(2*t+1)=t^2) :
    (2*t+1)^2*F c t=4*t^3*(t^3+5*t^2-t-1) := by
  have h1 : (c*(2*t+1))^2=t^4 := by rw [h]; grind
  have h2 : (2*t+1)^2*F c t = (2*t+1)^2*t^4
    +(6*t^2-4*t)*(2*t+1)*(c*(2*t+1))+(4*t-3)*(c*(2*t+1))^2 := by unfold F; grind
  rw [h2,h1,h]; grind

-- R_c(t)<1/3 throughout the Chebyshev band.
theorem one_third_identity (c t : Rat) (h : c*(2*t+1)=t^2) :
    (2*t+1)^2*(3*t^4-2*t^3+2*c*t+c^2)=4*t^5*(3*t+1) := by
  have h1 : (c*(2*t+1))^2=t^4 := by rw [h]; grind
  have h2 : (2*t+1)^2*(3*t^4-2*t^3+2*c*t+c^2)
    = (2*t+1)^2*(3*t^4-2*t^3)+2*t*(2*t+1)*(c*(2*t+1))+(c*(2*t+1))^2 := by grind
  rw [h2,h1,h]; grind

theorem one_third_gate (c t : Rat) (hc : 0 < c) (ht : 0 < t) (h : t^2 ≤ c*(2*t+1)) :
    3*t^4-2*t^3+2*c*t+c^2 > 0 := by
  let k := 2*t+1
  have hk : 0 < k := by dsimp [k]; grind
  have hk2 := Rat.mul_pos hk hk
  have ht2 := Rat.mul_pos ht ht
  have ht3 := Rat.mul_pos ht2 ht
  have ht4 := Rat.mul_pos ht3 ht
  have ht5 := Rat.mul_pos ht4 ht
  have hpos := Rat.mul_pos ht5 (show 0 < 3*t+1 by grind)
  have hm1 := Rat.mul_nonneg (show 0 ≤ c*k-t^2 by dsimp [k]; grind)
    (show 0 ≤ c*k+t^2 by have hh := Rat.mul_pos hc hk; grind)
  have hm2 := Rat.mul_nonneg (show 0 ≤ c*k-t^2 by dsimp [k]; grind)
    (show 0 ≤ 2*t*k by have hh := Rat.mul_pos ht hk; grind)
  have hident : k^2*(3*t^4-2*t^3+2*c*t+c^2) =
      4*t^5*(3*t+1)+(c*k-t^2)*(c*k+t^2)+(c*k-t^2)*(2*t*k) := by dsimp [k]; grind
  by_cases hf : 0 < 3*t^4-2*t^3+2*c*t+c^2
  · exact hf
  · have hm := Rat.mul_nonneg (show 0 ≤ k^2 by grind) (show 0 ≤ -(3*t^4-2*t^3+2*c*t+c^2) by grind)
    grind

#print axioms spectral_identity
#print axioms threshold_identity
#print axioms spectral_equality
#print axioms equality_below_one
#print axioms derivative_identity
#print axioms lower_endpoint_identity
#print axioms lower_endpoint_negative
#print axioms half_ratio_identity
#print axioms half_ratio_negative
#print axioms ratio_below_half
#print axioms upper_endpoint_identity
#print axioms one_third_identity
#print axioms one_third_gate
end DelannoyTwoWeight34
