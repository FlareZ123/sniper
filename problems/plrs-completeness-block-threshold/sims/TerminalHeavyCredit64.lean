import Std
set_option maxHeartbeats 0
namespace TerminalHeavyCredit64

-- All charged packet masses are doubled to avoid fractions. The helpers
-- check a positive charge d; a nonpositive charge needs no score estimate.
theorem sq_bound (d k : Int) (hd : 0 <= d) (hk : d <= k) : d^2 <= k*d := by
  rw [Int.pow_succ, Int.pow_one]
  exact Int.mul_le_mul_of_nonneg_right hk hd

theorem long_gap (a b w wp wpp : Int) (_ha0 : 0 <= a) (_hb0 : 0 <= b)
    (_hw0 : 0 <= w) (_hwp0 : 0 <= wp) (_hwpp0 : 0 <= wpp)
    (ha : a <= 1+2*w) (hb : b <= 1+2*a)
    (hw : w <= 1+2*wp) (hwp : wp <= 1+2*wpp)
    (d : Int) (hd0 : 0 <= d) (hd : d=2*(a+b)-7*(w+wp+wpp)) :
    d^2 <= 16*(a+b+w+wp+wpp) := by
  by_cases hwz : w=0
  · have h8 : d<=8 := by omega
    have hs := sq_bound d 8 hd0 h8
    omega
  · by_cases hw1 : w=1
    · have h13 : d<=13 := by omega
      have hs := sq_bound d 13 hd0 h13
      omega
    · have h16 : d<=16 := by omega
      have hs := sq_bound d 16 hd0 h16
      omega

theorem two_gap (a b w wp : Int) (_ha0 : 0 <= a) (_hb0 : 0 <= b)
    (_hw0 : 0 <= w) (_hwp0 : 0 <= wp)
    (ha : a <= 1+2*w) (hb : b <= 1+2*a) (hw : w <= 1+2*wp)
    (d : Int) (hd0 : 0 <= d) (hd : d=2*(a+b-w)-7*(w+wp)) :
    d^2 <= 16*(a+b+w+wp) := by
  by_cases hwz : w=0
  · have h8 : d<=8 := by omega
    have hs := sq_bound d 8 hd0 h8
    omega
  · have h11 : d<=11 := by omega
    have hs := sq_bound d 11 hd0 h11
    omega

theorem one_gap_after_pair (a b w : Int) (_ha0 : 0 <= a) (_hb0 : 0 <= b)
    (_hw0 : 0 <= w) (ha : a <= 1+2*w) (hb : b <= 1+2*a)
    (d : Int) (hd0 : 0 <= d) (hd : d=2*b-9*w) :
    d^2 <= 16*(a+b+w) := by
  have h6 : d<=6 := by omega
  have hs := sq_bound d 6 hd0 h6
  omega

theorem one_gap_after_single (a b w : Int) (_ha0 : 0 <= a) (_hb0 : 0 <= b)
    (_hw0 : 0 <= w) (ha : a <= 1+2*w) (hb : b <= 1+2*a)
    (d : Int) (hd0 : 0 <= d) (hd : d=2*b-7*w-max 0 (w-16)) :
    d^2 <= 16*(a+b+w) := by
  by_cases h16 : w<=16
  · have hm : max 0 (w-16)=0 := by omega
    rw [hm] at hd
    by_cases h8 : d<=8
    · have hs := sq_bound d 8 hd0 h8
      omega
    · have h22 : d<=22 := by omega
      have h3w : d<=3*w := by omega
      have hs := sq_bound d 22 hd0 h22
      omega
  · have hm : max 0 (w-16)=w-16 := by omega
    rw [hm] at hd
    have h22 : d<=22 := by omega
    have hs := sq_bound d 22 hd0 h22
    omega

-- The preceding singleton can supply the requested doubled credit
-- max(0, wn-16), either using two omitted predecessors or charging its
-- own aligned mass to lag two.
theorem singleton_credit_long (a w wp wn : Int)
    (_ha0 : 0 <= a) (_hw0 : 0 <= w) (_hwp0 : 0 <= wp) (_hwn0 : 0 <= wn)
    (ha : a <= 1+2*w) (hw : w <= 1+2*wp) (hn : wn <= 1+2*a) :
    2*a-7*(w+wp)+max 0 (wn-16) <= 2 := by omega

theorem singleton_credit_short (a w wn : Int)
    (_ha0 : 0 <= a) (_hw0 : 0 <= w) (_hwn0 : 0 <= wn)
    (ha : a <= 1+2*w) (hn : wn <= 1+2*a) :
    -7*w+max 0 (wn-16) <= 2 := by omega

-- Scalar certificate at alpha=1/4, after the unused-support estimate.
theorem scalar_identity (x y : Int) :
    (133152*x-21440*y)^2 + 39646400*y^2 =
      266304*(66576*x^2-21440*x*y+1875*y^2) := by grind

theorem scalar_positive (x y : Int) (hy : y > 0) :
    66576*x^2-21440*x*y+1875*y^2 > 0 := by
  have hs : 0 <= (133152*x-21440*y)^2 := Int.sq_nonneg _
  have hy2 : 0 < y^2 := by
    rw [Int.pow_succ, Int.pow_one]
    exact Int.mul_pos hy hy
  have h := scalar_identity x y
  omega

#print axioms sq_bound
#print axioms long_gap
#print axioms two_gap
#print axioms one_gap_after_pair
#print axioms one_gap_after_single
#print axioms singleton_credit_long
#print axioms singleton_credit_short
#print axioms scalar_identity
#print axioms scalar_positive
end TerminalHeavyCredit64
