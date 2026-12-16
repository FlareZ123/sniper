import Std
namespace ForestCentralSignAgent49

-- The elementary product/sum inequality used to control all subsets of
-- active source arms; no logarithm or transcendental estimate is needed.
theorem productSumStep (P S y : Rat) (hP : 1 <= P) (hy : 0 <= y)
    (h : 2*(P-1) <= (P+1)*S) :
    2*(P*(1+y)-1) <= (P*(1+y)+1)*(S+y) := by
  have hP0 : 0 <= P := by grind
  have hP1 : 0 < P+1 := by grind
  have h1y : 0 <= 1+y := by grind
  have hp := Rat.mul_nonneg hP0 h1y
  have hc : 0 <= P*(1+y)+1 := by grind
  have h0 := Rat.mul_le_mul_of_nonneg_left h hc
  have hsq := Rat.mul_nonneg (by grind : 0 <= P-1) (by grind : 0 <= P-1)
  have hpy := Rat.mul_nonneg (Rat.le_of_lt hP1) (Rat.mul_nonneg hP0 hy)
  have hd : 0 <= (P+1)*(P*(1+y)+1)-4*P := by grind
  have hz := Rat.mul_nonneg hy hd
  apply Rat.le_of_mul_le_mul_left _ hP1
  grind

theorem productSum (ys : List Rat) (h : ∀ y ∈ ys, 0 <= y) :
    1 <= (ys.map (fun y => 1+y)).prod ∧
    2*((ys.map (fun y => 1+y)).prod-1) <= ((ys.map (fun y => 1+y)).prod+1)*ys.sum := by
  induction ys with
  | nil => simp; grind
  | cons y ys ih =>
    have hy := h y (by simp)
    have hh : ∀ z ∈ ys, 0 <= z := by
      intro z hz
      exact h z (by simp [hz])
    obtain ⟨hp, hs⟩ := ih hh
    let P := (ys.map (fun y => 1+y)).prod
    have hp1 : 1 <= P := hp
    have hm := Rat.mul_le_mul_of_nonneg_left hp1 (by grind : 0 <= 1+y)
    constructor
    · simp [List.map_cons, List.prod_cons]
      change 1 <= (1+y)*P
      grind
    · simpa [P,List.map_cons,List.prod_cons,List.sum_cons, Rat.mul_comm, Rat.add_comm] using productSumStep P ys.sum y hp1 hy hs

