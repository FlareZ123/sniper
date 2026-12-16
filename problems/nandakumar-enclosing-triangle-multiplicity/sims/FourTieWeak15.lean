import Std
set_option warningAsError true
set_option maxHeartbeats 1500000

namespace FourTieWeak15

-- The chord skew is smaller than the larger acute base angle.
-- tan(delta)=2*m*(v-u)/(1-m^2+(v-u)^2), tan(beta)=2*v/(1-v^2).
theorem skew_tangent_bound (u v m A : Rat)
    (hu : 0 < u) (huv : u < v) (hv1 : v < 1)
    (hm : m = u*v) (hA : A = 1-m^2+(v-u)^2) :
    m*(v-u)*(1-v^2) < v*A := by
  have hv : 0 < v := by grind
  have hu1 : u < 1 := by grind
  have hmpos : 0 < m := by rw [hm]; exact Rat.mul_pos hu hv
  have hmv : m < v := by
    rw [hm]
    have h := Rat.mul_lt_mul_of_pos_right hu1 hv
    grind
  have hm1 : m < 1 := by grind
  have hvsq : v^2 < 1 := by
    have h := Rat.mul_lt_mul_of_pos_right hv1 hv
    grind
  have hmsq : m^2 < v^2 := by
    have h1 := Rat.mul_lt_mul_of_pos_right hmv hmpos
    have h2 := Rat.mul_lt_mul_of_pos_left hmv hv
    grind
  have hk : 0 < v-u := by grind
  have h1 := Rat.mul_lt_mul_of_pos_right hm1 hk
  have h2 : m*(v-u) < v := by grind
  have hp : 0 < 1-v^2 := by grind
  have hs : 0 <= (v-u)^2 := Rat.pow_nonneg (by grind)
  have hA' : 1-v^2 < A := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h2 hp
  have h4 := Rat.mul_lt_mul_of_pos_left hA' hv
  grind

-- Weak endpoint containment still gives strict logarithmic slope bound:
-- u<v makes the inequality strict even if beta is the polygon corner angle.
theorem weak_angle_slope (u v q B T : Rat)
    (hu : 0 < u) (huv : u < v) (hB : 0 < B)
    (hBdef : B=1-u*v) (hT : B*T=u+v)
    (hcos : q*(1+v^2) <= 1-v^2) : q*(v*T)<1-q := by
  have hv : 0 < v := by grind
  have hvu := Rat.mul_lt_mul_of_pos_right huv hv
  have heq : B*(1-q)-B*(q*(v*T)) = (1-v^2-q*(1+v^2))+(v*v-u*v) := by grind
  have hd : 0 < B*(1-q)-B*(q*(v*T)) := by grind
  have hh : B*(q*(v*T)) < B*(1-q) := by grind
  exact Rat.lt_of_mul_lt_mul_left hh (by grind)

-- Crossed half-angle estimate, not the old q_i<1/2 bound.
-- K0=(K+h)/(1-K*h),  h< K1 and K<K1 imply K*K0<2*K1^2/(1-K1^2).
-- For q1=(1-K1^2)/(1+K1^2), this is exactly q1*(1+K*K0)<1.
theorem crossed_cotangent (K K0 K1 h q1 : Rat)
    (hK : 0 < K) (hKK : K < K1) (hK1 : K1 < 1)
    (h0 : 0 < K0) (hh : 0 < h) (hhK : h < K1)
    (hadd : K0*(1-K*h)=K+h)
    (hq : q1*(1+K1^2)=1-K1^2) :
    q1*(1+K*K0)<1 := by
  have hK1pos : 0 < K1 := by grind
  have hKs : 0 < 1-K1^2 := by
    have hmul := Rat.mul_lt_mul_of_pos_right hK1 hK1pos
    grind
  have h1 := Rat.mul_lt_mul_of_pos_right hKK hh
  have h2 := Rat.mul_lt_mul_of_pos_left hhK hK1pos
  have h3 : 1-K1^2 < 1-K*h := by grind
  have h4 := Rat.mul_lt_mul_of_pos_left h3 h0
  have h5 : K0*(1-K1^2)<2*K1 := by grind
  have h6 := Rat.mul_lt_mul_of_pos_left h5 hK
  have h7 := Rat.mul_lt_mul_of_pos_right hKK (show 0 < 2*K1 by grind)
  have h8 : (1-K1^2)*(K*K0)<2*K1^2 := by grind
  have hident : (1+K1^2)*(1-q1*(1+K*K0))=2*K1^2-(1-K1^2)*(K*K0) := by grind
  have h9 : 0 < (1+K1^2)*(1-q1*(1+K*K0)) := by grind
  have hsq : 0 <= K1^2 := Rat.pow_nonneg (by grind)
  have hpos : 0 < 1+K1^2 := by grind
  have hh' : (1+K1^2)*0 < (1+K1^2)*(1-q1*(1+K*K0)) := by grind
  have hh'' := Rat.lt_of_mul_lt_mul_left hh' (by grind)
  grind

