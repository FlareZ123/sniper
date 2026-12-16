import Std
namespace ParabolicCross10

-- Exact interval diagnostics from the integer enclosure, D=2048, Q=2^23.
theorem edge_interval_signs :
    (3:Rat)<6381/2048 ∧ (6381:Rat)/2048<6431/2048 ∧ (6431:Rat)/2048<27/8 ∧
    (-42501:Rat)/8388608<0 ∧ 0<(102255:Rat)/8388608 ∧
    (-352674:Rat)/8388608<0 ∧ 0<(12896:Rat)/8388608 := by decide +kernel

theorem lower_ratio_test :
    (340:Rat)*(14063/8388608) - 4860580/8388608 < 0 := by decide +kernel

theorem upper_ratio_test :
    0 < (380:Rat)*(12896/8388608) - 4866470/8388608 := by decide +kernel

-- At the cutoff F=H/S=0, so g=-H'/S and
-- g'=-H''/S+2 H'S'/S^2. The scale derivative has this numerator.
theorem edge_scale_derivative (x hp hpp S Sp g gp : Rat)
    (_hS : 0 < S) (hg : g*S = -hp)
    (hgp : gp*S*S = -hpp*S+2*hp*Sp) :
    (g+x*gp)*S*S = (2*x*Sp-S)*hp - x*S*hpp := by grind

-- Limiting terminal MLR numerator: -q^2 times derivative of x q'/q.
theorem elasticity_numerator (x q qp qpp Eprime : Rat)
    (he : Eprime*q*q = q*qp+x*(q*qpp-qp*qp)) :
    -q*qp-x*(q*qpp-qp*qp) = -Eprime*q*q := by grind

-- For J(kx)=J(x), J'(x)=u>0, J'(kx)=v<0, k>0,
-- the denominator k*v-u is negative and dx/dk<0.
theorem crossing_first_slope (k x u v : Rat)
    (hk : 0<k) (hx : 0<x) (hu : 0<u) (hv : v<0) :
    -x*v/(k*v-u)<0 := by
  have hkv : k*v<0 := by
    have := Rat.mul_pos hk (show 0 < -v by grind)
    grind
  have hd : 0 < u-k*v := by grind
  have hn : 0 < -x*v := by
    have := Rat.mul_pos hx (show 0 < -v by grind)
    grind
  have hneg : k*v-u < 0 := by grind
  have hm := Rat.div_mul_cancel (a := -x*v) (Rat.ne_of_lt hneg)
  by_cases h : -x*v/(k*v-u)<0
  · exact h
  · have hq : 0 <= -x*v/(k*v-u) := by grind
    have hm2 := Rat.mul_nonneg hq (show 0 <= -(k*v-u) by grind)
    grind

-- y=kx has derivative x*u/(u-k*v)>0.
theorem crossing_second_slope (k x u v : Rat)
    (hk : 0<k) (hx : 0<x) (hu : 0<u) (hv : v<0) :
    0<x*u/(u-k*v) := by
  have hkv : k*v<0 := by
    have := Rat.mul_pos hk (show 0 < -v by grind)
    grind
  have hd : 0 < u-k*v := by grind
  apply (Rat.lt_div_iff hd).2
  have := Rat.mul_pos hx hu
  grind

theorem paired_slope_identity (k x u v dx : Rat)
    (h : dx*(u-k*v)=x*v) : (x+k*dx)*(u-k*v)=x*u := by grind

#print axioms edge_interval_signs
#print axioms lower_ratio_test
#print axioms upper_ratio_test
#print axioms edge_scale_derivative
#print axioms elasticity_numerator
#print axioms crossing_first_slope
#print axioms crossing_second_slope
#print axioms paired_slope_identity
end ParabolicCross10
