import Std
set_option warningAsError true
set_option maxHeartbeats 1000000

namespace PerimeterFan94

-- The twice differentiated constant-cost equation, with k=-C_KK
-- and z=D^2/4. The real analytic derivation is in the manuscript.
theorem curvature_positive (cH cE D k z h2 : Rat)
    (hH : 0<cH) (hE : 0<cE) (hD : 0<D)
    (hk : 0<=k) (hz : 0<=z)
    (heq : cH*h2=cE*D+k*z) : 0<h2 := by
  have hp := Rat.mul_pos hE hD
  have hn := Rat.mul_nonneg hk hz
  have hh : 0<cH*h2 := by grind
  have hlt : cH*0<cH*h2 := by grind
  exact Rat.lt_of_mul_lt_mul_left hlt (by grind)

theorem support_radius_positive (cH cE D k z H h2 : Rat)
    (hH : 0<cH) (hE : 0<cE) (hD : 0<D)
    (hk : 0<=k) (hz : 0<=z) (hh : 0<H)
    (heq : cH*h2=cE*D+k*z) : 0<H+h2 := by
  have hp := curvature_positive cH cE D k z h2 hH hE hD hk hz heq
  grind

-- Common perimeter and the same ordered stationary base angles determine
-- both heights, and hence the height skew uniquely.
theorem stationary_heights_unique (L u v p q pp qq : Rat)
    (hu : 0<u) (hv : 0<v)
    (hp : p*(1+u^2)=L*v*u^2) (hq : q*(1+v^2)=L*u*v^2)
    (hpp : pp*(1+u^2)=L*v*u^2) (hqq : qq*(1+v^2)=L*u*v^2) :
    p=pp ∧ q=qq := by
  have huu := Rat.mul_pos hu hu
  have hvv := Rat.mul_pos hv hv
  have hpu : 1+u^2≠0 := by grind
  have hpv : 1+v^2≠0 := by grind
  have h1 : (p-pp)*(1+u^2)=0 := by grind
  have h2 : (q-qq)*(1+v^2)=0 := by grind
  grind

theorem stationary_skew_swap (L u v p q pp qq K KK : Rat)
    (hu : 0<u) (hv : 0<v)
    (hp : p*(1+u^2)=L*v*u^2) (hq : q*(1+v^2)=L*u*v^2)
    (hpp : pp*(1+v^2)=L*u*v^2) (hqq : qq*(1+u^2)=L*v*u^2)
    (hk : 2*K=q-p) (hkk : 2*KK=qq-pp) : K=-KK := by
  have h := stationary_heights_unique L u v p q qq pp hu hv hp hq hqq hpp
  grind

#print axioms curvature_positive
#print axioms support_radius_positive
#print axioms stationary_heights_unique
#print axioms stationary_skew_swap
end PerimeterFan94
