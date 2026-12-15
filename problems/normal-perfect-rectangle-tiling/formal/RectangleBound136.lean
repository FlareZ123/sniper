import Std
namespace RectangleBound136

theorem lower_reference (B C : Rat) (hC : C = 1 - 2*B)
    (hB : B*(1-B) = 1/6) (hpos : 0<C) :
    211/1000 < B ∧ B < 212/1000 := by
  have hh : C*C = 1/3 := by grind
  constructor
  · by_cases h : 211/1000 < B
    · exact h
    have hc : 578/1000 ≤ C := by grind
    have hp := Rat.mul_le_mul_of_nonneg_left hc (show 0≤C by grind)
    have hq := Rat.mul_le_mul_of_nonneg_right hc (show 0≤(578/1000 : Rat) by grind)
    have hh2 := Rat.le_trans hq hp
    rw [hh] at hh2
    grind
  · by_cases h : B < 212/1000
    · exact h
    have hc : C ≤ 576/1000 := by grind
    have hp := Rat.mul_le_mul_of_nonneg_left hc (show 0≤C by grind)
    have hq := Rat.mul_le_mul_of_nonneg_right hc (show 0≤(576/1000 : Rat) by grind)
    have hh2 := Rat.le_trans hp hq
    rw [hh] at hh2
    grind

theorem initial_lower (B z0 z1 b1 : Rat)
    (hB : 211/1000 < B) (hz0 : z0 < 1/3-B)
    (hz1 : 4*z1 ≤ z0) (hb1 : b1 = B-z1) :
    9/50 < b1 := by grind

theorem boundary_rational_gap :
    (1/(7/10-9/50) : Rat) > 1/(3/10)-1/(7/10) := by grind

theorem interior_rational_gap :
    (1/(4/5-3/10)+1/(4/5-11/50) : Rat) < 1/(1/5)-1/(4/5) := by grind

theorem second_upper (B z0 z1 z2 : Rat)
    (hB : 211/1000 < B ∧ B < 212/1000)
    (hz0 : z0 < 3/10-B) (hz1 : 4*z1 ≤ z0) (hz2 : 4*z2 ≤ z1) :
    B+z2 < 11/50 := by grind

/-- Product-form inverse monotonicity, valid without division assumptions. -/
theorem inverse_lt (a b ia ib : Rat) (hab : 0<a ∧ a<b)
    (ha : a*ia=1) (hb : b*ib=1) : ib < ia := by
  have hib : 0<ib := by
    by_cases h : 0<ib
    · exact h
    have hh := Rat.mul_le_mul_of_nonneg_left (show ib≤0 by grind) (show 0≤b by grind)
    grind
  have h := Rat.mul_lt_mul_of_pos_right hab.2 hib
  rw [hb] at h
  by_cases h2 : ib<ia
  · exact h2
  have h3 := Rat.mul_le_mul_of_nonneg_left (show ia≤ib by grind) (show 0≤a by grind)
  rw [ha] at h3
  grind

/-- Boundary comparison: a root of the decreasing stationarity function
cannot be at or above 3/10 if its neighbor exceeds 9/50. -/
theorem boundary_step (b0 b1 i0 j0 ic : Rat)
    (hb : 0<b0 ∧ b0<1 ∧ 0<1-b0-b1 ∧ 9/50<b1)
    (hi : b0*i0=1) (hj : (1-b0)*j0=1)
    (hc : (1-b0-b1)*ic=1) (he : i0-j0=ic) : b0<3/10 := by
  by_cases h : b0<3/10
  · exact h
  have hge : 3/10 ≤ b0 := by grind
  have hI : i0 ≤ 10/3 := by
    by_cases hh : b0=3/10
    · rw [hh] at hi
      grind
    · have hlt : 3/10<b0 := by grind
      have hh := inverse_lt (3/10) b0 (10/3) i0 (by grind) (by grind) hi
      grind
  have hJ : 10/7 ≤ j0 := by
    by_cases hh : b0=3/10
    · rw [hh] at hj
      grind
    · have hlt : 1-b0<7/10 := by grind
      have hh := inverse_lt (1-b0) (7/10) j0 (10/7) (by grind) hj (by grind)
      grind
  have hC : 25/13 < ic := inverse_lt (1-b0-b1) (13/25) ic (25/13) (by grind) hc (by grind)
  grind

/-- Interior comparison in the other direction, directly from the stationarity root. -/
theorem interior_step (b0 b1 b2 i1 j1 il ir : Rat)
    (hb : 0<b1 ∧ b1<1 ∧ 0<1-b0-b1 ∧ 0<1-b1-b2)
    (h0 : b0<3/10) (h2 : b2<11/50)
    (hi : b1*i1=1) (hj : (1-b1)*j1=1)
    (hl : (1-b0-b1)*il=1) (hr : (1-b1-b2)*ir=1)
    (he : i1-j1=il+ir) : 1/5<b1 := by
  by_cases h : 1/5<b1
  · exact h
  have hle : b1≤1/5 := by grind
  have hI : 5≤i1 := by
    by_cases hh : b1=1/5
    · rw [hh] at hi
      grind
    · have hlt : b1<1/5 := by grind
      have hh := inverse_lt b1 (1/5) i1 5 (by grind) hi (by grind)
      grind
  have hJ : j1≤5/4 := by
    by_cases hh : b1=1/5
    · rw [hh] at hj
      grind
    · have hlt : 4/5<1-b1 := by grind
      have hh := inverse_lt (4/5) (1-b1) (5/4) j1 (by grind) (by grind)
      grind
  have hL : il<2 := inverse_lt (1/2) (1-b0-b1) 2 il (by grind) (by grind) hl
  have hR : ir<50/29 := inverse_lt (29/50) (1-b1-b2) (50/29) ir (by grind) (by grind) hr
  grind

theorem all_widths (b a c : Rat)
    (hb : 1/5 < b ∧ b < 1/3) (ha : a=1-b)
    (hc : 1/3 < c ∧ c < 2/3) :
    (1/5 < a ∧ a < 4/5) ∧ (1/5 < b ∧ b < 4/5) ∧ (1/5 < c ∧ c < 4/5) := by grind

theorem scale_interval (m : Rat)
    (hm : 1/5 < m ∧ m < 1/3) :
    (1/2 < (5/2)*m ∧ (5/2)*(1-m) < 2) := by grind

theorem perimeter_bound (x y : Rat)
    (hx : 1/2 ≤ x ∧ x ≤ 2) (hy : x*y=1) :
    2*(x+y) ≤ 5 := by
  have h := Rat.mul_nonneg (show 0≤x-1/2 by grind) (show 0≤2-x by grind)
  have hypos : 0<y := by
    by_cases hh : 0<y
    · exact hh
    have hh2 : y≤0 := by grind
    have hn := Rat.mul_le_mul_of_nonneg_left hh2 (show 0≤x by grind)
    grind
  have k := Rat.mul_nonneg h (show 0≤y by grind)
  have hid : (x-1/2)*(2-x)*y = 5/2-x-y := by grind
  rw [hid] at k
  grind

#print axioms lower_reference
#print axioms initial_lower
#print axioms boundary_rational_gap
#print axioms interior_rational_gap
#print axioms second_upper
#print axioms inverse_lt
#print axioms boundary_step
#print axioms interior_step
#print axioms all_widths
#print axioms scale_interval
#print axioms perimeter_bound
end RectangleBound136
