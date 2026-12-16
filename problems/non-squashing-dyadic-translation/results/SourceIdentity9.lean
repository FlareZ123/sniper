import DyadicTranslation

/-!
Agent9's literal source-index bridge for MathOverflow 509248.

The source writes ell(0) = -1 and ell(n) = floor(log_2 n) for n > 0.
Consequently its nonnegative reversal grade ell(n)+1 is exactly
`sourceGrade` below. The final theorem is stated for the source index n > 0;
its summation limit is the source grade of n - 2^(floor(log_2 n)).

This module imports the unchanged Agent41 coefficient-function proof.
It supplies the previously prose-only logarithmic reindexing and zero-tail
truncation. There are no additional hypotheses on auxiliary dyadic indices.
-/

namespace NonSquashingSource9

open NonSquashing

def sourceGrade (n : Nat) : Nat := if n = 0 then 0 else n.log2 + 1

def sourceQ (n : Nat) : Poly := reverse (sourceGrade n) (row n)

theorem two_pow_pos (k : Nat) : 0 < 2 ^ k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.pow_succ]
    omega

theorem two_pow_mono {a b : Nat} (hab : a ≤ b) : 2 ^ a ≤ 2 ^ b := by
  induction hab with
  | refl => exact Nat.le_refl _
  | @step b _ ih =>
    rw [Nat.pow_succ]
    omega

/-- Actual floor-logarithm bounds, proved from the core logical definition. -/
theorem log2_bounds (n : Nat) (hn : 0 < n) :
    2 ^ n.log2 ≤ n ∧ n < 2 ^ (n.log2 + 1) := by
  by_cases htwo : 2 ≤ n
  · have hqpos : 0 < n / 2 := by omega
    have hq := log2_bounds (n / 2) hqpos
    have hlog : n.log2 = (n / 2).log2 + 1 := by
      simpa [htwo] using Nat.log2_def n
    rw [hlog]
    simp only [Nat.pow_succ] at hq ⊢
    omega
  · have hn1 : n = 1 := by omega
    subst n
    simp [Nat.log2_def]
termination_by n
decreasing_by exact Nat.log2_terminates _ htwo

theorem log2_two_pow (k : Nat) : (2 ^ k).log2 = k := by
  induction k with
  | zero => simp [Nat.log2_def]
  | succ k ih =>
    have hp := two_pow_pos k
    have htwo : 2 ≤ 2 ^ (k + 1) := by rw [Nat.pow_succ]; omega
    have hlog : (2 ^ (k + 1)).log2 = (2 ^ (k + 1) / 2).log2 + 1 := by
      simpa [htwo] using Nat.log2_def (2 ^ (k + 1))
    have hdiv : 2 ^ (k + 1) / 2 = 2 ^ k := by rw [Nat.pow_succ]; omega
    rw [hlog, hdiv, ih]

@[simp] theorem sourceGrade_zero : sourceGrade 0 = 0 := by
  simp [sourceGrade]

theorem sourceGrade_pos (n : Nat) (hn : 0 < n) :
    sourceGrade n = n.log2 + 1 := by
  have hn0 : n ≠ 0 := by omega
  simp [sourceGrade, hn0]

@[simp] theorem sourceGrade_two_pow (k : Nat) : sourceGrade (2 ^ k) = k + 1 := by
  rw [sourceGrade_pos _ (two_pow_pos k), log2_two_pow]

theorem lt_two_pow_sourceGrade (n : Nat) : n < 2 ^ sourceGrade n := by
  by_cases hn : n = 0
  · subst n
    simp
  · have hnpos : 0 < n := by omega
    rw [sourceGrade_pos n hnpos]
    exact (log2_bounds n hnpos).2

