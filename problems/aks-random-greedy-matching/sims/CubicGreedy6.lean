import Std

/-! Exact rational arithmetic for the critical triple Lyapunov inequality.
The real-variable, weighted deletion and stopping arguments are prose. -/
namespace CubicGreedy6
set_option maxHeartbeats 3000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem cubic_tail (a t : Rat) (ha : 0 <= a) (ht : 0 <= t) :
    3*t^2*a-2*t^3 <= a^3 := by
  have h := Rat.mul_nonneg (sq_nonneg (a-t)) (show 0 <= a+2*t by grind)
  grind

theorem inner_margin (s q r t : Rat) (ht : 0 < t)
    (hq : q^2 <= 2*t*r) : r/12 <= 2*t*s^2-s*q+r/3 := by
  have h := sq_nonneg (4*t*s-q)
  have h8 : 0 < 8*t := by grind
  by_cases hn : r/12 <= 2*t*s^2-s*q+r/3
  · exact hn
  · have hh : 0 < (8*t)*(r/12-(2*t*s^2-s*q+r/3)) :=
      Rat.mul_pos h8 (by grind)
    grind

theorem inner_budget (t : Rat) (ht : 0 <= t) (hT : t <= 1/16) :
    12*t^2+12*t <= 1 := by
  have h := Rat.mul_nonneg ht (show 0 <= 1/16-t by grind)
  grind

theorem misaligned_large_split (p m c t : Rat)
    (hp : m <= p) (hm : t <= m) (hc : 1 <= c) (hC : c <= 2) :
    t/3 <= (2-c)*p+(c-1)*m-2*t/3 := by
  have h := Rat.mul_nonneg (show 0 <= 2-c by grind) (show 0 <= p-m by grind)
  grind

theorem misaligned_small_split (p m c t : Rat)
    (hp : t <= p) (hm : t/2 <= m) (hM : m <= t)
    (hc : 1 <= c) (hC : c <= 3/2) :
    t/12 <= (2-c)*p+(c-1)*m-2*t/3 := by
  have h := Rat.mul_nonneg (show 0 <= 2-c by grind) (show 0 <= p-t by grind)
  have h' := Rat.mul_nonneg (show 0 <= 3/2-c by grind) (show 0 <= t-m by grind)
  grind

theorem one_positive_uniform_gap (p m : Rat) :
    p^2/36 <= (p-2*m)^2+m^2/2-(p-m)^2/8 := by
  have h := sq_nonneg (p-2*m)
  have h' := sq_nonneg (p-3*m)
  have h'' := sq_nonneg (p-4*m)
  have hm := sq_nonneg m
  grind

theorem two_positive_uniform_gap_small (p m : Rat) (hp : 0 <= p) (hP : p <= 2) :
    p^2/2 <= -p^2+(15/8)*(p-m)^2+2*p+m^2 := by
  have h := Rat.mul_nonneg hp (show 0 <= 2-p by grind)
  have h' := sq_nonneg (p-2*m)
  have h'' := sq_nonneg (p-m)
  grind

theorem two_positive_uniform_gap_large (p m : Rat)
    (hp : 2 <= p) (hm : 0 <= m) (hM : m <= 1) :
    p^2/32 <= -p^2+(15/8)*(p-m)^2+2*p := by
  have h := Rat.mul_nonneg (show 0 <= 1-m by grind) (show 0 <= 2*p-m-1 by grind)
  have h' := Rat.mul_nonneg (show 0 <= p-2 by grind) (show 0 <= 3*p-2 by grind)
  have h'' := sq_nonneg (p-1)
  have h''' := sq_nonneg (p/2-m)
  have hh := Rat.mul_nonneg (show 0 <= p/2-m by grind) (show 0 <= 3*p/2-m by grind)
  grind

theorem positive_gap_ratio (p : Rat) (hp : 1/8 <= p) :
    p^2+3*p+8 <= 537*p^2 := by
  have h := Rat.mul_nonneg (show 0 <= p by grind) (show 0 <= 8*p-1 by grind)
  have h' := Rat.mul_nonneg (show 0 <= 8*p-1 by grind) (show 0 <= 8*p+1 by grind)
  grind

theorem small_saturated_budget (p t : Rat) (hp : 0 <= p) (hP : p <= 12*t)
    (ht : 0 <= t) (hT : t <= 1/1728) : p^2 <= t/12 := by
  have h := Rat.mul_nonneg (show 0 <= 12*t-p by grind) (show 0 <= 12*t+p by grind)
  have h' := Rat.mul_nonneg ht (show 0 <= 1/1728-t by grind)
  grind

theorem fixed_smoothing_margin :
    (3300 : Rat)*(1/100000000) < 1/20000 := by grind

theorem one_step_factor (u z : Rat) (hu : 0 <= u) (hz : 0 <= z) :
    (1-u)*(1+u+z) <= 1+z := by
  have h := Rat.mul_nonneg hu hz
  have h' := sq_nonneg u
  grind

#print axioms cubic_tail
#print axioms inner_margin
#print axioms inner_budget
#print axioms misaligned_large_split
#print axioms misaligned_small_split
#print axioms one_positive_uniform_gap
#print axioms two_positive_uniform_gap_small
#print axioms two_positive_uniform_gap_large
#print axioms positive_gap_ratio
#print axioms small_saturated_budget
#print axioms fixed_smoothing_margin
#print axioms one_step_factor
end CubicGreedy6
