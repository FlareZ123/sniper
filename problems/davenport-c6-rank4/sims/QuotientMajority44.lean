import Std.Tactic

-- All quantities are integer counts; use doubled binomial counts.
theorem pair_surplus (m b : Int) (_hm : 0 <= m) (_hb : 0 <= b) (hbm : b <= m) :
    2 * (2*m+1)*b <= (m+1+b)*(m+b) := by
  have h := Int.mul_nonneg (show 0 <= m-b by omega) (show 0 <= m-b+1 by omega)
  grind

theorem cap_merge (c a b : Int) (_ha : 0 <= a) (_hb : 0 <= b)
    (hac : a <= c) (hbc : b <= c) (_hs : c <= a+b) :
    a*a+b*b <= c*c+(a+b-c)*(a+b-c) := by
  have h := Int.mul_nonneg (show 0 <= c-a by omega) (show 0 <= c-b by omega)
  grind

theorem cap_combine (a b : Int) (ha : 0 <= a) (hb : 0 <= b) :
    a*a+b*b <= (a+b)*(a+b) := by
  have h := Int.mul_nonneg ha hb
  grind

theorem majority_threshold (p : Int) (hp : 11 <= p) :
    0 < (p-12)*(p+1)+22 := by
  have h := Int.mul_nonneg (show 0 <= p-11 by omega) (show 0 <= p by omega)
  grind

theorem weighted_repeat_numerator (p : Int) :
    (p-4)*(p+1)-(4*p-7) = (p-1)*(p-6)-3 := by
  grind

#print axioms pair_surplus
#print axioms cap_merge
#print axioms cap_combine
#print axioms majority_threshold
#print axioms weighted_repeat_numerator
