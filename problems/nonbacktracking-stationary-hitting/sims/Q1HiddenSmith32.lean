import Std

namespace HiddenSmith32

-- The t=5 degree cutoff used by the boundary replay.
theorem five_mixed_cutoff (b d : Int) (hb : 4 <= b)
    (h : d*(2*b-6) < 15*(b-1)) : d <= 22 := by
  by_cases hh : d <= 22
  · exact hh
  · have hh' : 23 <= d := by omega
    have H := Int.mul_le_mul_of_nonneg_right hh' (show 0 <= 2*b-6 by omega)
    grind

theorem five_cubic_trace_cutoff (d : Int) (h : 28*(2*d+15) > 60*d) : d < 105 := by omega

-- At u=2, r=1 and b=4 or 5, no reduced denominator candidate
-- permits d >= 2t with t >= 6 or 8, respectively.
def r1Candidates : List (Nat × Nat × Nat) :=
  ([4,5] : List Nat).flatMap fun b =>
    (List.range (b*b)).flatMap fun q =>
      (List.range q).filterMap fun p =>
        let k := q-p
        let den := q-(b-1)*k
        if b <= q && 0 < p && Nat.gcd p q == 1 &&
            (b*b-1)%q == 0 && (b-1)*k < q && (p*b)%den == 0 &&
            2*(if b==4 then 6 else 8) <= p*b/den
        then some (b,p,q) else none

theorem r1_candidates_empty : r1Candidates = [] := by decide

theorem small_uniform_star_impossible (b u t : Int) (hb : 3 <= b ∧ b <= 5)
    (hu : 0 < u) (ht : 0 < t) (h : b*u <= t*(b-5)) : False := by
  have p := Int.mul_pos (show 0 < b by omega) hu
  have n := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 <= t by omega) (show b-5 <= 0 by omega)
  omega

theorem strict_star_six (t : Int) (h : 12 < t) : 2*6 < t := by omega

theorem hidden_stub_bound (b K l2 h : Int) (hk : K <= 2*b-5)
    (h2 : h <= l2) (he : K = b+1+l2+2*h) : 3*h <= b-6 := by omega

theorem small_odd_stub_bound (b h : Int) (hb : b <= 11) (hh : 3*h <= b-6) : h <= 1 := by omega

theorem direct_size_identity (t q m : Int) (hq : q=2*t-1) (hm : m=15*t-3) : 2*m=15*q+9 := by omega

theorem direct_three_adic (t q m k : Int) (hq : q=2*t-1) (hm : m=15*t-3)
    (hk : q=3*k) : m%9=0 := by omega

theorem mixed_isolate_zero (t y : Int) (h : y = (5*t-1)-(1+2)*t-(2*t-1)*(2-1)) : y=0 := by omega

theorem two_label_isolate_impossible (t a L sumy : Int)
    (ht : 0<t) (ha : 1<=a ∧ a<=3) (hL : (3+a)*t <= L)
    (hy : (3-a)*t <= sumy) (he : 3*(2*t-1)-sumy=L) : False := by
  grind

theorem one_touch_impossible (t L sumy : Int) (ht : 0<t)
    (hL : 3*t<=L) (hy : 2*(3*t-1)<=sumy)
    (he : 3*(3*t-1)-sumy=L) : False := by omega

end HiddenSmith32
#print axioms HiddenSmith32.five_mixed_cutoff
#print axioms HiddenSmith32.five_cubic_trace_cutoff
#print axioms HiddenSmith32.r1_candidates_empty
#print axioms HiddenSmith32.small_uniform_star_impossible
#print axioms HiddenSmith32.strict_star_six
#print axioms HiddenSmith32.hidden_stub_bound
#print axioms HiddenSmith32.small_odd_stub_bound
#print axioms HiddenSmith32.direct_size_identity
#print axioms HiddenSmith32.direct_three_adic
#print axioms HiddenSmith32.mixed_isolate_zero
#print axioms HiddenSmith32.two_label_isolate_impossible
#print axioms HiddenSmith32.one_touch_impossible
