import Std
set_option warningAsError true
set_option maxHeartbeats 2000000

namespace FourTieSecant22

-- E(U,x)-E(V,x) after multiplying by U^2 V^2. The stationary cubic
-- is A*U=U^3+2z, where A=x^2+2x*cos(delta), z=x^2.
theorem stationary_gap (U V A z : Rat)
    (hc : A*U=U^3+2*z) :
    (V-U)*U^2*V^2 - A*(U*V^2-U^2*V)+z*(V^2-U^2) =
      (U-V)^2*(U^2*V-z) := by grind

-- Both bases are on the strict stable side. No fractional powers are needed.
theorem positive_gap_factor (U V z : Rat)
    (hU : 0<U) (hV : 0<V) (hUz : z<U^3) (hVz : z<V^3) : z<U^2*V := by
  by_cases h : U<=V
  · have hU2 : 0<=U^2 := Rat.pow_nonneg (by grind : 0<=U)
    have hh := Rat.mul_le_mul_of_nonneg_left h hU2
    grind
  · have hh : V<U := by grind
    have hvv := Rat.mul_lt_mul_of_pos_right hh hV
    have huv := Rat.mul_lt_mul_of_pos_left hh hU
    have hsq : V*V<U*U := by grind
    have hlast := Rat.mul_lt_mul_of_pos_right hsq hV
    grind

private theorem sq_nonneg (x : Rat) : 0<=x*x := by
  by_cases h : 0<=x
  · exact Rat.mul_nonneg h h
  · have hh : 0<=-x := by grind
    have hmul := Rat.mul_nonneg hh hh
    grind

-- A stationary gap with positive cleared denominator yields the upper envelope.
theorem envelope_order (U V z F G : Rat)
    (hU : 0<U) (hV : 0<V) (hUz : z<U^3) (hVz : z<V^3)
    (he : U^2*V^2*(F-G)=(U-V)^2*(U^2*V-z)) : G<=F := by
  have hz := positive_gap_factor U V z hU hV hUz hVz
  have hp : 0<=U^2*V-z := by grind
  have hs : 0<=(U-V)^2 := by have := sq_nonneg (U-V); grind
  have hnon := Rat.mul_nonneg hs hp
  have hUV := Rat.mul_pos hU hV
  have hprod : 0<U^2*V^2 := by
    have := Rat.mul_pos hUV hUV
    grind
  by_cases h : G<=F
  · exact h
  · have hneg : F-G<0 := by grind
    have hh := Rat.mul_lt_mul_of_pos_left hneg hprod
    grind

-- Weighted two-coordinate Lagrange identity. This is the norm secant,
-- not a calculus statement or a finite numerical check.
theorem weighted_gram (m a b c d : Rat) :
    (m*a^2+b^2)*(m*c^2+d^2)-(m*a*c+b*d)^2 = m*(a*d-b*c)^2 := by grind

-- Strict Gram determinant plus envelope order gives strict Cauchy bound.
theorem strict_dot_bound (m a b c d H J : Rat)
    (hm : 0<m) (hH : 0<H) (hJ : 0<J)
    (hnd : a*d-b*c ≠ 0)
    (hHa : m*a^2+b^2<=H^2) (hJb : m*c^2+d^2=J^2) :
    m*a*c+b*d < H*J := by
  have hdetpos : 0<(a*d-b*c)^2 := by
    by_cases h : 0<a*d-b*c
    · have hp := Rat.mul_pos h h
      grind
    · have h' : 0< -(a*d-b*c) := by grind
      have hp := Rat.mul_pos h' h'
      grind
  have hgram := weighted_gram m a b c d
  have hpos := Rat.mul_pos hm hdetpos
  have hJ2 : 0<=J^2 := by have := sq_nonneg J; grind
  have hcmp := Rat.mul_le_mul_of_nonneg_right hHa hJ2
  have hgramlt : (m*a*c+b*d)^2 < (m*a^2+b^2)*(m*c^2+d^2) := by grind
  rw [hJb] at hgramlt
  have hdot2a : (m*a*c+b*d)^2 < H^2*J^2 := by grind
  have hid : H^2*J^2=(H*J)^2 := by grind
  rw [hid] at hdot2a
  have hHJ := Rat.mul_pos hH hJ
  by_cases hn : m*a*c+b*d < H*J
  · exact hn
  · have hle : H*J<=m*a*c+b*d := by grind
    have hp : 0<=m*a*c+b*d := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hle hp
    have h2 := Rat.mul_le_mul_of_nonneg_left hle (by grind : 0<=H*J)
    have h3 : H*J*(H*J) <= (m*a*c+b*d)*(m*a*c+b*d) := by grind
    have h4 : (H*J)^2<=(m*a*c+b*d)^2 := by grind
    grind

