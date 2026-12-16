import Std

namespace HalfDensity77

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => choose n j + choose n (j+1)

theorem single_level_bound : ∀ t j : Fin 8,
    1 ≤ t.val → j.val ≤ t.val →
    2 * choose t.val j.val ≤ 2^t.val := by decide

theorem above_half_adjacent : ∀ t i j : Fin 8,
    i.val < j.val → j.val ≤ t.val →
    2 * (choose t.val i.val + choose t.val j.val) > 2^t.val →
    j.val = i.val + 1 := by decide

theorem eighth_row_two_levels : ∀ i j : Fin 9,
    i ≠ j → choose 8 i.val + choose 8 j.val ≤ 126 := by decide

theorem eighth_row_one_level : ∀ i : Fin 9, choose 8 i.val ≤ 126 := by decide

-- If the previous two-level mass is bounded, averaging two shifted
-- level events in the next Bernoulli trial preserves that density bound.
theorem mass_step (a b cap : Nat) (ha : a ≤ cap) (hb : b ≤ cap) :
    a+b ≤ 2*cap := by omega

def weight (k j : Nat) : Nat := if 2*j ≤ k then k-2*j else 2*j-k
def raw (k : Nat) : Nat := (List.range (k+1)).drop 1 |>.foldl
  (fun s j => s + choose k j * weight k j) 0
def omitSingleton (k : Nat) : Nat := k * weight k 1
def anchorSingleton (k : Nat) : Nat := (List.range k).drop 1 |>.foldl
  (fun s j => s + choose (k-1) j * min (weight k j) (weight k (j+1))) 0
def omitPair (k : Nat) : Nat := choose k 2 * weight k 2
def anchorPair (k : Nat) : Nat := (List.range (k-1)).drop 2 |>.foldl
  (fun s j => s + choose (k-2) j * min (weight k j) (weight k (j+2))) 0

-- Integer-zero moments: weighted DUF losses, with no double counting.
theorem small_dimension_singleton : ∀ k : Fin 10, 6 ≤ k.val →
    raw k.val - anchorSingleton k.val ≤ k.val * (2^(k.val-2)-1) := by decide

theorem even_dimension_without_singleton : ∀ k : Fin 10,
    (k.val = 6 ∨ k.val = 8) →
    raw k.val - omitSingleton k.val ≤ k.val * (2^(k.val-2)-1) := by decide

theorem odd_dimension_without_singleton_or_pair : ∀ k : Fin 10,
    (k.val = 7 ∨ k.val = 9) →
    raw k.val - omitSingleton k.val - omitPair k.val ≤
      k.val * (2^(k.val-2)-1) := by decide

theorem odd_dimension_pair_anchor : ∀ k : Fin 10,
    (k.val = 7 ∨ k.val = 9) →
    raw k.val - omitSingleton k.val - anchorPair k.val ≤
      k.val * (2^(k.val-2)-1) := by decide

theorem tenth_row_raw : raw 10 = 2510 := by decide

theorem tenth_row_full : raw 10 + 10 = 2520 := by decide

theorem tenth_row_ratio : 4 * (raw 10 + 10) < 10 * 2^10 := by decide

-- If s is the integer value of an outside linear form with coefficients
-- in {-1,0,1}, Boolean reduction modulo p cannot wrap at this scale.
theorem no_wrap (s p q : Int) (b : Int)
    (hp : 0 < p) (hs : -(p-2) ≤ s ∧ s ≤ p-2)
    (hb : b = 0 ∨ b = 1) (h : s = b+p*q) : s = b := by
  have hlo : 0 ≤ q := by
    by_cases hn : 0 ≤ q
    · exact hn
    · have hq : q ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hp)
      rcases hb with hb | hb <;> simp [hb] at * <;> omega
  have hhi : q ≤ 0 := by
    by_cases hn : q ≤ 0
    · exact hn
    · have hq : 1 ≤ q := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hp)
      rcases hb with hb | hb <;> simp [hb] at * <;> omega
  have hq : q = 0 := by omega
  simp [hq] at h
  exact h

-- Two Boolean levels within an interval of diameter < p-1 must use the
-- same lift of the constant term; otherwise their difference is too big.
theorem unique_constant_lift (a b p q r : Int)
    (hp : 0 < p) (hlo : -(p-2) ≤ a-b) (hhi : a-b ≤ p-2)
    (e f : Int) (he : e = 0 ∨ e = 1) (hf : f = 0 ∨ f = 1)
    (h : a-b = e-f + p*q) (hr : r = q) : r = 0 := by
  have hqlo : 0 ≤ q := by
    by_cases hn : 0 ≤ q
    · exact hn
    · have hq : q ≤ -1 := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hp)
      rcases he with he | he <;> rcases hf with hf | hf <;> simp [he,hf] at * <;> omega
  have hqhi : q ≤ 0 := by
    by_cases hn : q ≤ 0
    · exact hn
    · have hq : 1 ≤ q := by omega
      have hm := Int.mul_le_mul_of_nonneg_left hq (Int.le_of_lt hp)
      rcases he with he | he <;> rcases hf with hf | hf <;> simp [he,hf] at * <;> omega
  omega

#print axioms single_level_bound
#print axioms above_half_adjacent
#print axioms eighth_row_two_levels
#print axioms eighth_row_one_level
#print axioms mass_step
#print axioms small_dimension_singleton
#print axioms even_dimension_without_singleton
#print axioms odd_dimension_without_singleton_or_pair
#print axioms odd_dimension_pair_anchor
#print axioms tenth_row_raw
#print axioms tenth_row_full
#print axioms tenth_row_ratio
#print axioms no_wrap
#print axioms unique_constant_lift
end HalfDensity77