theorem sourceGrade_le_of_lt_pow (n m : Nat) (hnm : n < 2 ^ m) :
    sourceGrade n ≤ m := by
  by_cases hn : n = 0
  · subst n
    simp
  · have hnpos : 0 < n := by omega
    rw [sourceGrade_pos n hnpos]
    by_cases h : n.log2 + 1 ≤ m
    · exact h
    · have hm : m ≤ n.log2 := by omega
      have hpow := two_pow_mono hm
      have hlo := (log2_bounds n hnpos).1
      omega

/-- Every coefficient discarded by the source's exact upper limit is zero. -/
theorem coefficient_zero_above_sourceGrade (n k : Nat) (hk : sourceGrade n < k) :
    row n k = 0 := by
  cases k with
  | zero => omega
  | succ k =>
    have hgrade : sourceGrade n ≤ k := by omega
    have hpow := two_pow_mono hgrade
    have hbase := lt_two_pow_sourceGrade n
    exact coefficient_support k n (by omega)

theorem psum_truncate (L M : Nat) (hLM : L ≤ M) (f : Nat → Poly)
    (hz : ∀ k, L ≤ k → k < M → f k = pzero) : psum M f = psum L f := by
  induction M generalizing L with
  | zero =>
    have hL : L = 0 := by omega
    subst L
    rfl
  | succ M ih =>
    by_cases hL : L = M + 1
    · subst L
      rfl
    · have hLM' : L ≤ M := by omega
      rw [psum_snoc M, hz M hLM' (by omega), padd_zero]
      exact ih L hLM' (fun k hkL hkM => hz k hkL (by omega))

@[simp] theorem sourceQ_zero : sourceQ 0 = pone := by
  funext k
  cases k <;> simp [sourceQ, sourceGrade, reverse, row_zero, pone]

/-- The source's second identity, literally indexed by every positive n.

`sourceGrade r = ell(r)+1`, including r=0, and `psum (sourceGrade r+1)`
sums k=0,...,ell(r)+1. Thus this statement has the source summation bound,
the source reversal grades, and the actual floor-logarithmic block index.
-/
theorem source_second_identity (n : Nat) (hn : 0 < n) :
    sourceQ n =
      psum (sourceGrade (n - 2 ^ n.log2) + 1) (fun k =>
        scale (row (n - 2 ^ n.log2) k)
          (sourceQ (2 ^ (n.log2 - k)))) := by
  let m := n.log2
  let r := n - 2 ^ m
  have hbounds := log2_bounds n hn
  have hlo : 2 ^ m ≤ n := hbounds.1
  have hhi : n < 2 ^ m * 2 := by
    simpa only [m, Nat.pow_succ] using hbounds.2
  have hdecomp : 2 ^ m + r = n := by dsimp [r]; omega
  have hr : r < 2 ^ m := by dsimp [r]; omega
  have hgrade : sourceGrade r ≤ m := sourceGrade_le_of_lt_pow r m hr
  have hmain := reversed_row_translation m r hr
  have hleft : reverse (m + 1) (row (2 ^ m + r)) = sourceQ n := by
    rw [hdecomp]
    unfold sourceQ
    rw [sourceGrade_pos n hn]
  rw [hleft] at hmain
  change sourceQ n = psum (sourceGrade r + 1) (fun k =>
    scale (row r k) (sourceQ (2 ^ (m - k))))
  rw [hmain]
  have hconvert :
      psum (m + 1) (fun k =>
        scale (row r k) (reverse (m - k + 1) (row (2 ^ (m - k))))) =
      psum (m + 1) (fun k => scale (row r k) (sourceQ (2 ^ (m - k)))) := by
    apply psum_congr
    intro k _
    simp [sourceQ]
  rw [hconvert]
  apply psum_truncate (sourceGrade r + 1) (m + 1) (by omega)
  intro k hk _
  rw [coefficient_zero_above_sourceGrade r k (by omega), scale_zero]

#print axioms log2_bounds
#print axioms coefficient_zero_above_sourceGrade
#print axioms source_second_identity

end NonSquashingSource9