-- Let M=m(1-C/B), H=mean height at the larger chord, J=upper height,
-- F=vT. The contact geometry gives M*F=J*H*(F+1).
theorem endpoint_contact_identity (u v B T : Rat)
    (hB : B=1-u*v) (hT : B*T=u+v) :
    v*(u+v)+B=1+v^2 ∧
    B*(1+v*T)=1+v^2 := by grind

-- The chord coordinates at the same fixed V are affine in x.
theorem affine_dot (a b m C K p q z w H M dot : Rat)
    (hp : p=1-a*C) (hq : q=1-b*C) (hz : z=a*K) (hw : w=b*K)
    (hH : H=m*q^2+w^2) (hM : M=m*q)
    (hdot : dot=m*p*q+z*w) :
    b*dot=a*H+(b-a)*M ∧ p*w-q*z=(b-a)*K := by grind

-- The exact identity is proved with cleared positive denominators.
theorem endpoint_product (u v B T m D H J M F : Rat)
    (hB : B=1-m) (hm : m=u*v) (hT : B*T=u+v) (hF : F=v*T)
    (hD : 0<D) (hHD : H*D=m*(u+v)*(1+m))
    (hJD : J*(1+v^2)=2*m*v) (hMD : M*D=2*m^2*(1+m)) :
    M*F=J*H*(F+1) := by
  have hBv : B*(1+F)=1+v^2 := by grind
  have hBT : B*F=v*(u+v) := by grind
  have hleft : D*(1+v^2)*(M*F) = (M*D)*(B*F)*(1+F) := by grind
  have hright : D*(1+v^2)*(J*H*(F+1)) = (J*(1+v^2))*(H*D)*(1+F) := by grind
  rw [hMD,hBT] at hleft
  rw [hJD,hHD] at hright
  have hc : D*(1+v^2)*(M*F-J*H*(F+1))=0 := by grind
  have hv : 0<1+v^2 := by have := sq_nonneg v; grind
  have hpos := Rat.mul_pos hD hv
  by_cases h : M*F=J*H*(F+1)
  · exact h
  · by_cases hlt : M*F<J*H*(F+1)
    · have hneg : M*F-J*H*(F+1)<0 := by grind
      have := Rat.mul_lt_mul_of_pos_left hneg hpos
      grind
    · have hpos' : 0<M*F-J*H*(F+1) := by grind
      have := Rat.mul_pos hpos hpos'
      grind

-- The strict finite secant uses only the weighted-dot lower bound,
-- affine interpolation, and the endpoint contact identity above.
theorem finite_upper_secant (a b H Ha J Ja s F M dot : Rat)
    (ha : 0<a) (hab : a<b) (hH : 0<H) (hF : 0<F)
    (_hJ : 0<J)
    (hJa : 2*Ja=2*Ha+a*s) (hJb : 2*J=2*H+b*s)
    (hdot : b*dot=a*H^2+(b-a)*M)
    (hcs : dot<Ha*H)
    (hM : M*F=J*H*(F+1)) :
    (b-a)*J < b*F*(Ja-J) := by
  have hb : 0<b := by grind
  have hc := Rat.mul_lt_mul_of_pos_left hcs hb
  have hmul := Rat.mul_lt_mul_of_pos_left hc hF
  have hid : b*F*Ha*H-b*F*dot = H*(b*F*(Ja-J)-(b-a)*J) := by grind
  have hpos : 0<H*(b*F*(Ja-J)-(b-a)*J) := by grind
  have hh : H*((b-a)*J)<H*(b*F*(Ja-J)) := by grind
  exact Rat.lt_of_mul_lt_mul_left hh (by grind)

-- Strictly positive secant enforces decreasing upper-contact height.
theorem upper_decreases (a b J Ja F : Rat)
    (hab : a<b) (hb : 0<b) (hJ : 0<J) (hF : 0<F)
    (hs : (b-a)*J < b*F*(Ja-J)) : J<Ja := by
  have hp : 0<b-a := by grind
  have h1 := Rat.mul_pos hp hJ
  have h2 := Rat.mul_pos hb hF
  by_cases h : J<Ja
  · exact h
  · have h3 : Ja-J<=0 := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left h3 (by grind : 0<=b*F)
    grind

#print axioms stationary_gap
#print axioms positive_gap_factor
#print axioms envelope_order
#print axioms weighted_gram
#print axioms strict_dot_bound
#print axioms endpoint_contact_identity
#print axioms affine_dot
#print axioms endpoint_product
#print axioms finite_upper_secant
#print axioms upper_decreases
end FourTieSecant22
