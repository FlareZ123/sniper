import Std

namespace NestedTwoSided104

-- All declarations below are arithmetic cores. The monomial representation,
-- cyclic arm lemma and finite witness selection are analytic in the manuscript.

theorem unit_repair_positive_hit (gamma csum csum' length : Int)
    (hg : length - csum = gamma)
    (hdrop : csum' <= csum - 2) :
    length - 1 - csum' >= gamma + 1 := by omega

theorem unit_repair_zero_hit (gamma csum csum' length : Int)
    (hg : length - csum = gamma)
    (hdrop : csum' <= csum - 1)
    (hmax : length - 1 - csum' <= gamma) :
    length - 1 - csum' = gamma := by omega

theorem right_unit_repair (S T s t delta : Int)
    (hd : delta >= 1) (hs : s >= delta) :
    0 <= s - delta ∧ s - delta <= s - 1 ∧
      (s - delta) + T < s + T ∧ (s - delta) + (T + 1) <= s + T := by omega

theorem left_unit_repair (S T s t eps : Int)
    (he : eps >= 1) (ht : t >= eps) :
    0 <= t - eps ∧ t - eps <= t - 1 ∧
      (S + 1) + (t - eps) <= S + t := by omega

theorem minimum_sum_swap_right (S T S' T' : Int)
    (hS : S' <= S - 1) (hT : T' <= T + 1)
    (hmin : S + T <= S' + T') :
    S' = S - 1 ∧ T' = T + 1 := by omega

theorem minimum_sum_swap_left (S T S' T' : Int)
    (hS : S' <= S + 1) (hT : T' <= T - 1)
    (hmin : S + T <= S' + T') :
    S' = S + 1 ∧ T' = T - 1 := by omega

theorem opposite_full_remainder (S P a : Int)
    (hP : P >= 2) (he : S = P*a + (P - 2)) :
    S + 1 = P*a + (P - 1) := by omega

theorem exact_surplus_forward (P Q g a b e f R S T : Int)
    (hS : S = P*a+e) (hT : T = Q*b+f)
    (hR : R = g*P+Q-2) (hab : a+b=g) :
    S+T-R = Q-(P-Q)*(g-1-a)-(P-1-e)-(Q-1-f) := by
  subst S; subst T; subst R
  have hb : b = g-a := by omega
  subst b
  simp [Int.mul_sub, Int.sub_mul, Int.mul_comm]
  omega

theorem exact_surplus_reverse (P Q g beta a b e f R S T : Int)
    (hS : S = P*a+e) (hT : T = Q*b+f)
    (hR : R = P*(g-beta+1)+Q*beta-2) (hab : a+b=g) :
    S+T-R = P-(Q-P)*(beta-1-b)-(P-1-e)-(Q-1-f) := by
  subst S; subst T; subst R
  have ha : a = g-b := by omega
  subst a
  simp [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul, Int.mul_comm]
  omega

theorem two_sided_deficit_bound (k R S T m de df penalty states : Int)
    (hde : de >= 2) (hdf : df >= 2) (hp : penalty >= 0)
    (hs : states >= 2)
    (hD : S+T-R = m-penalty-de-df)
    (hk : k <= S+T+1-states) :
    k <= R+m-5 := by omega

theorem extremal_residual (k R S T m de df penalty states : Int)
    (hde : de >= 2) (hdf : df >= 2) (hp : penalty >= 0)
    (hs : states >= 2)
    (hD : S+T-R = m-penalty-de-df)
    (hk : k <= S+T+1-states)
    (heq : k = R+m-5) :
    de = 2 ∧ df = 2 ∧ penalty = 0 ∧ states = 2 ∧ k = S+T-1 := by omega

theorem second_unit_repair_excluded (de df : Int)
    (hd : de = 2) (hf : df = 2) :
    de - 1 = 1 ∧ df - 1 = 1 := by omega

theorem band_shrink (S T s t X Y S' T' eps : Int)
    (hX : S - X + 1 > eps) (hA : S - s > eps)
    (hS : S' <= max s (X - 1)) (hT : T' <= T + eps) :
    S' + T' < S+T := by
  omega

theorem band_shrink_left (S T s t X Y S' T' delta : Int)
    (hY : T - Y + 1 > delta) (hB : T - t > delta)
    (hT : T' <= max t (Y - 1)) (hS : S' <= S + delta) :
    S' + T' < S+T := by
  omega

theorem strip_deficit (n m de df e0 f0 P Q : Int)
    (hn : n - 2 <= (P-1-e0)+(Q-1-f0))
    (he : P-1-e0 <= de) (hf : Q-1-f0 <= df) :
    m-de-df <= m-n+2 := by omega

theorem lift_bound (k R S T m n : Int)
    (hs : S+T <= R + max 0 (m-n+2))
    (hk : k + 2*n <= S+T+1) :
    k < R + max 0 (m-n+2) + 2 - 2*n := by omega

theorem lift_below_descent (m n : Int) (hn : n >= 3) :
    max 0 (m-n+2)+2-2*n <= max 0 (m-5) := by
  omega

theorem five_block_exact (m : Int) (hm : m <= 5) :
    max 0 (m-5) = 0 := by omega

#print axioms unit_repair_positive_hit
#print axioms unit_repair_zero_hit
#print axioms right_unit_repair
#print axioms left_unit_repair
#print axioms minimum_sum_swap_right
#print axioms minimum_sum_swap_left
#print axioms opposite_full_remainder
#print axioms exact_surplus_forward
#print axioms exact_surplus_reverse
#print axioms two_sided_deficit_bound
#print axioms extremal_residual
#print axioms second_unit_repair_excluded
#print axioms band_shrink
#print axioms band_shrink_left
#print axioms strip_deficit
#print axioms lift_bound
#print axioms lift_below_descent
#print axioms five_block_exact
end NestedTwoSided104
