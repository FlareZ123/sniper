import Std

namespace FourFlush98

-- All declarations below are rational arithmetic shadows of the real geometric proof.
-- No floating-point decisions or external axioms are used.

theorem denom_identity (u v : Rat) :
    (1+u^2)*(1+v^2) = (1+u*v)^2+(u-v)^2 := by grind

theorem chord_norm_identity (m k : Rat) :
    (1-m^2+k^2)^2+4*m^2*k^2 =
      ((1+m)^2+k^2)*((1-m)^2+k^2) := by grind

theorem chord_deficit_identity (m k : Rat) :
    ((1+m)^2+k^2)-((1-m)^2+k^2) = 4*m := by grind

theorem sharpen_asymmetry (m B k2 : Rat)
    (hm : 99/100 ≤ m) (hk : 0 ≤ k2) (h : 16*m^2*k2 ≤ B^2+k2) :
    9*k2 ≤ B^2 := by
  have h0 : 0 ≤ m - 99/100 := by grind
  have h1 : 0 ≤ m + 99/100 := by grind
  have h2 := Rat.mul_nonneg h0 h1
  have h3 : 9 ≤ 16*m^2-1 := by grind
  have h4 := Rat.mul_le_mul_of_nonneg_right h3 hk
  grind

theorem short_chord_bound (m B k2 D a2 : Rat)
    (hm : 99/100 ≤ m) (_hB : 0 ≤ B) (hk : 0 ≤ k2)
    (hD : (1+m)^2 ≤ D) (hDpos : 0 < D)
    (hkB : 9*k2 ≤ B^2) (ha : a2*D = B^2*(B^2+k2)) :
    a2 ≤ B^4 := by
  have h1 : 0 ≤ (1+m)-199/100 := by grind
  have h2 : 0 ≤ (1+m)+199/100 := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 : 10/9 ≤ D := by grind
  have h5 : B^2+k2 ≤ (10/9)*B^2 := by grind
  have h6 : 0 ≤ B^2 := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_left h5 h6
  have h8a := Rat.mul_nonneg h6 h6
  have h8 : 0 ≤ B^4 := by grind
  have h9 := Rat.mul_le_mul_of_nonneg_right h4 h8
  by_cases hn : a2 ≤ B^4
  · exact hn
  · have hn' : B^4 < a2 := by grind
    have h10 := Rat.mul_lt_mul_of_pos_right hn' hDpos
    grind

theorem long_deficit_bounds (m b r D : Rat)
    (hm : 0 ≤ m) (hm1 : m ≤ 1) (hD : 1 ≤ D)
    (hr : 0 ≤ r) (hr1 : r ≤ 1)
    (hroot : D*r^2 = D-4*m) (hb : b=(1-m)*r) :
    m ≤ 1-b ∧ 1-b ≤ 5*m := by
  have h0 : 0 ≤ 1-m := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hr1 h0
  have h2 : 0 ≤ 1-r := by grind
  have h3 := Rat.mul_nonneg hr h2
  have h4 : 1-r ≤ 1-r^2 := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_right hD h2
  have h6 : 0 ≤ D := by grind
  have h7 := Rat.mul_le_mul_of_nonneg_left h4 h6
  have h8 : 1-r ≤ 4*m := by grind
  have h9 := Rat.mul_nonneg hm h2
  grind

theorem small_angle_bound (B m u p : Rat)
    (hB : 0 < B) (hBmax : B ≤ 1/100)
    (hm : 19/100*B ≤ m) (hu : 0 < u)
    (hD : 1+u^2 ≤ 4) (hp : 0 ≤ p) (hpmax : p ≤ B^2)
    (hstat : p*(1+u^2)=2*m*u) : u ≤ 3*B := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt hu)
  have h2 := Rat.mul_le_mul_of_nonneg_left hD hp
  have h3 : 0 ≤ B := Rat.le_of_lt hB
  have h4 : 0 ≤ B^2 := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_right hpmax (by grind : (0:Rat) ≤ 4)
  have h6 : 38/100*B*u ≤ 4*B^2 := by grind
  by_cases hn : u ≤ 11*B
  · have h7 : u ≤ 11/100 := by grind
    have h8 := Rat.mul_le_mul_of_nonneg_right h7 (Rat.le_of_lt hu)
    have h9 := Rat.mul_le_mul_of_nonneg_left h7 (by grind : (0:Rat) ≤ 11/100)
    have h10 : 1+u^2 ≤ 21/20 := by grind
    have h11 := Rat.mul_le_mul_of_nonneg_left h10 hp
    have h12 := Rat.mul_le_mul_of_nonneg_right hpmax (by grind : (0:Rat) ≤ 21/20)
    have h13 : 38/100*B*u ≤ 21/20*B^2 := by grind
    by_cases hc : u ≤ 3*B
    · exact hc
    · have hc' : 3*B < u := by grind
      have h14 := Rat.mul_lt_mul_of_pos_left hc' hB
      grind
  · have hn' : 11*B < u := by grind
    have h14 := Rat.mul_lt_mul_of_pos_left hn' hB
    grind

theorem no_small_opposite_pair_scalar (B m u v p q : Rat)
    (hB : 0 < B) (hBmax : B ≤ 1/100)
    (hm : 19/100*B ≤ m) (hu : 0 < u) (hv : 0 < v)
    (hDu : 1+u^2 ≤ 4) (hDv : 1+v^2 ≤ 4)
    (hp : 0 ≤ p) (hq : 0 ≤ q) (hpmax : p ≤ B^2) (hqmax : q ≤ B^2)
    (hstatp : p*(1+u^2)=2*m*u) (hstatq : q*(1+v^2)=2*m*v)
    (hmuv : m=u*v) : False := by
  have hu' := small_angle_bound B m u p hB hBmax hm hu hDu hp hpmax hstatp
  have hv' := small_angle_bound B m v q hB hBmax hm hv hDv hq hqmax hstatq
  have h1 := Rat.mul_le_mul_of_nonneg_right hu' (Rat.le_of_lt hv)
  have h2 := Rat.mul_le_mul_of_nonneg_left hv' (by grind : (0:Rat) ≤ 3*B)
  have h3 := Rat.mul_le_mul_of_nonneg_left hBmax (Rat.le_of_lt hB)
  grind

#print axioms denom_identity
#print axioms chord_norm_identity
#print axioms chord_deficit_identity
#print axioms sharpen_asymmetry
#print axioms short_chord_bound
#print axioms long_deficit_bounds
#print axioms small_angle_bound
#print axioms no_small_opposite_pair_scalar
end FourFlush98
