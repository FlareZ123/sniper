import Std

/-! Scalar arithmetic used in the triple-uniform Huber-energy proof.
The ordered-field inequalities are checked here over Rat; the analytic drift,
probability, and entropy arguments are not claimed kernel-formalized. -/
namespace HuberGreedy6
set_option maxHeartbeats 2000000

theorem sq_nonneg (x : Rat) : 0 <= x^2 := by
  by_cases h : 0 <= x
  · exact Rat.pow_nonneg h
  · have hh : 0 <= (-x)*(-x) := Rat.mul_nonneg (by grind) (by grind)
    grind

-- The clipped-excess sign condition is special to three coordinates.
theorem clipped_alignment (c d r : Rat) (hr : 0 <= r)
    (hd1 : -r <= d) (hd2 : d <= r)
    (hp : 1 < c -> 0 <= d) (hn : c < -1 -> d <= 0) :
    0 <= r + c*(c+d) := by
  have hsq : 0 <= c*c := by have := sq_nonneg c; grind
  by_cases h : 1 < c
  · have hcd : 0 <= c*d := Rat.mul_nonneg (by grind) (hp h)
    grind
  · by_cases h' : c < -1
    · have hcd : 0 <= c*d := by
        have hh : 0 <= (-c)*(-d) := Rat.mul_nonneg (by grind) (by have := hn h'; grind)
        grind
      grind
    · by_cases hc : 0 <= c
      · have h1 : 0 <= c*(d+r) := Rat.mul_nonneg hc (by grind)
        have h2 : 0 <= r*(1-c) := Rat.mul_nonneg hr (by grind)
        grind
      · have h1 : 0 <= (-c)*(r-d) := Rat.mul_nonneg (by grind) (by grind)
        have h2 : 0 <= r*(1+c) := Rat.mul_nonneg hr (by grind)
        grind

theorem one_positive_margin (p m : Rat) :
    (p-m)^2/4 <= (p-2*m)^2+m^2/2 := by
  have h1 := sq_nonneg (p-2*m)
  have h2 := sq_nonneg (p-3*m)
  grind

-- At most one clipped excess of the opposite sign is enough to bound |c| by 1.
theorem triple_clip_pos (a b c : Rat) (ha : a <= 1) (hb : b <= 1) (hc : c = -1) : a+b+c <= 1 := by grind

theorem triple_clip_neg (a b c : Rat) (ha : -1 <= a) (hb : -1 <= b) (hc : c = 1) : -1 <= a+b+c := by grind

theorem small_positive_margin (p m c r t : Rat)
    (ht : 0 < t) (hp : 12*t < p) (hP : p <= 1/4) (hm : 0 <= m)
    (hR : p+m-3*t <= r)
    (hAlign : 0 <= r+(p-m)*c)
    (hcpos : m <= p -> -1 <= c)
    (hcneg : p <= m -> c <= 1) :
    p^2 <= (15/8)*(p-m)^2+r+(p-m)*c := by
  have hsq := sq_nonneg (p-m)
  have hp0 : 0 <= p := by grind
  have hpP : 0 <= p*(1/4-p) := Rat.mul_nonneg hp0 (by grind)
  by_cases h : m <= p
  · have hc := hcpos h
    have hprod : 0 <= (p-m)*(c+1) := Rat.mul_nonneg (by grind) (by grind)
    by_cases h' : m <= p/4
    · have h1 : 0 <= (p/4-m)*(7*p/4-m) := Rat.mul_nonneg (by grind) (by grind)
      have h2 := sq_nonneg p
      grind
    · grind
  · have hc := hcneg (by grind)
    have hprod : 0 <= (m-p)*(1-c) := Rat.mul_nonneg (by grind) (by grind)
    grind

theorem two_positive_small (p m : Rat) (hp : 0 <= p) (hP : p <= 2) :
    (p-m)^2/4 <= -p^2+2*(p-m)^2+2*p := by
  have h1 : 0 <= p*(2-p) := Rat.mul_nonneg hp (by grind)
  have h2 := sq_nonneg (p-m)
  grind

theorem two_positive_large (p m : Rat) (hp : 2 <= p) (hm : 0 <= m) (hM : m <= 1) :
    (p-m)^2/4 <= -p^2+2*(p-m)^2+2*p := by
  have h1 : 0 <= (1-m)*(2*p-m-1) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 <= m*(2*p-m) := Rat.mul_nonneg hm (by grind)
  have h3 : 0 <= (p-2)*(3*p-2) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- The comparison constants leave room to retain a fixed edge-sum energy.
theorem smoothing_budget (t a : Rat) (ht : 0 <= t) (hT : t <= 1/16) (ha : 0 <= a) :
    3*t^2+3*t/2+(15/8)*(3*t*(2*a+3*t))+9*t <= 16*t*(1+a) := by
  have h1 : 0 <= t*(1/16-t) := Rat.mul_nonneg ht (by grind)
  have h2 : 0 <= t*a := Rat.mul_nonneg ht ha
  grind

#print axioms clipped_alignment
#print axioms triple_clip_pos
#print axioms triple_clip_neg
#print axioms one_positive_margin
#print axioms small_positive_margin
#print axioms two_positive_small
#print axioms two_positive_large
#print axioms smoothing_budget
end HuberGreedy6