-- Multiplying the crossed bound by the exact cotangent increment
-- and a reciprocal yields K0-K < h/q1.
theorem crossed_increment (K K0 h q I : Rat)
    (hh : 0 < h) (hI : 0 < I) (hqi : q*I=1)
    (hadd : K0-K=h*(1+K*K0)) (hb : q*(1+K*K0)<1) :
    K0-K<h*I := by
  have h1 := Rat.mul_lt_mul_of_pos_right hb hI
  have h2 : 1+K*K0<I := by grind
  have h3 := Rat.mul_lt_mul_of_pos_left h2 hh
  grind

-- Stationary chord algebra: w/Delta and the denominator of its tangent.
theorem chord_denominator (u v m D : Rat)
    (hm : m=u*v) (hD : D=(1+u^2)*(1+v^2)) :
    D-2*m*(1+m)=1-m^2+(v-u)^2 := by grind

-- If -x J_+' = 2m/(u+v)-J_+ and J_+=2mv/(1+v^2),
-- multiplication by (u+v)*(1+v^2) gives 2mB exactly.
theorem upper_derivative_clear (u v m B : Rat)
    (hm : m=u*v) (hB : B=1-m) :
    2*m*(1+v^2)-2*m*v*(u+v)=2*m*B := by grind

-- The weak boundary B^3=x^2 is exactly D=4 via the chord identity.
theorem stable_boundary (B m D x2 : Rat)
    (hB : B=1-m) (hx : x2*D=B^2*(D-4*m)) :
    (B^3-x2)*D=B^2*m*(4-D) := by grind

-- Coupled reciprocal contradiction using crossed increments (no moderate-angle estimate).
theorem crossed_ratio_contradiction (R S q r K K0 K1 h0 h1 I0 I1 : Rat)
    (hR : 0 < R) (hS : 0 < S) (hprod : R*S=1)
    (hr : 0 < r) (hK : q+r*K=1)
    (hinc0 : K0-K<h0*I1) (hinc1 : K1-K<h1*I0)
    (hboundR : R<q+r*K1-r*h0*I1)
    (hboundS : S<q+r*K0-r*h1*I0) : False := by
  have hmul0 := Rat.mul_lt_mul_of_pos_left hinc0 hr
  have hmul1 := Rat.mul_lt_mul_of_pos_left hinc1 hr
  have hsum : R+S<2 := by grind
  have hpos : 0 < R+S+2 := by grind
  have hprod' := Rat.mul_pos (show 0 < 2-(R+S) by grind) hpos
  have hsq : 0 <= (R-S)^2 := by
    by_cases h : 0 <= R-S
    · exact Rat.pow_nonneg h
    · have h' : 0 <= S-R := by grind
      have hs : 0 <= (S-R)^2 := Rat.pow_nonneg h'
      grind
  grind

#print axioms skew_tangent_bound
#print axioms weak_angle_slope
#print axioms crossed_cotangent
#print axioms crossed_increment
#print axioms chord_denominator
#print axioms upper_derivative_clear
#print axioms stable_boundary
#print axioms crossed_ratio_contradiction
end FourTieWeak15
