import Std
namespace CRTGlobal60

-- A proper prime forces the zero-generator count to vanish. When S<1,
-- the integer zero-coordinate correction excludes every positive root.
theorem negative_slope_excludes_positive (N C r e z : Int)
    (hN : 0 < N) (hC : C < 0) (hr : 0 < r) (he : 0 ≤ e)
    (hz : N*z = C*r-e) : z < 0 := by
  have h := Int.mul_neg_of_neg_of_pos hC hr
  by_cases hn : z < 0
  · exact hn
  · have hnon := Int.mul_nonneg (show 0 ≤ N by omega) (show 0 ≤ z by omega)
    omega

-- Integral positive corrections: the strict lower bound -1 is enough.
theorem root_correction_nonnegative (N C r e z : Int)
    (hN : 0 < N) (hC : 0 ≤ C) (hr : 0 ≤ r) (he : e < N)
    (hz : N*z = C*r-e) : 0 ≤ z := by
  have h := Int.mul_nonneg hC hr
  by_cases hn : 0 ≤ z
  · exact hn
  · have hneg := Int.mul_le_mul_of_nonneg_left (show z ≤ -1 by omega) (show 0 ≤ N by omega)
    simp at hneg
    omega

-- The floor cap for a selected diagonal is exactly the coordinate budget.
theorem floor_cap (a r w c q : Int) (ha : 0 < a)
    (hq : a*q ≤ r*w ∧ r*w < a*(q+1)) :
    a*c ≤ r*w ↔ c ≤ q := by
  constructor
  · intro h
    by_cases hc : c ≤ q
    · exact hc
    · have hmul := Int.mul_le_mul_of_nonneg_left (show q+1 ≤ c by omega) (show 0 ≤ a by omega)
      omega
  · intro h
    have hmul := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ a by omega)
    omega

-- The ceiling cap when the anchor has zero stars.
theorem ceiling_cap (a r w b c q : Int) (ha : 0 < a)
    (hq : a*(q-1) < r*w ∧ r*w ≤ a*q) :
    a*c+r*w ≤ a*b ↔ c ≤ b-q := by
  simp [Int.mul_sub,Int.mul_one] at hq
  constructor
  · intro h
    by_cases hc : c ≤ b-q
    · exact hc
    · have hmul := Int.mul_le_mul_of_nonneg_left (show b ≤ c+q-1 by omega) (show 0 ≤ a by omega)
      simp [Int.mul_sub,Int.mul_add] at hmul
      omega
  · intro h
    have hmul := Int.mul_le_mul_of_nonneg_left (show c+q ≤ b by omega) (show 0 ≤ a by omega)
    simp [Int.mul_add] at hmul
    omega

-- At the special maximal selected root p, the delta correction is exactly 1.
-- Thus the comparison-star range is r<T, not r≤T.
theorem special_cap_range (a w T r b : Int) (_ha : 0 < a) (hw : 1 ≤ w)
    (hb : a*b = T*w-1) : r*w ≤ a*b ↔ r < T := by
  constructor
  · intro h
    by_cases ht : r < T
    · exact ht
    · have hm := Int.mul_le_mul_of_nonneg_right (show T ≤ r by omega) (show 0 ≤ w by omega)
      omega
  · intro h
    have hm := Int.mul_le_mul_of_nonneg_right (show r+1 ≤ T by omega) (show 0 ≤ w by omega)
    simp [Int.add_mul] at hm
    omega

structure Term where
  exponent : Int
  cap : Int
  count : Int

def valid (x : Term) : Prop := 0 ≤ x.count ∧ x.count ≤ x.cap

def gain (M : Int) (xs : List Term) : Int :=
  (xs.map (fun x => (x.exponent-M)*x.count)).sum

def upper (M : Int) (xs : List Term) : Int :=
  (xs.map (fun x => max 0 (x.exponent-M)*x.cap)).sum

-- Individual greedy step: diagonals smaller than the best omitted one
-- never help; larger ones help most when saturated.
theorem greedy_term (M : Int) (x : Term) (hx : valid x) :
    (x.exponent-M)*x.count ≤ max 0 (x.exponent-M)*x.cap := by
  obtain ⟨hc, hcap⟩ := hx
  by_cases h : 0 ≤ x.exponent-M
  · rw [Int.max_eq_right h]
    exact Int.mul_le_mul_of_nonneg_left hcap h
  · rw [Int.max_eq_left (show x.exponent-M ≤ 0 by omega), Int.zero_mul]
    exact Int.mul_nonpos_of_nonpos_of_nonneg (show x.exponent-M ≤ 0 by omega) hc

-- Finite sum version of the exact capped allocation upper bound.
theorem greedy_sum (M : Int) (xs : List Term) (hx : ∀ x ∈ xs, valid x) :
    gain M xs ≤ upper M xs := by
  induction xs with
  | nil => simp [gain,upper]
  | cons x xs ih =>
    have h1 := greedy_term M x (hx x (by simp))
    have h2 := ih (fun y hy => hx y (by simp [hy]))
    simp [gain,upper] at h2 ⊢
    omega

-- For S>1 the omitted diagonal count remains feasible when every
-- selected cap is saturated. All rationals have common denominator N.
theorem positive_padding_budget (N w S T r c : Int)
    (hN : 0 < N) (hw : 0 ≤ w) (hS : N < S)
    (hr : 0 ≤ r ∧ r ≤ T)
    (hc : w*(T-r)+(S-N)*r ≤ N*c) : 0 ≤ c := by
  have h1 := Int.mul_nonneg hw (show 0 ≤ T-r by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ S-N by omega) hr.1
  by_cases h : 0 ≤ c
  · exact h
  · have h3 := Int.mul_neg_of_pos_of_neg hN (show c < 0 by omega)
    omega

-- Drift when all selected residues have completed one common period.
-- For S<1, the scaled drift lower bound is M*(N-S)>0.
theorem negative_period_drift (N S M C : Int)
    (hM : 0 < M) (hS : S < N) (hC : M*(N-S) ≤ C) : 0 < C := by
  have h := Int.mul_pos hM (show 0 < N-S by omega)
  omega

theorem positive_period_drift (N S M C : Int)
    (hM : 0 < M) (hS : N < S) (hC : C=M*(S-N)) : 0 < C := by
  rw [hC]
  exact Int.mul_pos hM (show 0 < S-N by omega)

-- If a common period gives improvement, the comparison range must end
-- before it; a smaller diagonal residue has N-t≥N/a≥Q, impossible.
theorem tail_filter (A Q gap : Nat) (hA : A < Q) (hg : Q ≤ gap) : ¬ gap ≤ A := by omega

-- Moving a base and its comparison by the same padding preserves the gain.
theorem padding_preserves_gain (base alt padding : Int) :
    (alt+padding)-(base+padding)=alt-base := by omega

#print axioms negative_slope_excludes_positive
#print axioms root_correction_nonnegative
#print axioms floor_cap
#print axioms ceiling_cap
#print axioms special_cap_range
#print axioms greedy_term
#print axioms greedy_sum
#print axioms positive_padding_budget
#print axioms negative_period_drift
#print axioms positive_period_drift
#print axioms tail_filter
#print axioms padding_preserves_gain
end CRTGlobal60