-- Final strict subset bound in cross-multiplied form.  Q=q^(n-2) is
-- >=q>=2, 1<=P<=q, and S=sum of nonnegative arm ratios.
theorem centralBound (q Q P S : Rat)
    (hq : 2 <= q) (hQ : q <= Q) (hP : 1 <= P) (hPq : P <= q)
    (hS : 2*(P-1) <= (P+1)*S) :
    Q^2 * (P-1-S) < (Q-1)^3 * (1+S) := by
  have hq1 : 0 < q-1 := by grind
  have hQ1 : 0 < Q-1 := by grind
  have hP1 : 0 < P+1 := by grind
  have hP3 : 0 < 3*P-1 := by grind
  have hq3 : 0 < 3*q-1 := by grind
  have hS0 : 0 <= S := by
    apply Rat.le_of_mul_le_mul_left _ hP1
    grind
  have hPP : 0 <= P-1 := by grind
  have hqq : 0 <= q-1 := Rat.le_of_lt hq1
  have hQQ : 0 <= Q-1 := Rat.le_of_lt hQ1
  have hqp : 0 <= q-P := by grind
  have hfac : 0 <= 3*P*q-P-q-1 := by
    have h := Rat.mul_nonneg (by grind : 0 <= P-1) (by grind : 0 <= 3*q-1)
    grind
  have hmono := Rat.mul_nonneg hqp hfac
  have hm : (P-1)^2*(3*q-1) <= (q-1)^2*(3*P-1) := by grind
  have hq2 : 0 < q^2 := by
    have := Rat.mul_pos (by grind : 0 < q) (by grind : 0 < q)
    grind
  have hstrict : q^2 < (3*q-1)*(q-1) := by
    have h := Rat.mul_nonneg (by grind : 0 <= q-2) (by grind : 0 <= 2*q)
    grind
  have hqqsq : 0 < (q-1)^2 := by
    have := Rat.mul_pos hq1 hq1
    grind
  have hm1 := Rat.mul_le_mul_of_nonneg_left hm (Rat.le_of_lt hq2)
  have hs1 := Rat.mul_lt_mul_of_pos_right hstrict (Rat.mul_pos hqqsq hP3)
  have hcross : q^2*(P-1)^2 < (q-1)^3*(3*P-1) := by
    apply Rat.lt_of_mul_lt_mul_left _ (Rat.le_of_lt hq3)
    grind
  -- Monotonicity Q^2/(Q-1)^3 <= q^2/(q-1)^3.
  have hA : 0 <= Q*(q-1) := Rat.mul_nonneg (by grind) hqq
  have hB : Q*(q-1) <= q*(Q-1) := by grind
  have hB0 : 0 <= q*(Q-1) := Rat.mul_nonneg (by grind) hQQ
  have hAB := Rat.mul_nonneg (by grind : 0 <= q*(Q-1)-Q*(q-1))
      (by grind : 0 <= q*(Q-1)+Q*(q-1))
  have hAB2 : (Q*(q-1))^2 <= (q*(Q-1))^2 := by grind
  have hAB3 := Rat.mul_le_mul_of_nonneg_right hAB2 hqq
  have hqQQ := Rat.mul_nonneg (Rat.pow_nonneg (by grind : 0 <= q*(Q-1)) (n:=2))
      (by grind : 0 <= Q-q)
  have hcoeff : Q^2*(q-1)^3 <= q^2*(Q-1)^3 := by grind
  have hP2 : 0 <= (P-1)^2 := Rat.pow_nonneg hPP
  have hco := Rat.mul_le_mul_of_nonneg_right hcoeff hP2
  have hQ3 : 0 < (Q-1)^3 := by
    have := Rat.mul_pos hQ1 (Rat.mul_pos hQ1 hQ1)
    grind
  have hc2 := Rat.mul_lt_mul_of_pos_right hcross hQ3
  have hcrossQ : Q^2*(P-1)^2 < (Q-1)^3*(3*P-1) := by
    have hq3pos : 0 < (q-1)^3 := by
      have := Rat.mul_pos hq1 (Rat.mul_pos hq1 hq1)
      grind
    apply Rat.lt_of_mul_lt_mul_left _ (Rat.le_of_lt hq3pos)
    grind
  have hQ2 : 0 <= Q^2 := Rat.pow_nonneg (by grind : 0 <= Q)
  have hu := Rat.mul_le_mul_of_nonneg_left hS hQ2
  have hv := Rat.mul_le_mul_of_nonneg_left hS (Rat.le_of_lt hQ3)
  apply Rat.lt_of_mul_lt_mul_left _ (Rat.le_of_lt hP1)
  grind

-- Symmetric rank-two arms: both candidate negative valuation magnitudes
-- are strictly less than one when 2*f<=k, regardless of gcd(m,f).
theorem symmetricArmBand (f k a b c : Int)
    (hf : 0 < f) (hk : 2*f <= k) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    0 < f*(a+b) ∧ f*(a+b) < k*(a+b)+c ∧
    0 < 2*f*a ∧ 2*f*a < k*(a+b)+c := by
  have hab : 0 < a+b := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hk (Int.le_of_lt hab)
  have h2 := Int.mul_pos hf hab
  have h3 := Int.mul_pos hf ha
  have h4 := Int.mul_pos hf hb
  constructor
  · exact h2
  constructor
  · grind
  constructor
  · grind
  · grind

end ForestCentralSignAgent49
#print axioms ForestCentralSignAgent49.productSum
#print axioms ForestCentralSignAgent49.centralBound
#print axioms ForestCentralSignAgent49.symmetricArmBand
