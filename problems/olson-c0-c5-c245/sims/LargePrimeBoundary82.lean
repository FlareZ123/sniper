import Std.Tactic

namespace OlsonLargePrime

-- The endpoint identity used in the analytic fiber-width growth argument.
theorem span_growth (l1 u1 l2 u2 : Int) :
    max u1 u2 - min l1 l2 - (u1-l1) =
    max 0 (u2-u1) + max 0 (l1-l2) := by omega

def positiveSum (xs : List Int) : Int := (xs.map (fun x => max 0 x)).sum

def negativeSum (xs : List Int) : Int := (xs.map (fun x => max 0 (-x))).sum

theorem positiveSum_ge_sum (xs : List Int) : xs.sum <= positiveSum xs := by
  induction xs with
  | nil => simp [positiveSum]
  | cons x xs ih => simp [positiveSum, List.sum_cons] at *; omega

theorem negativeSum_ge_neg_sum (xs : List Int) : -xs.sum <= negativeSum xs := by
  induction xs with
  | nil => simp [negativeSum]
  | cons x xs ih => simp [negativeSum, List.sum_cons] at *; omega

theorem positiveSum_nonneg (xs : List Int) : 0 <= positiveSum xs := by
  induction xs with
  | nil => simp [positiveSum]
  | cons x xs ih => simp [positiveSum, List.sum_cons] at *; omega

theorem negativeSum_nonneg (xs : List Int) : 0 <= negativeSum xs := by
  induction xs with
  | nil => simp [negativeSum]
  | cons x xs ih => simp [negativeSum, List.sum_cons] at *; omega

-- Signed lower-endpoint shifts and upper-endpoint shifts have the same sum.
-- If that sum is a nonzero multiple of p, total span growth is at least p.
theorem total_span_growth (p : Int) (deltas eps : List Int)
    (hp : 0 < p) (hs : eps.sum = deltas.sum)
    (hd : p ∣ deltas.sum) (hnz : deltas.sum ≠ 0) :
    p <= positiveSum eps + negativeSum deltas := by
  obtain ⟨k,hk⟩ := hd
  have hpos := positiveSum_ge_sum eps
  have hneg := negativeSum_ge_neg_sum deltas
  have hp0 := positiveSum_nonneg eps
  have hn0 := negativeSum_nonneg deltas
  by_cases h : 0 < k
  · have hm := Int.mul_le_mul_of_nonneg_left (show 1 <= k by omega) (show 0 <= p by omega)
    simp at hm
    omega
  · have hk' : k <= -1 := by
      by_cases hzero : k = 0
      · simp [hzero] at hk; contradiction
      · omega
    have hm := Int.mul_le_mul_of_nonneg_left hk' (show 0 <= p by omega)
    simp at hm
    omega

-- Arithmetic after the Hall/deletion argument.
theorem budget (p E B S N : Int) (hp : 1 <= p)
    (hS : S <= N-1) (h : N-p*B+p*E <= S) : E <= B-1 := by
  by_cases hbad : B <= E
  · have hm := Int.mul_le_mul_of_nonneg_left hbad (show 0 <= p by omega)
    omega
  · omega

theorem kernel_terms (p z E : Int) (hp : 2 <= p)
    (hz : (p-1)*z <= E) (he : E <= (p-1)*(p-2)-1) :
    z <= p-3 := by
  by_cases hbad : p-2 <= z
  · have hm := Int.mul_le_mul_of_nonneg_left hbad (show 0 <= p-1 by omega)
    omega
  · omega

-- Excluding a second long cyclic gap, using only the gap sum identity.
theorem one_gap (p n m q r e u : Int) (hp : 1 <= p)
    (hm : p*(p-2) < m) (hr : r <= p*(p-1))
    (he : 0 <= e) (hu : q+1 <= u)
    (balance : m+p*q+r = p*n+2*p-2+e) :
    p*n < 2*(m+1)+p*(u-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hu (show 0 <= p by omega)
  simp only [Int.mul_add, Int.mul_sub, Int.mul_one, Int.mul_comm p 2] at h1 hm hr ⊢
  omega

-- Quotient gap fullness once the bad-block count is bounded.
theorem mixed_period (p n qg qb r e m : Int) (hp : 1 <= p)
    (hb : qb <= p*p-1) (hr : r <= p*(p-1)) (he : 0 <= e)
    (balance : m+p*(qg+qb)+r = p*n+2*p-2+e)
    (threshold : p*(p*p-1)+p*(p-1) <= p*n-n+2*p-2) :
    n <= m+p*qg := by
  have h1 := Int.mul_le_mul_of_nonneg_left hb (show 0 <= p by omega)
  simp only [Int.mul_add] at balance
  omega

theorem width_contradiction (r p e D W : Int)
    (he : 0 <= e) (hD : D <= r-2*p+2-e)
    (lower : r-2*p+2 <= W) (upper : W <= D-1) : False := by omega

end OlsonLargePrime
