import Lean
namespace OgleAxial

theorem mul_nonpos (a b : Rat) (ha : a ≤ 0) (hb : 0 ≤ b) : a*b ≤ 0 := by
  have h := Rat.mul_nonneg (show 0 ≤ -a by grind) hb
  have hh : (-a)*b = -(a*b) := by grind
  grind

theorem mul_nonneg_neg (a b : Rat) (ha : a ≤ 0) (hb : b ≤ 0) : 0 ≤ a*b := by
  have h := Rat.mul_nonneg (show 0 ≤ -a by grind) (show 0 ≤ -b by grind)
  have hh : (-a)*(-b) = a*b := by grind
  grind

def integrand (z m l t : Rat) : Rat := (z-m)*(z*t*t-l*t)

theorem diff_factor (z m l t s : Rat) :
    integrand z m l t - integrand z m l s =
      (z-m)*(t-s)*(z*(t+s)-l) := by
  unfold integrand
  grind

theorem low_negative (z m l a t : Rat) (hz : z ≤ 0) (hm : 0 ≤ m)
    (hl : 0 ≤ l) (ha : 0 ≤ a) (hat : a ≤ t) :
    integrand z m l a ≤ integrand z m l t := by
  have h1 : z-m ≤ 0 := by grind
  have h2 : 0 ≤ t-a := by grind
  have h3 : 0 ≤ t+a := by grind
  have h4 : z*(t+a) ≤ 0 := mul_nonpos z (t+a) hz h3
  have h5 : z*(t+a)-l ≤ 0 := by grind
  have h6 : (z-m)*(t-a) ≤ 0 := mul_nonpos (z-m) (t-a) h1 h2
  have h7 : 0 ≤ (z-m)*(t-a)*(z*(t+a)-l) := mul_nonneg_neg ((z-m)*(t-a)) (z*(t+a)-l) h6 h5
  have h8 := diff_factor z m l t a
  grind

theorem low_positive (z m l a t : Rat) (hz : 0 ≤ z) (hzm : z ≤ m)
    (hat : a ≤ t) (ht : t ≤ 1) (hl : z*(1+a) ≤ l) :
    integrand z m l a ≤ integrand z m l t := by
  have h1 : z-m ≤ 0 := by grind
  have h2 : 0 ≤ t-a := by grind
  have h3 : t+a ≤ 1+a := by grind
  have h4 : z*(t+a) ≤ z*(1+a) := Rat.mul_le_mul_of_nonneg_left h3 hz
  have h5 : z*(t+a)-l ≤ 0 := by grind
  have h6 : (z-m)*(t-a) ≤ 0 := mul_nonpos (z-m) (t-a) h1 h2
  have h7 : 0 ≤ (z-m)*(t-a)*(z*(t+a)-l) := mul_nonneg_neg ((z-m)*(t-a)) (z*(t+a)-l) h6 h5
  have h8 := diff_factor z m l t a
  grind

theorem high_positive (z m l a t : Rat) (hz : 0 ≤ z) (hzm : z ≤ m)
    (hat : a ≤ t) (ht : t ≤ 1) (hl : l ≤ z*(1+a)) :
    integrand z m l 1 ≤ integrand z m l t := by
  have h1 : z-m ≤ 0 := by grind
  have h2 : t-1 ≤ 0 := by grind
  have h3 : 1+a ≤ t+1 := by grind
  have h4 : z*(1+a) ≤ z*(t+1) := Rat.mul_le_mul_of_nonneg_left h3 hz
  have h5 : 0 ≤ z*(t+1)-l := by grind
  have h6 : 0 ≤ (z-m)*(t-1) := mul_nonneg_neg (z-m) (t-1) h1 h2
  have h7 : 0 ≤ (z-m)*(t-1)*(z*(t+1)-l) := Rat.mul_nonneg h6 h5
  have h8 := diff_factor z m l t 1
  grind

theorem tail_min (z m l t s : Rat) (hzm : m ≤ z) (h2 : 0 ≤ z) (hs : 2*z*s = l) :
    integrand z m l s ≤ integrand z m l t := by
  have h1 : 0 ≤ z-m := by grind
  have h3 : 0 ≤ (t-s)*(t-s) := by
    rcases Rat.nonneg_total (t-s) with h | h
    · exact Rat.mul_nonneg h h
    · exact mul_nonneg_neg (t-s) (t-s) (by grind) (by grind)
  have h4 : 0 ≤ z*((t-s)*(t-s)) := Rat.mul_nonneg h2 h3
  have h5 : 0 ≤ (z-m)*(z*((t-s)*(t-s))) := Rat.mul_nonneg h1 h4
  have h6 : integrand z m l t - integrand z m l s = (z-m)*(z*((t-s)*(t-s))) := by
    unfold integrand
    rw [← hs]
    grind
  rw [← h6] at h5
  grind

theorem low_strict (z m l a t : Rat) (hzm : z < m) (h : a < t)
    (hl : z*(t+a) < l) : integrand z m l a < integrand z m l t := by
  have h1 : 0 < m-z := by grind
  have h2 : 0 < t-a := by grind
  have h3 : 0 < l-z*(t+a) := by grind
  have hp := Rat.mul_pos (Rat.mul_pos h1 h2) h3
  have he : integrand z m l t - integrand z m l a =
      (m-z)*(t-a)*(l-z*(t+a)) := by
    unfold integrand
    grind
  rw [← he] at hp
  grind

theorem high_strict (z m l t : Rat) (hzm : z < m) (ht : t < 1)
    (hl : l < z*(t+1)) : integrand z m l 1 < integrand z m l t := by
  have h1 : 0 < m-z := by grind
  have h2 : 0 < 1-t := by grind
  have h3 : 0 < z*(t+1)-l := by grind
  have hp := Rat.mul_pos (Rat.mul_pos h1 h2) h3
  have he : integrand z m l t - integrand z m l 1 =
      (m-z)*(1-t)*(z*(t+1)-l) := by
    unfold integrand
    grind
  rw [← he] at hp
  grind

theorem determinant_variation_identity (a b c d da db dc dd e : Rat) :
    (a+e*da)*(d+e*dd) - (b+e*db)*(c+e*dc) - (a*d-b*c) =
      e*(d*da+a*dd-c*db-b*dc)+e*e*(da*dd-db*dc) := by grind

theorem zero_stationary_variation (a m l z t : Rat) :
    (m*l*a) + a*(2*z*z*t) - (l*a)*z - (m*a)*(2*z*t) =
      a*(z-m)*(2*z*t-l) := by grind

#print axioms low_negative
#print axioms low_positive
#print axioms high_positive
#print axioms tail_min
#print axioms low_strict
#print axioms high_strict
#print axioms determinant_variation_identity
#print axioms zero_stationary_variation
end OgleAxial
